{
  "0.1.0.0" = {
    sha256 = "4a922125fcbedfb681476361ff1c4fe52cce8ce085496b1269d8090dd12e54f7";
    revisions = {
      r0 = {
        nix = import ../hackage/prodapi-core-0.1.0.0-r0-4666f3fbdd4cb23368eaa552f127ef61b63ead6d8fa7fb3c0eafa460c51ad40c.nix;
        revNum = 0;
        sha256 = "4666f3fbdd4cb23368eaa552f127ef61b63ead6d8fa7fb3c0eafa460c51ad40c";
      };
      r1 = {
        nix = import ../hackage/prodapi-core-0.1.0.0-r1-06f549fe9fb31289fb58ccfa0ab19fbb867d8543f821892aa4eff814c80305ce.nix;
        revNum = 1;
        sha256 = "06f549fe9fb31289fb58ccfa0ab19fbb867d8543f821892aa4eff814c80305ce";
      };
      default = "r1";
    };
  };
}