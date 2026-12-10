{
  "1.0" = {
    sha256 = "0fc19f797b924c9a4b33fc8129f596ca8bf036790dc4ad60514ac464f98b23bd";
    revisions = {
      r0 = {
        nix = import ../hackage/haskell-gha-1.0-r0-65ec921905fef257cde8013dd1b42bb7e557ef4506cf3e34cd9767b77b79d4f5.nix;
        revNum = 0;
        sha256 = "65ec921905fef257cde8013dd1b42bb7e557ef4506cf3e34cd9767b77b79d4f5";
      };
      default = "r0";
    };
  };
  "1.1" = {
    sha256 = "0e6a68aeb651be8c95e7b053b1bf78e90131646d5b5d5032fec6fc9b25056ae1";
    revisions = {
      r0 = {
        nix = import ../hackage/haskell-gha-1.1-r0-82aa29003d3d10ef38fd9ff493e9d03a7e813dac232fb79f29a4e956f700cadd.nix;
        revNum = 0;
        sha256 = "82aa29003d3d10ef38fd9ff493e9d03a7e813dac232fb79f29a4e956f700cadd";
      };
      default = "r0";
    };
  };
}