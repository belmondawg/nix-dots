{ config, lib, pkgs, ... }:

{
    imports =
    [
      ./hardware-configuration.nix
    ];

    # boot loader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    # networking
    networking.hostName = "kwatera";
    networking.networkmanager.enable = true;

    # iphone usb tethering driver
    services.usbmuxd.enable = true;
    
    # timezone
    time.timeZone = "Europe/Warsaw";

    # kb layout
    i18n.defaultLocale = "en_US.UTF-8";

    # audio
    services.pipewire.enable = false;
    services.pulseaudio.enable = true;
    services.pulseaudio.support32Bit = true; 

    # x11
    services.xserver = {
	    enable = true;
	    autoRepeatDelay = 200;
	    autoRepeatInterval = 35;
  	    windowManager.i3.enable = true;
        displayManager.sessionCommands = ''
            xrandr --output DP-3 --mode 1920x1080 --rate 165
            xinput set-prop "11" "libinput Accel Profile Enabled" 0 1 0
        '';
    };

    services.displayManager.ly.enable = true;

    # user configuration
    users.users.soltys = {
        isNormalUser = true;
        extraGroups = [ "wheel" ]; 
        shell = pkgs.zsh;
        packages = with pkgs; [
            tree
        ];
    };

    # shell
    programs.zsh = {
  		enable = true;

		oh-my-zsh = {
    		enable = true;
    		plugins = [ "git" ];
  		};

  		shellAliases = {
  		  	ll = "ls -l";
  		  	nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#kwatera";
  		};
	};

    # system packages
    environment.systemPackages = with pkgs; [
        zsh
        vim
        wget
        git
        kitty
        btop
        pfetch
        usbmuxd
        libimobiledevice
        pavucontrol
    ];

    fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
    ];

    # footer
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    system.stateVersion = "25.05"; 
}