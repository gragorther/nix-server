{ config, lib, ... }:
let
  fqdn = "matrix.gregtech.eu";
  baseUrl = "https://${fqdn}/";

  clientConfig."m.homeserver".base_url = baseUrl;
  serverConfig."m.server" = "${fqdn}:443";
  mkWellKnown = data: ''
    default_type application/json;
    add_header Access-Control-Allow-Origin *;
    return 200 '${builtins.toJSON data}';
  '';
in
{
  services.nginx.virtualHosts = {
    "${config.networking.domain}" = {
      enableACME = true;
      forceSSL = true;
      # This section is not needed if the server_name of matrix-synapse is equal to
      # the domain (i.e. example.org from @foo:example.org) and the federation port
      # is 8448.
      # Further reference can be found in the docs about delegation under
      # https://element-hq.github.io/synapse/latest/delegate.html
      locations."= /.well-known/matrix/server".extraConfig = mkWellKnown serverConfig;
      # This is usually needed for homeserver discovery (from e.g. other Matrix clients).
      # Further reference can be found in the upstream docs at
      # https://spec.matrix.org/latest/client-server-api/#getwell-knownmatrixclient
      locations."= /.well-known/matrix/client".extraConfig = mkWellKnown clientConfig;
    };
    "${fqdn}" = {
      enableACME = true;
      forceSSL = true;

      # It's also possible to do a redirect here or something else, this vhost is not
      # needed for Matrix. It's recommended though to *not put* element
      # here, see also the section about Element.
      locations."/".extraConfig = ''
        return 404;
      '';
      # Forward all Matrix API calls to the synapse Matrix homeserver. A trailing slash
      # *must not* be used here.
      locations."/_matrix".proxyPass = "http://[::1]:8008";
      # Forward requests for e.g. SSO and password-resets.
      locations."/_synapse/client".proxyPass = "http://[::1]:8008";
    };
  };
  services.matrix-synapse = {
    enable = true;
    extraConfigFiles = [ config.sops.secrets.synapse-extra-config.path ];
    settings = {
      listeners = [
        {
          port = 8008;
          bind_addresses = [ "::1" ];
          type = "http";
          tls = false;
          x_forwarded = true;
          resources = [
            {
              names = [
                "client"
                "federation"
              ];
              compress = true;
            }
          ];
        }
      ];
      server_name = "gregtech.eu";
      signing_key_path = "${config.services.matrix-synapse.dataDir}/gregtech.eu.signing.key";
      database = {
        name = "psycopg2";
        args = {
          database = "synapse";
          user = "synapse";
          host = "/run/postgresql";
        };
      };
      turn_uris = [
        "turns:mx.chagai.website?transport=udp"
        "turns:mx.chagai.website?transport=tcp"
      ];
      turn_user_lifetime = "1h";
      turn_allow_guests = true;
      max_upload_size = "500M";
      registration_requires_token = true;
      smtp_user = "matrix@gregtech.eu";
      smtp_host = "smtp.purelymail.com";
      smtp_port = 587;
      notif_from = "GregTech Matrix <matrix@gregtech.eu>";
      app_name = "Matrix";
      enable_registration = true;
      enable_metrics = true;
      report_stats = true;
      public_baseurl = baseUrl;
      default_identity_server = "https://vector.im";
      media_retention = {
        local_media_lifetime = "730d";
        remote_media_lifetime = "365d";
      };
    };
  };
}
