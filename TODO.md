# TODO

## To do

### Desktop and apps

- [ ] Add scrolling screenshots
- [ ] Enable the OpenCode proxy wrapper and theme
- [ ] Set up wl-mirror
- [ ] Add window rules for screencasting

### Audio and display

- [ ] Save and restore screen brightness across reboots
- [ ] Save and restore output volume and mute state across reboots (currently starts unmuted at 100%)
- [ ] Save and restore microphone volume and mute state across reboots
- [ ] Save and restore selected audio input and output devices across reboots

### System and development

- [ ] Fix overlays as a replacement for `self'.packages`
- [ ] Review the existing Nix and Python development shells for missing pieces
- [ ] Create a custom direnv wrapper (NixOS direnv integration is already enabled)
- [ ] Investigate `${pkgs.stdenv...}` in Fish
- [ ] Replace deprecated `wlib.toKdl` calls with `wlib.generators.toKdl`
- [ ] Replace `services.pipewire.jack.enable` with the `pw-jack` wrapper where needed

## Done

- [x] Configure Firefox
- [x] Set up video viewing with MPV
- [x] Configure Bat theme cache rebuilding
- [x] Configure the proxy through Clash Verge
- [x] Configure Fastfetch
- [x] Check wrapper systemd packages — keep `systemd.packages` for packaged units
- [x] Fix the Niri border
- [x] Set Noctalia opacity to 0.97
- [x] Configure GTK
- [x] Configure Starship
- [x] Configure Qt
- [x] Configure Kvantum
- [x] Configure fonts
- [x] Configure icons
- [x] Set Yazi as the default file chooser
- [x] Set up Udiskie
- [x] Add OCR
- [x] Add a color picker
- [x] Add screenshots
- [x] Add CLIamp
- [x] Add Voxtype
- [x] Apply the Telegram theme
- [x] Add and theme LibreOffice
- [x] Set up virtual machines
- [x] Fix the Neovim theme requiring a reboot
- [x] Move systemd services into wrappers (see Voxtype)
- [x] Disable Clash Verge update checks
- [x] Add Times New Roman fonts
- [x] Set up photo viewing
- [x] Set up Telegram
