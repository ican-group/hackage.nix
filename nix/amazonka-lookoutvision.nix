{
  "2.0" = {
    sha256 = "3131b51505c178137829b002e37404d5694054736148a69b21d0ee9ef7e493fa";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-lookoutvision-2.0-r0-fcb5771af47159f378db4c6663c82c56f96d168174e0f4cc4a0b107c27d3189e.nix;
        revNum = 0;
        sha256 = "fcb5771af47159f378db4c6663c82c56f96d168174e0f4cc4a0b107c27d3189e";
      };
      r1 = {
        nix = import ../hackage/amazonka-lookoutvision-2.0-r1-3d74cf04428b0c47385114d1878cf1116f2bdc316c35fc44831a9b85e9d0e4e3.nix;
        revNum = 1;
        sha256 = "3d74cf04428b0c47385114d1878cf1116f2bdc316c35fc44831a9b85e9d0e4e3";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "0dc9008d9c16ec06fa8cbb3610a5a4b0bec3f2a032b29e34d238b433807e26f1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-lookoutvision-2.1-r0-ded3b3c6bde784e3c399c3e33f6e8db82d9f818f9717aab5c9015ab2dd1016ee.nix;
        revNum = 0;
        sha256 = "ded3b3c6bde784e3c399c3e33f6e8db82d9f818f9717aab5c9015ab2dd1016ee";
      };
      default = "r0";
    };
  };
}