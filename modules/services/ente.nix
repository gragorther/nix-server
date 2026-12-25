{ }
# { config, pkgs, ... }:

# let
#   cfg = config.services.ente;

#   api_domain = "api.ente.gregtech.eu";
#   photos_domain = "ente.gregtech.eu";
#   albums_domain = "albums.ente.gregtech.eu";

#   mk_ente_web =
#     app:
#     cfg.web.package.override {
#       enteApp = app;
#       enteMainUrl = "https://${photos_domain}";

#       extraBuildEnv = {
#         NEXT_PUBLIC_ENTE_ENDPOINT = "https://${api_domain}";
#         NEXT_PUBLIC_ENTE_ALBUMS_ENDPOINT = "https://${albums_domain}";
#         NEXT_TELEMETRY_DISABLED = "1";
#       };
#     };

#   mk_ente_vhost = app: {
#     enableACME = true;
#     forceSSL = true;

#     locations."/" = {
#       root = mk_ente_web app;
#       tryFiles = "$uri $uri.html /index.html";

#       #  extraConfig = ''
#       #    add_header Access-Control-Allow-Origin 'https://${api_domain}';
#       #  '';
#     };
#   };

# in
# {
#   services.ente = {
#     web = {
#       enable = true;

#       domains = {
#         photos = photos_domain;
#         albums = albums_domain;
#         accounts = "accounts.ente.gregtech.eu";
#         cast = "cast.ente.gregtech.eu";
#       };
#     };

#     api = {
#       enable = true;
#       domain = api_domain;
#       nginx.enable = true;
#       enableLocalDB = true;
#       #settings.db = { };
#       settings.apps = {
#         public-locker = "https://share.ente.gregtech.eu";
#         embed-albums = "https://embed.ente.gregtech.eu";
#         public-memories = "https://memories.ente.gregtech.eu";
#       };
#     };
#   };

#   services.nginx.virtualHosts = {
#     # ACME certificates for the virtual hosts created by the Ente module.
#     ${api_domain}.enableACME = true;
#     ${photos_domain}.enableACME = true;
#     ${albums_domain}.enableACME = true;
#     "accounts.ente.gregtech.eu".enableACME = true;
#     "cast.ente.gregtech.eu".enableACME = true;

#     # Additional Ente frontends.
#     "auth.ente.gregtech.eu" = mk_ente_vhost "auth";
#     "share.ente.gregtech.eu" = mk_ente_vhost "share";
#     "embed.ente.gregtech.eu" = mk_ente_vhost "embed";
#     "locker.ente.gregtech.eu" = mk_ente_vhost "locker";
#     "memories.ente.gregtech.eu" = mk_ente_vhost "memories";
#   };
# }
