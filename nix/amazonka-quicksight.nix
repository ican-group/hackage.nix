{
  "2.0" = {
    sha256 = "f6781174326675d5aee5c9ef14380a0a7449fa7603c8a29ead3e53234e1500c7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-quicksight-2.0-r0-9870d9d324f736cbb621c69e51016a266ae14f745ad3cfb9379d6a171c9c599c.nix;
        revNum = 0;
        sha256 = "9870d9d324f736cbb621c69e51016a266ae14f745ad3cfb9379d6a171c9c599c";
      };
      r1 = {
        nix = import ../hackage/amazonka-quicksight-2.0-r1-0c2bef520f26269b88d9d4fb9f7f4679aab6cba8c7f76d766a0307e08e5ce380.nix;
        revNum = 1;
        sha256 = "0c2bef520f26269b88d9d4fb9f7f4679aab6cba8c7f76d766a0307e08e5ce380";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "f44e97215a58ebec85c3d8990b006d69cfa203978ed16b6b62f8507c93d758b1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-quicksight-2.1-r0-8b079a6b363678c7b0a65f68564cfaf0858dbd5c9dd3b45b1259a8204cd73b8f.nix;
        revNum = 0;
        sha256 = "8b079a6b363678c7b0a65f68564cfaf0858dbd5c9dd3b45b1259a8204cd73b8f";
      };
      default = "r0";
    };
  };
}