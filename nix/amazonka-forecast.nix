{
  "2.0" = {
    sha256 = "accf2370c9e2ce7464c49835f8836a032b81ac46dafc0532aed9f38cbb82a90a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-forecast-2.0-r0-c7fc113d4439b5447ca7ad329c7cfb46598bbf00504d1b35bc3f6d03d582d067.nix;
        revNum = 0;
        sha256 = "c7fc113d4439b5447ca7ad329c7cfb46598bbf00504d1b35bc3f6d03d582d067";
      };
      r1 = {
        nix = import ../hackage/amazonka-forecast-2.0-r1-923ad74fcd1857cef091f09b705f692ac005ae9d10a61f3ba722850eec2497bb.nix;
        revNum = 1;
        sha256 = "923ad74fcd1857cef091f09b705f692ac005ae9d10a61f3ba722850eec2497bb";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "99160d4f05b1c16c772867fda9319ab8d00c83bde312d726ded87b6eee660c17";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-forecast-2.1-r0-b02a92f811a55caa5aa6226f560133f48f45e5bb99e3403c798922f6a128ccdc.nix;
        revNum = 0;
        sha256 = "b02a92f811a55caa5aa6226f560133f48f45e5bb99e3403c798922f6a128ccdc";
      };
      default = "r0";
    };
  };
}