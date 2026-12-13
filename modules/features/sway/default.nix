{ ... }: {
  flake.nixosModules.sway = { config, pkgs, ... }:
    {
        environment.systemPackages = with pkgs; [
	    wl-clipboard   # copy/paste	    
	    mako           # notifications
	];	
	
	programs.sway = {
  	  enable = true;
  	  wrapperFeatures.gtk = true;  # fixes common issues with GTK 3 apps
  	};

    };
}
