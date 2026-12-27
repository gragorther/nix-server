{ config, ... }: {
  services.nginx.virtualHosts."dav.${config.networking.domain}" = {
    locations."/".extraConfig = ''
      proxy_set_header     X-Remote-User $remote_user;
      proxy_set_header     Host $host;
    '';
    basicAuthFile = "/etc/nginx/basicauth";
  };
  services.radicale = {
    enable = true;
    settings = {
      auth = {
        type = "http_x_remote_user";
      };
      sharing = {
        type = "csv";
        collection_by_token = true;
        collection_by_map = true;
        permit_create_token = true;
        permit_create_map = true;
        permit_properties_overlay = true;
        enforce_properties_overlay = true;
      };
      server = {
        max_connections = 0;
      };
    };
  };
}
