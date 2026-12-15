{
  "0.1.0.0" = {
    sha256 = "5f9a5fa48b9865f9b5153e07e2adff1ec78ca8cf7febc879e60258f830602e16";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-warp-0.1.0.0-r0-d6927ab67fc67973bea1b50579f6336d5ef342461d5f5a39fe15e882147887ee.nix;
        revNum = 0;
        sha256 = "d6927ab67fc67973bea1b50579f6336d5ef342461d5f5a39fe15e882147887ee";
      };
      r1 = {
        nix = import ../hackage/acme-not-a-joke-warp-0.1.0.0-r1-b11160c8ff70164596824a704668a20d2cbc94a0a786ed4f9b92c97d2834ee4d.nix;
        revNum = 1;
        sha256 = "b11160c8ff70164596824a704668a20d2cbc94a0a786ed4f9b92c97d2834ee4d";
      };
      r2 = {
        nix = import ../hackage/acme-not-a-joke-warp-0.1.0.0-r2-b427da8c97393406317eb09ac21202578d7c9b50f332381efa323e98e33e3bcd.nix;
        revNum = 2;
        sha256 = "b427da8c97393406317eb09ac21202578d7c9b50f332381efa323e98e33e3bcd";
      };
      default = "r2";
    };
  };
}