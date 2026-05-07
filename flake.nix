{
  description = "nixos Test case example (hello, world!) version";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in 
  {
    # use: nixpkgs.lib.nixos.runTest
    # need:
    # - testModule.name
    # - runTest.hostPkgs
    # - can imports testModules path
    checks.x86_64-linux.calc = nixpkgs.lib.nixos.runTest {
        hostPkgs = pkgs;
        imports = [ ./tests/test_calc.nix ];
      };
    
    # use custom platform nixpkgs: pkgs.testers.runNixOSTest
    # auto handle testModule.name and pkgs mapping
    checks.x86_64-linux.calc2 = pkgs.testers.runNixOSTest (import ./tests/test_calc.nix);
  };
}

