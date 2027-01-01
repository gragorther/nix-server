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
  sops.secrets.pict-rs-env = {
    key = "pict-rs-env";
    mode = "0400";
    owner = "root";
    group = "root";
  };
  sops.secrets.ente-key = {
    key = "ente/key";
    mode = "0400";
    owner = "ente";
    group = "ente";
  };

  sops.secrets.ente-secret = {
    key = "ente/secret";
    mode = "0400";
    owner = "ente";
    group = "ente";
  };

  sops.secrets = {
    ente-encryption-key = {
      key = "ente/encryption-key";
      mode = "0400";
      owner = "ente";
      group = "ente";
    };
    ente-hash-key = {
      key = "ente/hash-key";
      mode = "0400";
      owner = "ente";
      group = "ente";
    };
    ente-jwt-secret = {
      key = "ente/jwt-secret";
      mode = "0400";
      owner = "ente";
      group = "ente";
    };
    ente-smtp-password = {
      key = "ente/smtp-password";
      mode = "0400";
      owner = "ente";
      group = "ente";
    };
    dns-challenge = {
      key = "dns-challenge";
      mode = "0400";
      owner = "acme";
      group = "acme";
    };
    miniflux-client-secret = {
      key = "miniflux-client-secret";
      mode = "0400";
      owner = "root";
      group = "root";
    };
  };

  sops = {
    defaultSopsFile = "/etc/secrets.yaml";
    validateSopsFiles = false;

    age.sshKeyPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
    ];
  };
}
