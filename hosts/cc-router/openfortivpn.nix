{
  config,
  lib,
  pkgs,
  ...
}:
let
  secrets = config.age.secrets;
in
{
  systemd.services.openfortivpn-test = {
    description = "ccvpn.it.cs.nycu.edu.tw test realm";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];

    script = ''
      user=$(< ${secrets.openfortivpn-test-user.path})
      password=$(< ${secrets.openfortivpn-test-password.path})
      cat > "$RUNTIME_DIRECTORY/config" <<EOF
      host = ccvpn.it.cs.nycu.edu.tw
      port = 443
      trusted-cert = d9921fc2c7702e215826ea75b17511f3d59b7d5ed328b92e29b79307e90c84f9
      realm = test
      set-routes = 0
      set-dns = 0
      username = $user
      password = $password
      EOF
      exec ${lib.getExe pkgs.openfortivpn} -c "$RUNTIME_DIRECTORY/config"
    '';

    serviceConfig = {
      Type = "notify";
      Restart = "on-failure";
      RestartSec = "30s";
      RuntimeDirectory = "openfortivpn-test";
      RuntimeDirectoryMode = "0700";
      UMask = "0077";
      PrivateTmp = true;
    };
  };
}
