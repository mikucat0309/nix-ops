{ inputs, ... }:
let
  dir = "${inputs.secrets}/hosts/cc-router";
in
{
  age.identityPaths = [ "/var/lib/agenix/age.key" ];

  age.secrets = {
    wg0-key = {
      file = "${dir}/wireguard/wg0.key.age";
      owner = "systemd-network";
      group = "systemd-network";
      mode = "0400";
    };
    user-password.file = "${dir}/password.age";
    openfortivpn-test-user.file = "${dir}/openfortivpn/test_user.age";
    openfortivpn-test-password.file = "${dir}/openfortivpn/test_password.age";
  };
}
