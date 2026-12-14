{ lib, pkgs, shared, ... }:

{
  home.packages = with pkgs; [
    coreutils-prefixed
  ];

  home.homeDirectory = "/Users/kremeshnoi";

  home.file.".glzr/glazewm/config.yaml".source = ./glazewm/config.yaml;
  home.file.".glzr/glazewm/kill-workspace.sh".source = ./glazewm/kill-workspace.sh;
  home.file.".glzr/glazewm/watchdog.py".source = ./glazewm/watchdog.py;
  home.file."Library/LaunchAgents/glazewm-watchdog.plist".source = ./glazewm/watchdog.plist;
  home.activation.glazewmWatchdog = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run /bin/launchctl bootout "gui/$(id -u)/glazewm-watchdog" 2>/dev/null || true
    run /bin/launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/glazewm-watchdog.plist"
  '';
  xdg.configFile."swiftbar/glazewm.sh".source = ./swiftbar/glazewm.sh;

  dotfiles.herdrKeys = "${shared}/herdr/keys-macos.toml";

  home.file."Library/Application Support/lazygit/config.yml".source = "${shared}/lazygit/config.yml";
  home.file."Library/Application Support/lazydocker/config.yml".source = "${shared}/lazydocker/config.yml";
}
