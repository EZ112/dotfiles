{ config, ... }:
{
  virtualisation.docker = {
    enable = false;

    rootless = {
      enable = true;
      setSocketVariable = true;

      daemon.settings = {
        data-root = "${config.users.users.ez.home}/.local/share/docker";
        registry-mirrors = [ "https://mirror.gcr.io" ];
      };
    };
  };
}
