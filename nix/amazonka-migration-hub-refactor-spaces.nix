{
  "2.0" = {
    sha256 = "d348abdd1808dc2162084ee66c1db5eb98397aa96c28de0a28cd64679ce29082";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migration-hub-refactor-spaces-2.0-r0-1fa5bfd033e6a2dcdd7de20b6b034ca32fe836fc3479d15469a3e22268caa3a6.nix;
        revNum = 0;
        sha256 = "1fa5bfd033e6a2dcdd7de20b6b034ca32fe836fc3479d15469a3e22268caa3a6";
      };
      r1 = {
        nix = import ../hackage/amazonka-migration-hub-refactor-spaces-2.0-r1-d98a9eb569e763cb80c3101acb3407522701c03d23f6f62cb4ceba3a52b6e793.nix;
        revNum = 1;
        sha256 = "d98a9eb569e763cb80c3101acb3407522701c03d23f6f62cb4ceba3a52b6e793";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "f564ef7d716d7d56e95d6c053aed2d2bff03c7786f0627521049cfd4ee260495";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migration-hub-refactor-spaces-2.1-r0-8ae882d51ab044976dbb9ee4009b695fba88d418dacd932d9a6d3576f5e2d5ff.nix;
        revNum = 0;
        sha256 = "8ae882d51ab044976dbb9ee4009b695fba88d418dacd932d9a6d3576f5e2d5ff";
      };
      default = "r0";
    };
  };
}