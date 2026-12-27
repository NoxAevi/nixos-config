{ ... }:

{
	
	environment.persistence."/nix/persist" = {
		enable = true;
		hideMounts = true;

		files = [
			"/etc/machine-id" #check if needed
			"/var/lib/swapfile"
		];

		directories = [
			"/etc/nixos"
			"/var/log"
			"/var/lib/bluetooth"
			"/var/lib/nixos"
			"/var/lib/systemd/coredump"
			"/var/lib/systemd/timers"
			"/etc/NetworkManager/system-connections"

			"/var/lib/flatpak"
		];
	};

	swapDevices = [{
		device = "/var/lib/swapfile";
		size = 32*1024;
	}];

	boot.loader = {
		grub = {
			enable = true;
			device = "nodev";
			efiSupport = true;
		};
		efi.canTouchEfiVariables = true;
	};

	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};



}
