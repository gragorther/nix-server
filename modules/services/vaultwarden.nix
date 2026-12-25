{
  services.vaultwarden = {

    enable = true;
    domain = "vaultwarden.gregtech.eu";
    configureNginx = true;
    config = {
      SIGNUPS_ALLOWED = false;
    };
  };
  services.nginx.virtualHosts."vaultwarden.gregtech.eu".enableACME = true;
}
