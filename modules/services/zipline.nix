{ config, ... }: {

  services.zipline = {

    enable = true;
    database.createLocally = true;
    settings = {
      DATASOURCE_TYPE = "s3";
      CORE_TRUST_PROXY = "true";
      CORE_RETURN_HTTPS_URLS = "true";

      FEATURES_OAUTH_REGISTRATION = "true";
      OAUTH_OIDC_CLIENT_ID = "zipline";
      OAUTH_OIDC_AUTHORIZE_URL = config.oidc.authEndpoint;
      OAUTH_OIDC_USERINFO_URL = config.oidc.userInfoEndpoint;
      OAUTH_OIDC_TOKEN_URL = config.oidc.tokenEndpoint;
      OAUTH_OIDC_END_SESSION_URL = config.oidc.endSessionEndpoint;
      OAUTH_OIDC_REDIRECT_URI = "https://bin.gregtech.eu/api/auth/oauth/oidc";
    };
    environmentFiles = [ config.sops.secrets.zipline-env.path ];
  };
  services.nginx.virtualHosts."bin.gregtech.eu".extraConfig = "client_max_body_size 160G;";
}
