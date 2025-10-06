{ config, pkgs, ... }:

let
  	dotfiles = "${config.home.homeDirectory}/dotfiles/config";
  	create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  	configs = {
    	i3 = "i3";
		kitty = "kitty";
  	};
in

{
	home.username = "soltys";
	home.homeDirectory = "/home/soltys";
	home.stateVersion = "25.05";

	programs.git.enable = true;
	
	home.packages = with pkgs; [
		librewolf
		discord
		vscode
		spotify
	];

	xdg.configFile = builtins.mapAttrs(name: subpath: {
      	source = create_symlink "${dotfiles}/${subpath}";
      	recursive = true;
    }) configs;
}
