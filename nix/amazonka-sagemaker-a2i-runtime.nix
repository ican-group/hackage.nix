{
  "2.0" = {
    sha256 = "355d1926b260b157082d7cadd5982788ac6d3fd2490b56ff92f53c3d4a74863b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sagemaker-a2i-runtime-2.0-r0-67c83851028be8f888c76d1f21083eebd3d7f0e01a070223f4bbe193eb99dcc2.nix;
        revNum = 0;
        sha256 = "67c83851028be8f888c76d1f21083eebd3d7f0e01a070223f4bbe193eb99dcc2";
      };
      r1 = {
        nix = import ../hackage/amazonka-sagemaker-a2i-runtime-2.0-r1-03aa2d1819614dc49daefc65d099d19b4feeb6440d684acd3075dedaa3106ce0.nix;
        revNum = 1;
        sha256 = "03aa2d1819614dc49daefc65d099d19b4feeb6440d684acd3075dedaa3106ce0";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "c1b762f83ccb087272ee2daf2006d066e1da1cddc66e85e8920f4236b760e6a8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sagemaker-a2i-runtime-2.1-r0-05d5df794af37c006d0bb3b1328e9db83902c488d2a23f7435d12985f4d67158.nix;
        revNum = 0;
        sha256 = "05d5df794af37c006d0bb3b1328e9db83902c488d2a23f7435d12985f4d67158";
      };
      default = "r0";
    };
  };
}