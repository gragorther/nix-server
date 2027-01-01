{ lib, config, ... }:
let
  services = {
    bin = 3000;
    dav = 5232;
    rss = 3947;
  };
in
{
  # make sure acmeRoot = null for DNS certs
  options.services.nginx.virtualHosts = lib.mkOption {
    apply =
      vhosts:
      lib.mapAttrs (
        name: vhost:
        vhost
        // lib.optionalAttrs (lib.hasSuffix ".gregtech.eu" name || name == "gregtech.eu") {
          enableACME = false;
          useACMEHost = "gregtech.eu";
          forceSSL = true;
          acmeRoot = null;
        }
      ) vhosts;
  };
  config = {
    services.nginx = {
      enable = true;
      appendHttpConfig = ''
          add_header_inherit merge;
          
          map $scheme $hsts_header {
            https   "max-age=47336400; includeSubDomains; preload";
            default "";
          }

        # 1.5y
        add_header Strict-Transport-Security $hsts_header always;
      '';
      enableReload = true;
      recommendedTlsSettings = true;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;
      recommendedProxySettings = true;
      recommendedBrotliSettings = true;
      clientMaxBodySize = "1G";
      virtualHosts =
        lib.attrsets.mapAttrs' (
          subdomain: port:
          lib.nameValuePair "${subdomain}.gregtech.eu" {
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
            addSSL = true;
            useACMEHost = "gregtech.eu";

            extraConfig = ''
              # ssl_reject_handshake on;
              return 404;
            '';
          };
        };

    };

    security.acme = {
      acceptTerms = true;
      defaults.email = "gregor@gregtech.eu";
      certs = {
        "gregtech.eu" = {
          extraDomainNames = [
            "gregtech.eu"
            # "*.ente.gregtech.eu"
          ]
          ++
            builtins.filter
              (
                x: (builtins.length (builtins.filter (character: character == ".") (lib.stringToCharacters x))) > 2
              )
              (
                builtins.filter (lib.hasSuffix ".gregtech.eu") (
                  builtins.attrNames config.services.nginx.virtualHosts
                )
              );
          domain = "*.gregtech.eu";
          # because you can only have one of webroot and dnsProvider
          webroot = null;
          group = "nginx";
          dnsProvider = "infomaniak";
          environmentFile = config.sops.secrets.dns-challenge.path;
        };
      };
    };
    systemd.services."acme-order-renew-gregtech.eu".environment = {
      LEGO_DISABLE_CNAME_SUPPORT = "true";
    };
  };
}
