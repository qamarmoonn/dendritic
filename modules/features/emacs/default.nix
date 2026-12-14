{ ... }: {
    flake.nixosModules.emacs = { pkgs, ... }: {
	environment.systemPackages = with pkgs; [
	    emacs
	];
    };
}
