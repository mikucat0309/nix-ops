{
  services.openssh = {
    enable = true;
    openFirewall = false;
    hostKeys = [
      {
        type = "mldsa44-ed25519";
        path = "/var/lib/ssh/ssh_host_mldsa44_ed25519_key";
      }
      {
        type = "ecdsa";
        bits = 384;
        path = "/var/lib/ssh/ssh_host_ecdsa_key";
      }
    ];
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      HostKeyAlgorithms = "ssh-mldsa44-ed25519,ecdsa-sha2-nistp384";
      PubkeyAcceptedAlgorithms = "ssh-mldsa44-ed25519,ecdsa-sha2-nistp384";
      KexAlgorithms = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
        "sntrup761x25519-sha512@openssh.com"
      ];
    };
  };
}
