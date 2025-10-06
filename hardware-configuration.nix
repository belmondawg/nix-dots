{ config, lib, pkgs, modulesPath, ... }:

{
  	imports = [ 
		(modulesPath + "/installer/scan/not-detected.nix")
	];

  	boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
  	boot.initrd.kernelModules = [ ];
  	boot.kernelModules = [ "kvm-amd" ];
  	boot.extraModulePackages = [ ];

  	fileSystems."/" = { 
		device = "/dev/disk/by-uuid/653e90d7-2b64-46a7-8a2e-0fd3b4d456a7";
	  	fsType = "ext4";
	};

  	fileSystems."/boot" = { 
		device = "/dev/disk/by-uuid/3E23-6ABF";
	  	fsType = "vfat";
	  	options = [ "fmask=0022" "dmask=0022" ];
	};

  	swapDevices = [ 
		{ device = "/dev/disk/by-uuid/f8d41d08-304b-40f7-8754-5cf25b57e10d"; }
	];

  	networking.useDHCP = lib.mkDefault true;

  	nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  	nixpkgs.config.allowUnfree = true;

  	hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
