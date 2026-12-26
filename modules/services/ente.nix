{
  config,
  pkgs,
  lib,
  ...
}:

let
  ente_commit = "27e1a2eff180d745687eaab64a9db1a109ede172";

  museum_src = pkgs.fetchFromGitHub {
    owner = "ente";
    repo = "ente";
    rev = ente_commit;
    sparseCheckout = [ "server" ];
    hash = "sha256-7gZxKpIlVmCZoqgAkc/Ovzjv3kTcqGHcBTLV6szXslE=";
  };

  museum_package =
    (pkgs.buildGoModule.override {
      go = pkgs.go_1_27;
    })
      (finalAttrs: {
        pname = "museum";
        version = "unstable-${builtins.substring 0 7 ente_commit}";

        src = museum_src;
        sourceRoot = "${finalAttrs.src.name}/server";

        vendorHash = "sha256-NjM5gt0KuNQ+sUas/CJFeIaLwVAroOjvuglA969hIc8=";

        nativeBuildInputs = with pkgs; [
          pkg-config
        ];

        buildInputs = with pkgs; [
          libsodium
        ];

        doCheck = false;

        postInstall = ''
          mkdir -p $out/share/museum

          cp -R \
            configurations \
            migrations \
            mail-templates \
            web-templates \
            $out/share/museum/
        '';

        meta.mainProgram = "museum";
      });
  cfg = config.services.ente;

  api_domain = "api.ente.gregtech.eu";
  photos_domain = "ente.gregtech.eu";
  albums_domain = "albums.ente.gregtech.eu";

  mk_ente_web =
    app:
    cfg.web.package.override {
      enteApp = app;
      enteMainUrl = "https://${photos_domain}";

      extraBuildEnv = {
        NEXT_PUBLIC_ENTE_ENDPOINT = "https://${api_domain}";
        NEXT_PUBLIC_ENTE_ALBUMS_ENDPOINT = "https://${albums_domain}";
        NEXT_TELEMETRY_DISABLED = "1";
      };
    };

  mk_ente_vhost = app: {
    enableACME = true;
    forceSSL = true;

    locations."/" = {
      root = mk_ente_web app;
      tryFiles = "$uri $uri.html /index.html";

      #  extraConfig = ''
      #    add_header Access-Control-Allow-Origin 'https://${api_domain}';
      #  '';
    };
  };

in
{

  services.ente = {
    web = {
      enable = true;

      domains = {
        photos = photos_domain;
        albums = albums_domain;
        accounts = "accounts.ente.gregtech.eu";
        cast = "cast.ente.gregtech.eu";
      };
    };

    api = {
      package = museum_package;
      enable = true;
      domain = api_domain;
      nginx.enable = true;
      enableLocalDB = true;
      #settings.db = { };
      settings.apps = {
        public-locker = "https://share.ente.gregtech.eu";
        embed-albums = "https://embed.ente.gregtech.eu";
        public-memories = "https://memories.ente.gregtech.eu";
      };
      settings = {
        http.port = 7952;
        internal = {
          admin = 1580559962386438;
          disable-registration = true;

        };
        s3 = {
          are_local_buckets = false;
          b2-eu-cen = {
            endpoint = "https://sos-de-muc-1.exo.io";
            region = "de-muc-1";
            bucket = "ente";
            key._secret = config.sops.secrets.ente-key.path;
            secret._secret = config.sops.secrets.ente-secret.path;
          };
        };
        key = {
          encryption._secret = config.sops.secrets.ente-encryption-key.path;
          hash._secret = config.sops.secrets.ente-hash-key.path;

        };
        jwt.secret._secret = config.sops.secrets.ente-jwt-secret.path;
        smtp = {
          host = "smtp.purelymail.com";
          port = 587;
          username = "ente@gregtech.eu";
          password._secret = config.sops.secrets.ente-smtp-password.path;
          email = "ente@gregtech.eu";
          sender-name = "GregTech Ente";
          encryption = "starttls";
        };
        webauthn = {
          rpid = lib.mkForce "ente.gregtech.eu";
          rporigins = [
            "https://accounts.ente.gregtech.eu"
          ];
        };
      };
    };
  };

  services.nginx.virtualHosts = {
    # ACME certificates for the virtual hosts created by the Ente module.
    # ${api_domain}.enableACME = true;
    ${api_domain} = {
      enableACME = true;

    };
    ${photos_domain}.enableACME = true;
    ${albums_domain}.enableACME = true;
    "accounts.ente.gregtech.eu".enableACME = true;
    "cast.ente.gregtech.eu".enableACME = true;

    # Additional Ente frontends.
    "auth.ente.gregtech.eu" = mk_ente_vhost "auth";
    "share.ente.gregtech.eu" = mk_ente_vhost "share";
    "embed.ente.gregtech.eu" = mk_ente_vhost "embed";
    "locker.ente.gregtech.eu" = mk_ente_vhost "locker";
    "memories.ente.gregtech.eu" = mk_ente_vhost "memories";
  };
}
