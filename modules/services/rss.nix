{ config, ... }:
let
  domain = "rss.${config.networking.domain}";
in
{
  systemd.services.miniflux.serviceConfig.LoadCredential =
    "oauth2-client-secret:${config.sops.secrets.miniflux-client-secret.path}";
  services.miniflux = {
    enable = true;
    createDatabaseLocally = true;
    config = rec {
      CREATE_ADMIN = false;
      BASE_URL = "https://${domain}";
      CLEANUP_ARCHIVE_READ_DAYS = -1;
      CLEANUP_ARCHIVE_UNREAD_DAYS = -1;

      # we already set HSTS via Nginx
      DISABLE_HSTS = 1;

      # we have OIDC
      DISABLE_LOCAL_AUTH = 1;
      LISTEN_ADDR = "127.0.0.1:3947";

      # OIDC
      OAUTH2_PROVIDER = "oidc";
      OAUTH2_CLIENT_ID = "miniflux";
      OAUTH2_CLIENT_SECRET_FILE = "%d/oauth2-client-secret";
      OAUTH2_REDIRECT_URL = "${BASE_URL}/oauth2/oidc/callback";
      OAUTH2_OIDC_DISCOVERY_ENDPOINT = "https://${config.services.keycloak.settings.hostname}/realms/master";
      OAUTH2_USER_CREATION = 1;
    };
  };
}
