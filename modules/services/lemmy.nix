{ config, lib, ... }: {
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
