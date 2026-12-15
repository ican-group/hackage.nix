{
  "2.0" = {
    sha256 = "5ba2bd7d32f6dfeea5e7d81e0025f23b2c3d1d118af004018a9edb8798968f0c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-memorydb-2.0-r0-f3ec98887aa9ddecf5b4bcea997607a72a6fbd1bc12bb2eee1d21b828a7717a8.nix;
        revNum = 0;
        sha256 = "f3ec98887aa9ddecf5b4bcea997607a72a6fbd1bc12bb2eee1d21b828a7717a8";
      };
      r1 = {
        nix = import ../hackage/amazonka-memorydb-2.0-r1-68f66ff33ff8ed80e4ecf2c45e9f2d28ffdb7607c9eb73b3290bd0edbb58d460.nix;
        revNum = 1;
        sha256 = "68f66ff33ff8ed80e4ecf2c45e9f2d28ffdb7607c9eb73b3290bd0edbb58d460";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "4aee2bf17579290e3ddaf981079acb1df45c165714622cdcca3cfe1a73e7ada6";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-memorydb-2.1-r0-ed3ad53d0a16b4a6bfaeb238690cd345e10a37f222683d2f255ff751744843a9.nix;
        revNum = 0;
        sha256 = "ed3ad53d0a16b4a6bfaeb238690cd345e10a37f222683d2f255ff751744843a9";
      };
      default = "r0";
    };
  };
}