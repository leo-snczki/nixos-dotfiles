{ pkgs, ... }:

{
  services = {
    displayManager.sddm.enable = true;
    displayManager.defaultSession = "none+awesome";
    xserver = {
      enable = true;
      wacom.enable = true;
      # Keyboard layouts: English (US, international with dead keys) and
      # Portuguese (Brazil). Switch with Super+Alt+Space (awesome/hotkeys/keyboard.lua).
      xkb = {
        layout = "us,br";
        variant = "intl,";
      };
      windowManager.awesome = {
        enable = true;
        luaModules = with pkgs.luaPackages; [
          luarocks
          luadbi-mysql
        ];
      };
    };
  };
}
