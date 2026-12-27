{ lib, ... }:
let
  services = {
    bin = 3000;
    dav = 5232;
  };
in
{
  services.nginx = {
    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;
    recommendedProxySettings = true;
    enable = true;
    clientMaxBodySize = "1G";
    virtualHosts =
      lib.attrsets.mapAttrs' (
        subdomain: port:
        lib.nameValuePair "${subdomain}.gregtech.eu" {
          enableACME = true;
          forceSSL = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:${toString port}";
            proxyWebsockets = true; # needed if you need to use WebSocket
            # extraConfig =
            #   # required when the target is also TLS server with multiple hosts
            #   "proxy_ssl_server_name on;"
            #   +
            #     # required when the server wants to use HTTP Authentication
            #     "proxy_pass_header Authorization;";
          };
        }
      ) services
      // {
        "_catchall" = {
          default = true;

          extraConfig = ''
            ssl_reject_handshake on;
            return 444;
          '';
        };
      };

  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "gregor@gregtech.eu";
  };
}
