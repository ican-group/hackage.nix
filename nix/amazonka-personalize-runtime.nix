{
  "2.0" = {
    sha256 = "50a5ba5290d973d3c5afde022a4b4007e0fb4c830d98409fc3b8c98da9703777";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-personalize-runtime-2.0-r0-9714c90e5d6427beb6e853c55c0614ed90bd27a3f28490fbd568619db5d565bf.nix;
        revNum = 0;
        sha256 = "9714c90e5d6427beb6e853c55c0614ed90bd27a3f28490fbd568619db5d565bf";
      };
      r1 = {
        nix = import ../hackage/amazonka-personalize-runtime-2.0-r1-90b4b9c1117f7f1178c3b5926b8981946bd9635708a712222ed04c6e0443ada2.nix;
        revNum = 1;
        sha256 = "90b4b9c1117f7f1178c3b5926b8981946bd9635708a712222ed04c6e0443ada2";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "184467d13ce4c04bd4f772327bca2d77bef84bdfea21dd35cdb5e8b9faf9def3";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-personalize-runtime-2.1-r0-f2392c4525cec4707901f645dfa723cb67ce699b71e94158b504eec0fdab8672.nix;
        revNum = 0;
        sha256 = "f2392c4525cec4707901f645dfa723cb67ce699b71e94158b504eec0fdab8672";
      };
      default = "r0";
    };
  };
}