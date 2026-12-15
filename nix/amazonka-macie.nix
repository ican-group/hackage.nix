{
  "2.0" = {
    sha256 = "b4ebba605f9e6e0ba6d5c5f85195abab8efb8e82902361c31c60ae5092f5d4ef";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-macie-2.0-r0-2aa67bb69a6827c69a88b3543a1e7db2cd5cb2a5fed16bf44b6946333e36103a.nix;
        revNum = 0;
        sha256 = "2aa67bb69a6827c69a88b3543a1e7db2cd5cb2a5fed16bf44b6946333e36103a";
      };
      r1 = {
        nix = import ../hackage/amazonka-macie-2.0-r1-53f40a3212abbe4b8affc4587df04b5a5ecc0bc4433b3fc015e89f1583a34cc7.nix;
        revNum = 1;
        sha256 = "53f40a3212abbe4b8affc4587df04b5a5ecc0bc4433b3fc015e89f1583a34cc7";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "029812fb98192884f4e3c2d5f879f50a27d8f848b1eb9b70d61974e396875626";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-macie-2.1-r0-77a74aa3395e69d95cecc482ae4e41363978129bedb27b54e1a13fa8da8848d6.nix;
        revNum = 0;
        sha256 = "77a74aa3395e69d95cecc482ae4e41363978129bedb27b54e1a13fa8da8848d6";
      };
      default = "r0";
    };
  };
}