{
  "2.0" = {
    sha256 = "962ef8a63a62473bc591d61c6949c2e7383aa42dcc5892f73200a63ac62d4276";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kinesis-video-signaling-2.0-r0-6ee492d376169c7e28d06b32321f073016cafca25394569356624cc162deea1f.nix;
        revNum = 0;
        sha256 = "6ee492d376169c7e28d06b32321f073016cafca25394569356624cc162deea1f";
      };
      r1 = {
        nix = import ../hackage/amazonka-kinesis-video-signaling-2.0-r1-42d7da867898ce73b7c7b61af475a6fdf364c9d820e21b1ff5a94e6698f1263e.nix;
        revNum = 1;
        sha256 = "42d7da867898ce73b7c7b61af475a6fdf364c9d820e21b1ff5a94e6698f1263e";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "605d4bf5b3126322dc089b5873c9c732656effb4817c8fec13d00a75c7d2ec7b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kinesis-video-signaling-2.1-r0-a3d496f00501283e5d9409884065104ed8f61311eb3bad3413205460b1d916cc.nix;
        revNum = 0;
        sha256 = "a3d496f00501283e5d9409884065104ed8f61311eb3bad3413205460b1d916cc";
      };
      default = "r0";
    };
  };
}