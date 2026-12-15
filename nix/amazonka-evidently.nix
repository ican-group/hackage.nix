{
  "2.0" = {
    sha256 = "dcb44f9fb122758dc9a03ab5f26ae46e181e7c018bedb7b5cdd001e04c684317";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-evidently-2.0-r0-b84cbf1772045f163313b2917bc54ec401ffafea3d2edd72457a697f851bb702.nix;
        revNum = 0;
        sha256 = "b84cbf1772045f163313b2917bc54ec401ffafea3d2edd72457a697f851bb702";
      };
      r1 = {
        nix = import ../hackage/amazonka-evidently-2.0-r1-2b9d32d1bea53da044624b98cc407b4fa5db8f6fa57c059b66bc94a269a88c9c.nix;
        revNum = 1;
        sha256 = "2b9d32d1bea53da044624b98cc407b4fa5db8f6fa57c059b66bc94a269a88c9c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "e41919cc85370b8ccba61ea1ec1b44a028088df3f080317e44e0cd6e73de3ee8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-evidently-2.1-r0-6a392c69f85e4ce6877519c9d94d130278886cf1982710d3c949b670369b59cd.nix;
        revNum = 0;
        sha256 = "6a392c69f85e4ce6877519c9d94d130278886cf1982710d3c949b670369b59cd";
      };
      default = "r0";
    };
  };
}