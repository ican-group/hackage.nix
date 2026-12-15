{
  "2.0" = {
    sha256 = "a777dac310764c88a980e74d4a87f46140f389817111950ce28d55fabdc8aaca";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-amplifybackend-2.0-r0-760b549c67fcfceaa844ade4ef4989ec7ed0befb60893065dca1625579a5a119.nix;
        revNum = 0;
        sha256 = "760b549c67fcfceaa844ade4ef4989ec7ed0befb60893065dca1625579a5a119";
      };
      r1 = {
        nix = import ../hackage/amazonka-amplifybackend-2.0-r1-f4d5bd67a720d383f2f9756331232f39d90e3d5c2fb5c9b0cb6166bee9792f85.nix;
        revNum = 1;
        sha256 = "f4d5bd67a720d383f2f9756331232f39d90e3d5c2fb5c9b0cb6166bee9792f85";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "eaacd46370f983e4ffef907d61e06392d99fc78447e74d9a5c188e6da9130b8c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-amplifybackend-2.1-r0-cb82589c8be0aee485ba4402106327568ad346fa6194464976347ed36cdc0f57.nix;
        revNum = 0;
        sha256 = "cb82589c8be0aee485ba4402106327568ad346fa6194464976347ed36cdc0f57";
      };
      default = "r0";
    };
  };
}