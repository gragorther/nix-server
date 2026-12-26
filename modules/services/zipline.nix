{ config, ... }: {

  services.zipline = {

    enable = true;
    database.createLocally = true;
    settings = {
      DATASOURCE_TYPE = "s3";
      CORE_TRUST_PROXY = "true";
      CORE_RETURN_HTTPS_URLS = "true";
    };
    environmentFiles = [ config.sops.secrets.zipline-env.path ];
  };
  services.nginx.virtualHosts."bin.gregtech.eu".extraConfig = "client_max_body_size 160G;";

}
