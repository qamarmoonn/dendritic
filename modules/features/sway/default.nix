{ ... }: {
  flake.nixosModules.sway = { config, pkgs, ... }:
    {
        environment.systemPackages = with pkgs; [
	    wl-clipboard   # copy/paste	    
	    mako           # notifications
	    rofi	   # application launcher
	    slurp	   # selection tool for grim (screenshot)

	    firefox
	];	
	
	programs.sway = {
  	  enable = true;
  	  wrapperFeatures.gtk = true;  # fixes common issues with GTK 3 apps
  	};

	fonts.packages = with pkgs; [
	  nerd-fonts.iosevka
	];

    };
}
