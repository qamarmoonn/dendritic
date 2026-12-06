{ inputs, ... }: {
  flake.nixosModules.gaming = { pkgs, ... }:
    let
        lunarclientPkg = inputs.lunar-client.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
          environment.systemPackages = with pkgs; [
	    discord
	    lunarclientPkg
	    prismlauncher
          ];	

	  programs.steam = {
	      enable = true;
	  };
	
	hardware.bluetooth = {
          enable = true;
          powerOnBoot = false;
        };
    };
}
