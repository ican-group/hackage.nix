{
  "0.2.0.0" = {
    sha256 = "0e70abf980134bae5f3a9f8a26834b35d8b9882682f3e06840631a9853e2269c";
    revisions = {
      r0 = {
        nix = import ../hackage/mitchell-gravity-set-0.2.0.0-r0-0589202a39d17df41eca5ff9668f09eb342eee9eb34d400081f3ce26c2b1ba46.nix;
        revNum = 0;
        sha256 = "0589202a39d17df41eca5ff9668f09eb342eee9eb34d400081f3ce26c2b1ba46";
      };
      r1 = {
        nix = import ../hackage/mitchell-gravity-set-0.2.0.0-r1-198e9d6bb9fce56e1350f0791b33da43842839cd00596f71deca85511951ad07.nix;
        revNum = 1;
        sha256 = "198e9d6bb9fce56e1350f0791b33da43842839cd00596f71deca85511951ad07";
      };
      default = "r1";
    };
  };
  "0.2.1.0" = {
    sha256 = "6f93ee182def3c892e7d5c00f365a485a0a82c28fef640f772a21e48d063345d";
    revisions = {
      r0 = {
        nix = import ../hackage/mitchell-gravity-set-0.2.1.0-r0-396993a7c94b112ebe6ee9731d5da4ca15ef0a72cdfec549768f24bbaedd3c9f.nix;
        revNum = 0;
        sha256 = "396993a7c94b112ebe6ee9731d5da4ca15ef0a72cdfec549768f24bbaedd3c9f";
      };
      default = "r0";
    };
  };
}