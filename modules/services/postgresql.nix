{ pkgs, ... }:
let
  databases = [
    "synapse"
    "pictrs"
    "ente"
  ];
in
{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_19;
    enableTCPIP = false;
    ensureDatabases = databases;
    ensureUsers = map (name: {
      inherit name;
      ensureDBOwnership = true;
      ensureClauses = {
        login = true;
      };
    }) databases;
    #map-name  system-username  database-username
    identMap = ''
      synapse matrix-synapse synapse
      pict-rs pict-rs pictrs
    '';

    #type   database   user     method   options
    authentication = ''
      local synapse synapse peer map=synapse
      local pictrs pictrs peer map=pict-rs
    '';
  };
}
