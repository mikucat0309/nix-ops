{
  virtualisation.oci-containers = {
    backend = "podman";

    containers."rustfs" = {
      image = "docker.io/rustfs/rustfs:1.1.0";
      ports = [
        "127.0.0.1:9000:9000"
        "127.0.0.1:9001:9001"
      ];
      environment = {
        RUSTFS_CORS_ALLOWED_ORIGINS = "http://127.0.0.1:9001";
        RUSTFS_BOOTSTRAP_ENDPOINT = "http://127.0.0.1:9000";
      };
      environmentFiles = [ "/var/lib/rustfs/.env" ];
      volumes = [
        "rustfs-data:/data"
        "rustfs-logs:/logs"
        "${./buckets.json}:/etc/rustfs/bootstrap/buckets.json:ro"
      ];
    };

    containers."rclone" = {
      image = "docker.io/rclone/rclone:1.76.1";
      dependsOn = [ "rustfs" ];
      networks = [ "host" ];
      environment = {
        RCLONE_CONFIG_RUSTFS_TYPE = "s3";
        RCLONE_CONFIG_RUSTFS_PROVIDER = "Minio";
        RCLONE_CONFIG_RUSTFS_ENDPOINT = "http://127.0.0.1:9000";
      };
      environmentFiles = [ "/var/lib/rclone/.env" ];
      volumes = [ "rclone-cache:/cache" ];
      cmd = [
        "serve"
        "nfs"
        "rustfs:immich-uploads"
        "--addr=0.0.0.0:2049"
        "--cache-dir=/cache"
        "--vfs-cache-mode=full"
        "--nfs-cache-type=disk"
      ];
    };

    containers."caddy" = {
      image = "docker.io/library/caddy:2.11.9";
      networks = [ "host" ];
      volumes = [ "${./Caddyfile}:/etc/caddy/Caddyfile:ro" ];
    };
  };
}
