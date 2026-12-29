{
  "0.1.0.0" = {
    sha256 = "7c5f1215df52805d21bfa4114034f5eaa2bc0764d2bae336b36645b74e0e8d97";
    revisions = {
      r0 = {
        nix = import ../hackage/heos-0.1.0.0-r0-b2895e1ccd5763e2611a6595476da8f0ce3065ac7ba8bdb6e62afe04fac8b4b2.nix;
        revNum = 0;
        sha256 = "b2895e1ccd5763e2611a6595476da8f0ce3065ac7ba8bdb6e62afe04fac8b4b2";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "55195b3946fc8fbcaf63f4db21b3bd6fa7d76ea7f40f9e15fc7fa140ea33e390";
    revisions = {
      r0 = {
        nix = import ../hackage/heos-0.2.0.0-r0-a036bd556ed9f1d761cb47e0dc4073133aa9beeff3c85c8ea0ea63cd7ccb0557.nix;
        revNum = 0;
        sha256 = "a036bd556ed9f1d761cb47e0dc4073133aa9beeff3c85c8ea0ea63cd7ccb0557";
      };
      default = "r0";
    };
  };
}