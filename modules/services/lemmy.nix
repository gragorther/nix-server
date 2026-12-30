{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.postgresql.ensureUsers = [
    {
      name = "lemvotes";
      ensureClauses.login = true;
    }
  ];
  systemd.services.lemvotes-db-permissions = {
    description = "Grant Lemvotes access to Lemmy's database";

    requires = [ "lemmy.service" ];
    after = [ "lemmy.service" ];

    path = [
      config.services.postgresql.finalPackage
      pkgs.coreutils
    ];

    serviceConfig = {
      Type = "oneshot";
      User = "postgres";
      Group = "postgres";
      TimeoutStartSec = "180s";
    };

    script = ''
      # Wait until Lemmy has created all required tables.
      until [ "$(psql -d lemmy -Atqc "
        SELECT
          to_regclass('public.post') IS NOT NULL
          AND to_regclass('public.comment') IS NOT NULL
          AND to_regclass('public.person') IS NOT NULL
          AND to_regclass('public.post_like') IS NOT NULL
          AND to_regclass('public.comment_like') IS NOT NULL
      ")" = "t" ]; do
        sleep 1
      done

      psql -v ON_ERROR_STOP=1 -d lemmy <<'SQL'
        GRANT CONNECT ON DATABASE lemmy TO lemvotes;
        GRANT USAGE ON SCHEMA public TO lemvotes;

        REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM lemvotes;
        REVOKE SELECT ON ALL SEQUENCES IN SCHEMA public FROM lemvotes;

        -- Grant access only to the required tables.
        GRANT SELECT ON TABLE
          public.post,
          public.comment,
          public.person,
          public.post_like,
          public.comment_like,
          public.instance

        TO lemvotes;

        -- Don't automatically grant access to future tables.
        ALTER DEFAULT PRIVILEGES FOR ROLE lemmy IN SCHEMA public
          REVOKE SELECT ON TABLES FROM lemvotes;

        ALTER DEFAULT PRIVILEGES FOR ROLE lemmy IN SCHEMA public
          REVOKE SELECT ON SEQUENCES FROM lemvotes;
      SQL
    '';
  };
  systemd.services.lemvotes = {
    requires = [ "lemvotes-db-permissions.service" ];
    after = [ "lemvotes-db-permissions.service" ];
    serviceConfig = {
      DynamicUser = lib.mkForce true;
      User = "lemvotes";
    };
  };
  services = {
    lemmy = {
      enable = true;
      nginx.enable = true;
      settings = {
        hostname = "gregtech.eu";
      };
      database.createLocally = true;
    };
    pict-rs = {
      enable = true;
    };
    lemvotes = {
      enable = true;
      host = "127.0.0.1";
      port = 9237;
      environment = {
        DATABASE_URL = "postgresql://lemvotes@localhost/lemmy?host=/run/postgresql/";
        ORIGIN = "https://lemvotes.org";
      };
    };

  };
  services.nginx = {
    appendHttpConfig = ''
      map "$request_method:$http_accept" $lemmy_upstream {
        default "http://127.0.0.1:1234";

        # ActivityPub requests go to Lemmy.
        "~*^(GET|HEAD):.*application/(activity|ld)\+json"
          "http://127.0.0.1:8536";

        # POST requests go to Lemmy.
        "~^POST:"
          "http://127.0.0.1:8536";
      }
    '';
    virtualHosts."gregtech.eu".extraConfig = "client_max_body_size 6G;";
    virtualHosts."gregtech.eu".locations."/".extraConfig = lib.mkForce ''
      # Preserve trailing-slash removal.
      rewrite ^(.+)/+$ $1 permanent;

      proxy_pass $lemmy_upstream;
    '';
    virtualHosts."lemvotes.org" = {
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://${config.services.lemvotes.host}:${toString config.services.lemvotes.port}";
      };
    };
  };
  systemd.services.pict-rs = {
    requires = [ "postgresql.target" ];
    after = [ "postgresql.target" ];
    serviceConfig = {

      # secrets
      EnvironmentFile = config.sops.secrets.pict-rs-env.path;

      Environment =
        lib.mapAttrsToList
          (name: value: "${name}=${if builtins.isBool value then lib.boolToString value else toString value}")
          {
            PICTRS__STORE__TYPE = "object_storage";
            PICTRS__STORE__USE_PATH_STYLE = false;
            PICTRS__MEDIA__RETENTION__VARIANTS = "0d";
            PICTRS__MEDIA__RETENTION__PROXY = "0d";
            PICTRS__REPO__TYPE = "postgres";
            PICTRS__REPO__URL = "postgresql:///pictrs?user=pictrs&host=/run/postgresql";
          };
    };
  };

}
