{ pkgs, ... }:
{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet -t -r --remember-session --sessions /run/current-system/sw/share/wayland-sessions";
      };
    };
  };
}
