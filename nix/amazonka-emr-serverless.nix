{
  "2.0" = {
    sha256 = "a5f71c6ddce5cb5a9d9ed6d97795b8d5d28b16c84bda8182e9a5914ea287c9ab";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-emr-serverless-2.0-r0-df271107a52c0a733bb7b7c0f0c2939a854bd2ee9730e7c69baec2812ea3bd27.nix;
        revNum = 0;
        sha256 = "df271107a52c0a733bb7b7c0f0c2939a854bd2ee9730e7c69baec2812ea3bd27";
      };
      r1 = {
        nix = import ../hackage/amazonka-emr-serverless-2.0-r1-3485996bbcf96a14e8f86fcdbcb2615b5a5a1850c091104e147b723c59ebb2d8.nix;
        revNum = 1;
        sha256 = "3485996bbcf96a14e8f86fcdbcb2615b5a5a1850c091104e147b723c59ebb2d8";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "e8725415fc6ce5306da29928dfbf3ad0487646e20c21da94d53f01cca50e3c1b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-emr-serverless-2.1-r0-dc561f6203ba8ff29b484b49d256e728f7f7693cd002d09fe59569bb4813d038.nix;
        revNum = 0;
        sha256 = "dc561f6203ba8ff29b484b49d256e728f7f7693cd002d09fe59569bb4813d038";
      };
      default = "r0";
    };
  };
}