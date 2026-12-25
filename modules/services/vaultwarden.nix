{ config, ... }: {
  services.vaultwarden = {

    enable = true;
    domain = "vaultwarden.gregtech.eu";
    configureNginx = true;
    environmentFile = config.sops.secrets.vaultwarden-env.path;
    config = {
      SIGNUPS_ALLOWED = false;
    };
  };
  services.nginx.virtualHosts."vaultwarden.gregtech.eu".enableACME = true;
}
