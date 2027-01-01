{ config, ... }:
let
  domain = "auth.${config.networking.domain}";
in
{
  oidc = {
    issuer = "https://${domain}/realms/master";
  };
  services = {
    nginx.virtualHosts."${domain}".locations."/" = {
      proxyPass = "http://${config.services.keycloak.settings.http-host}:${toString config.services.keycloak.settings.http-port}";
      extraConfig = ''
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
      '';
    };
    keycloak = {
      enable = true;
      settings = {
        hostname = domain;
        http-host = "127.0.0.1";
        http-port = 9472;
        http-enabled = true;

        proxy-headers = "xforwarded";
        proxy-trusted-addresses = "127.0.0.1";
      };
      #initialAdminPassword = "isleufhaoisefuhaspofnapiseufb";
      database = {
        type = "postgresql";
        createLocally = true;
      };
    };
  };
}
# {
#   config,
#   pkgs,
#   lib,
#   ...
# }:
# let
#   keyFile = "/var/lib/zitadel/master.key";
#   fqdn = "auth.${config.networking.domain}";
# in
# {
#   services.nginx.virtualHosts."${fqdn}" = {
#     http2 = true;
#     locations."/" = {
#       extraConfig = ''
#         grpc_pass grpc://127.0.0.1:${toString config.services.zitadel.settings.Port};
#         grpc_set_header Host $host;
#         grpc_set_header X-Forwarded-Proto $scheme;
#       '';
#     };
#   };
#   system.activationScripts.zitadelMasterKey = lib.stringAfter [ "var" ] ''
#     mkdir -p /var/lib/zitadel
#     if [ ! -f ${keyFile} ]; then
#       ${pkgs.coreutils}/bin/tr -dc 'A-Za-z0-9' </dev/urandom | head -c 32 > ${keyFile}
#       chmod 400 ${keyFile}
#       chown zitadel:zitadel ${keyFile}
#       chown zitadel:zitadel /var/lib/zitadel
#     fi
#   '';
#   systemd.services.zitadel = {
#     after = [
#       "postgresql.service"
#     ];
#     requires = [
#       "postgresql.service"
#     ];
#     serviceConfig = {
#       # SMTP password and admin password
#       EnvironmentFile = config.sops.secrets.zitadel.path;
#     };
#   };
#   services.zitadel = {
#     package = pkgs.zitadel.overrideAttrs (old: {
#       meta = (old.meta or { }) // {
#         mainProgram = "zitadel";
#       };
#     });
#     masterKeyFile = keyFile;
#     enable = true;
#     settings = {
#       Port = 2947;
#       ExternalPort = 443;
#       ExternalDomain = fqdn;
#       ExternalSecure = true;
#       Database = {
#         postgres = {
#           DSN = "postgresql://zitadel@/zitadel?host=/run/postgresql";
#         };
#       };
#       Notifications = {
#         LegacyEnabled = false;
#       };
#       DefaultInstance = {
#         Features = {
#           LoginV2.Required = false;
#         };
#         SMTPConfiguration = {
#           SMTP = {
#             Host = "smtp.purelymail.com:587";
#             User = "auth@gregtech.eu";
#           };
#         };
#       };
#     };
#     steps = {
#       FirstInstance = {

#         InstanceName = "Zitadel";
#         Org = {
#           Human = {
#             UserName = "gregor";
#             FirstName = "Gregor";
#             LastName = "Podjed";
#             DisplayName = "Gregor Podjed";
#             PasswordChangeRequired = true;
#             Email = {
#               Address = "gregor@gregtech.eu";
#               Verified = true;
#             };
#           };
#         };
#       };
#     };
#   };

# }
