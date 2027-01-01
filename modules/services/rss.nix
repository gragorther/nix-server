{ config, ... }:
let
  domain = "rss.${config.networking.domain}";
in
{
  services.miniflux = {
    enable = true;
    createDatabaseLocally = true;
    config = {
      CREATE_ADMIN = false;
      BASE_URL = "https://${domain}";
      CLEANUP_ARCHIVE_READ_DAYS = -1;
      CLEANUP_ARCHIVE_UNREAD_DAYS = -1;

      # we already set HSTS via Nginx
      DISABLE_HSTS = true;

      # we have OIDC
      DISABLE_LOCAL_AUTH = true;
      LISTEN_ADDR = "127.0.0.1:3947";

      # OIDC
      OAUTH2_PROVIDER = "oidc";
      OAUTH2_CLIENT_ID = "miniflux";
      OAUTH2_CLIENT_SECRET_FILE = "";
      OAUTH2_REDIRECT_URL = "${config.services.miniflux.config.BASE_URL}/oauth2/oidc/callback";
      OAUTH2_OIDC_DISCOVERY_ENDPOINT = "";

    };
  };
}
