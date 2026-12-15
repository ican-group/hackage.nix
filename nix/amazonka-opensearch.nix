{
  "2.0" = {
    sha256 = "465110f244fdcf951545e871a2e919d152915b9f555fd5c7ed68dacecf650f92";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-opensearch-2.0-r0-d453d01524d94a277feca03b5f21c3e7e40d806f6ca23eb4edc600b8c2631045.nix;
        revNum = 0;
        sha256 = "d453d01524d94a277feca03b5f21c3e7e40d806f6ca23eb4edc600b8c2631045";
      };
      r1 = {
        nix = import ../hackage/amazonka-opensearch-2.0-r1-d832a423fbca7cb3250f485118ee3d5e3e65acb87d66da3e908f57bfb026ac7d.nix;
        revNum = 1;
        sha256 = "d832a423fbca7cb3250f485118ee3d5e3e65acb87d66da3e908f57bfb026ac7d";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "08f4b5decd2674a49ead75da4cea6857aa338bebc2872d676909e94eee9986e7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-opensearch-2.1-r0-02f05c64cac83532179f9d87a80ad8f3dd51179e6eb76a9a8523a36b5e084f70.nix;
        revNum = 0;
        sha256 = "02f05c64cac83532179f9d87a80ad8f3dd51179e6eb76a9a8523a36b5e084f70";
      };
      default = "r0";
    };
  };
}