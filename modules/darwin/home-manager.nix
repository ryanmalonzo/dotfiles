{
  inputs,
  self,
  username,
  ...
}:
{
  imports = [ inputs.home-manager.darwinModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit self; };
    users.${username}.imports = [
      ../home
      inputs.sops-nix.homeManagerModules.sops
    ];
  };
}
