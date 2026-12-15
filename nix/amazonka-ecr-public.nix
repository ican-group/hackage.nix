{
  "2.0" = {
    sha256 = "76cdf2feabc26975a6e1f0989022637292c25bbfc31c4bf1648244572a91af00";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ecr-public-2.0-r0-3a4173d754d44da4f44adad5ad240626a0d5b74d043c015cfd1e9c6880804717.nix;
        revNum = 0;
        sha256 = "3a4173d754d44da4f44adad5ad240626a0d5b74d043c015cfd1e9c6880804717";
      };
      r1 = {
        nix = import ../hackage/amazonka-ecr-public-2.0-r1-18756970558f9a03992cbe5b2d4ee9fe066e2f679f894681ecdeaea5aef38b86.nix;
        revNum = 1;
        sha256 = "18756970558f9a03992cbe5b2d4ee9fe066e2f679f894681ecdeaea5aef38b86";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "f66c28396ba3e1a18c02725f6fee8cd339017ab4b4611c2351368cdb76788991";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ecr-public-2.1-r0-e6059af30d34de13ad886de8c899fd3a7d1d5e70c03018018c26881b1af7fbdb.nix;
        revNum = 0;
        sha256 = "e6059af30d34de13ad886de8c899fd3a7d1d5e70c03018018c26881b1af7fbdb";
      };
      default = "r0";
    };
  };
}