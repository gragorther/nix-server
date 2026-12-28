{ pkgs, lib, ... }:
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

      superuser_map      root      postgres
      superuser_map      postgres  postgres
      # Let other names login as themselves
      superuser_map      /^(.*)$   \1
    '';

    #type   database   user     method   options
    authentication = lib.mkOverride 10 ''
      local synapse synapse peer map=synapse
      local pictrs pictrs peer map=pict-rs

      local sameuser all peer map=superuser_map
    '';
  };
}
