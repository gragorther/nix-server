# temporary
{
  services.nginx.virtualHosts."lemvotes.org" = {
    enableACME = true;
    forceSSL = true;
    locations."/" = {
      extraConfig = ''
        default_type text/plain;
        return 200 "Will be back online soon.";
      '';
    };
  };
}
