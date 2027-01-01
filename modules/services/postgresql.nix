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
    settings = {
      max_connections = 200;
    };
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

      superuser_map root postgres
      superuser_map postgres postgres
    '';

    authentication = lib.mkOverride 10 ''
      local synapse synapse peer map=synapse
      local pictrs pictrs peer map=pict-rs

      # Lemvotes connects to Lemmy's database.
      local lemmy lemvotes peer

      # Allow root and postgres to log in as the PostgreSQL superuser.
      local all postgres peer map=superuser_map

      # Allow same-name system users to access same-name databases.
      local sameuser all peer
    '';
  };
}
