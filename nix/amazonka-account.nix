{
  "2.0" = {
    sha256 = "4fd82dbbe4b9afcd8d1519d707225fe1361e46b3bea274b4e1a7282f9120a515";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-account-2.0-r0-15100e6630c617904d6b46e1c924ac827cc856f7a1f41722c3c157b9dd036770.nix;
        revNum = 0;
        sha256 = "15100e6630c617904d6b46e1c924ac827cc856f7a1f41722c3c157b9dd036770";
      };
      r1 = {
        nix = import ../hackage/amazonka-account-2.0-r1-ab2abec282d68cfef850fcd6837a479404c02207220959fc863f41fb0fd9eea3.nix;
        revNum = 1;
        sha256 = "ab2abec282d68cfef850fcd6837a479404c02207220959fc863f41fb0fd9eea3";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "1b70b48e8de574fef5a17c2098cf57040e5332c1c6a5b4e458c5b174bb6d3899";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-account-2.1-r0-29f028b54a9a0717ce9158ab13f95dd68f3a9b3dc25256f5fdbf223a2c21cfad.nix;
        revNum = 0;
        sha256 = "29f028b54a9a0717ce9158ab13f95dd68f3a9b3dc25256f5fdbf223a2c21cfad";
      };
      default = "r0";
    };
  };
}