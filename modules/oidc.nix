{ config, lib, ... }:
let
  issuer = lib.removeSuffix "/" config.oidc.issuer;
in
{
  options.oidc = {
    issuer = lib.mkOption {
      type = lib.types.str;
      description = "Base OIDC issuer URL.";
    };

    authEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/protocol/openid-connect/auth";
    };

    tokenEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/protocol/openid-connect/token";
    };

    userInfoEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/protocol/openid-connect/userinfo";
    };
    introspectionEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/protocol/openid-connect/token/introspect";
    };
    endSessionEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/protocol/openid-connect/logout";
    };
    discoveryEndpoint = lib.mkOption {
      type = lib.types.str;
      default = "${issuer}/.well-known/openid-configuration";
    };
  };
}
