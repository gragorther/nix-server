{ pkgs, ... }:
let
  databases = [
    "synapse"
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
    }) databases;
    identMap = "synapse matrix-synapse synapse";
    authentication = ''
      local synapse synapse peer map=synapse
    '';
  };
}
