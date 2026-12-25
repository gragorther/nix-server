{
  sops.secrets.vaultwarden-env = {
    format = "yaml";
    key = "vaultwarden-env";
    mode = "0400";

    restartUnits = [
      "vaultwarden.service"
    ];
  };
  sops.secrets.synapse-extra-config = {
    key = "synapse-extra-config";
    format = "yaml";
    mode = "0400";
    owner = "matrix-synapse";
    group = "matrix-synapse";
  };
  sops.secrets.zipline-env = {
    key = "zipline-env";
    format = "yaml";
    mode = "0400";
    owner = "root";
    group = "root";
  };

  sops = {
    defaultSopsFile = "/etc/secrets.yaml";
    validateSopsFiles = false;

    age.sshKeyPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];
  };
}
