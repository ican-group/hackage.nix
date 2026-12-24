{
  "0.0.1.0" = {
    sha256 = "bd1dceebecd3467e72935996a38308bd2cb8de1ec24a7f3d97edd831ea892cdb";
    revisions = {
      r0 = {
        nix = import ../hackage/ternary-0.0.1.0-r0-83591f2497ca4161c1480b5e673ed3df8ea4eac3c41fab440d1360fbd4f037bc.nix;
        revNum = 0;
        sha256 = "83591f2497ca4161c1480b5e673ed3df8ea4eac3c41fab440d1360fbd4f037bc";
      };
      r1 = {
        nix = import ../hackage/ternary-0.0.1.0-r1-3f2deee30364b95f0f9f0cc0b7595e5c60acc825072a47a23f80ba7ba1cdcc88.nix;
        revNum = 1;
        sha256 = "3f2deee30364b95f0f9f0cc0b7595e5c60acc825072a47a23f80ba7ba1cdcc88";
      };
      default = "r1";
    };
  };
  "0.0.2.1" = {
    sha256 = "5548980a95a2c55a6c014f0b5a1fa8b37cb5ae41e40a6a8feecf4c5413d07cc7";
    revisions = {
      r0 = {
        nix = import ../hackage/ternary-0.0.2.1-r0-05f9b4a818964cdc2d30ff79b5970a83f7da90dc3b05708b93b98b6447217646.nix;
        revNum = 0;
        sha256 = "05f9b4a818964cdc2d30ff79b5970a83f7da90dc3b05708b93b98b6447217646";
      };
      default = "r0";
    };
  };
}