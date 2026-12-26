{
  sops.defaultSopsFormat = "yaml";
  sops.secrets.vaultwarden-env = {
    key = "vaultwarden-env";
    mode = "0400";

    restartUnits = [
      "vaultwarden.service"
    ];
  };
  sops.secrets.synapse-extra-config = {
    key = "synapse-extra-config";
    mode = "0400";
    owner = "matrix-synapse";
    group = "matrix-synapse";
  };
  sops.secrets.zipline-env = {
    key = "zipline-env";
    mode = "0400";
    owner = "root";
    group = "root";
  };
  # sops.secrets.pict-rs-env = {
  #   key = "pict-rs-env";
  #   mode = "0400";
  #   owner = "pict-rs";
  #   group = "pict-rs";
  # };

  sops = {
    defaultSopsFile = "/etc/secrets.yaml";
    validateSopsFiles = false;

    age.sshKeyPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];
  };
}
