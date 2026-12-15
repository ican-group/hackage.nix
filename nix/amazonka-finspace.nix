{
  "2.0" = {
    sha256 = "90089d3230f16cba9b44e9a99ddd5d158f4763448ba89d2121e36bc9179d939b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-finspace-2.0-r0-f2b65a99caafef5180e872abef0121971bd796a5d9288802ac5c1bd3dc4669c7.nix;
        revNum = 0;
        sha256 = "f2b65a99caafef5180e872abef0121971bd796a5d9288802ac5c1bd3dc4669c7";
      };
      r1 = {
        nix = import ../hackage/amazonka-finspace-2.0-r1-2c5b47dac3040a0ffa6c30c8478466183e96cb57a4e6346293b8c38d1d16baa6.nix;
        revNum = 1;
        sha256 = "2c5b47dac3040a0ffa6c30c8478466183e96cb57a4e6346293b8c38d1d16baa6";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "3c3b38d12f061b8f8a274d8c66effcd413b0c527b19fc43ef348ddd4ee210192";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-finspace-2.1-r0-8f0e7f37ebd4279ce98da0f5897686f9143f79ee1f190948967579e1d86a5db0.nix;
        revNum = 0;
        sha256 = "8f0e7f37ebd4279ce98da0f5897686f9143f79ee1f190948967579e1d86a5db0";
      };
      default = "r0";
    };
  };
}