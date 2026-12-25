{
  sops.secrets.vaultwarden-env = {
    format = "yaml";
    key = "vaultwarden-env";
    mode = "0400";

    restartUnits = [
      "vaultwarden.service"
    ];
  };

  sops = {
    defaultSopsFile = "/etc/secrets.yaml";
    validateSopsFiles = false;

    age.sshKeyPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];
  };
}
