{
  "0.1.0.0" = {
    sha256 = "6f4f3aa8f09c6803e6ae5693b92cb0f9a464bcdb194b15e3f6b1fb4c4cad7265";
    revisions = {
      r0 = {
        nix = import ../hackage/nix-lang-0.1.0.0-r0-3bd1adf07b9ddf72e1a1028756a78c7267bf698699f84ef00c6a6a58f90405b6.nix;
        revNum = 0;
        sha256 = "3bd1adf07b9ddf72e1a1028756a78c7267bf698699f84ef00c6a6a58f90405b6";
      };
      r1 = {
        nix = import ../hackage/nix-lang-0.1.0.0-r1-252bb04fabb154778a8be02583b8fd8f7e909ca1eb2fe36519691059a32a42a2.nix;
        revNum = 1;
        sha256 = "252bb04fabb154778a8be02583b8fd8f7e909ca1eb2fe36519691059a32a42a2";
      };
      default = "r1";
    };
  };
  "0.2.0.0" = {
    sha256 = "44e7bef9cb0abc82e4d1419ee5a1b369a1f2a362e2c9340b045b232e0e88255e";
    revisions = {
      r0 = {
        nix = import ../hackage/nix-lang-0.2.0.0-r0-115a90bbcd68dbb2b0b0c61421aaa28bb20ac27eead41f5b23cde97da4f3864d.nix;
        revNum = 0;
        sha256 = "115a90bbcd68dbb2b0b0c61421aaa28bb20ac27eead41f5b23cde97da4f3864d";
      };
      default = "r0";
    };
  };
}