{ ... }: {
    flake.nixosModules.ssh = { config, ... }: {
	services.openssh.enable = true;	

	services.tailscale.enable = true;
    };
}
