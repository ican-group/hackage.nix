{
  "2.0" = {
    sha256 = "7ffd61ac342eaeaa5b4945718d0e5534305724f11aa748a75b5674f971819e7e";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ram-2.0-r0-e51e9fdfd45b42bd1ef382b6fd3a895a53d8ff01d3f857f78dcbe45585eba8c6.nix;
        revNum = 0;
        sha256 = "e51e9fdfd45b42bd1ef382b6fd3a895a53d8ff01d3f857f78dcbe45585eba8c6";
      };
      r1 = {
        nix = import ../hackage/amazonka-ram-2.0-r1-7130b80a388ec71f9212947f60f33531a733b61f2502b4401defab00322b3148.nix;
        revNum = 1;
        sha256 = "7130b80a388ec71f9212947f60f33531a733b61f2502b4401defab00322b3148";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "1fdf7e3989b68d458d160eeb137165d4311d2a18305c4434d46b90f44e160ccc";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ram-2.1-r0-2ded3b94afe0136d2fdacd4c4d8582afffadcb0a2988bd1b1b27be262ae87e1d.nix;
        revNum = 0;
        sha256 = "2ded3b94afe0136d2fdacd4c4d8582afffadcb0a2988bd1b1b27be262ae87e1d";
      };
      default = "r0";
    };
  };
}