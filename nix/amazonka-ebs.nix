{
  "2.0" = {
    sha256 = "50685c275c99b30f0b6b7cbea33449385da3dfd80bc75b1104d9824c1bf56e36";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ebs-2.0-r0-f84faf68e4ca67da0f43e957be08f7047b7e91f73a7087642de3bedb9cac80f8.nix;
        revNum = 0;
        sha256 = "f84faf68e4ca67da0f43e957be08f7047b7e91f73a7087642de3bedb9cac80f8";
      };
      r1 = {
        nix = import ../hackage/amazonka-ebs-2.0-r1-996b89c98535de8ea2f411d047b5da8d880972835a9a850ca067a9378965b0ef.nix;
        revNum = 1;
        sha256 = "996b89c98535de8ea2f411d047b5da8d880972835a9a850ca067a9378965b0ef";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "8523535271ca447531bc08bcbdd66aa6f75c78ad91f2d3eb79423f9c50719254";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ebs-2.1-r0-daf7d249d1b3ab444b325b2406405082eaec2479e13a1d396916a176f6328a06.nix;
        revNum = 0;
        sha256 = "daf7d249d1b3ab444b325b2406405082eaec2479e13a1d396916a176f6328a06";
      };
      default = "r0";
    };
  };
}