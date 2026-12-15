{
  "2.0" = {
    sha256 = "8b8c4e657511a63c911c2e19968bc0d3796c82d1fe00b1d5ea270699f8d219d1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-rbin-2.0-r0-c3729098ffc800fead30970f2c58e6530c80aa6a17d2c71eda7a24d613114669.nix;
        revNum = 0;
        sha256 = "c3729098ffc800fead30970f2c58e6530c80aa6a17d2c71eda7a24d613114669";
      };
      r1 = {
        nix = import ../hackage/amazonka-rbin-2.0-r1-539d26b82093be45b20b5759e6706b75a24405ff5d81590c14802b2499298a6d.nix;
        revNum = 1;
        sha256 = "539d26b82093be45b20b5759e6706b75a24405ff5d81590c14802b2499298a6d";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "944e9c838a20ff7666baa40b706c46cbeafe837d41897bc96abaf57dc15a9837";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-rbin-2.1-r0-b0359ff414c1a172721fa6307147743a44b32519ae84e644e997d33b66172e27.nix;
        revNum = 0;
        sha256 = "b0359ff414c1a172721fa6307147743a44b32519ae84e644e997d33b66172e27";
      };
      default = "r0";
    };
  };
}