{
  "0.1.0.0" = {
    sha256 = "3def447ff4faa52c0822231d80b5e699b71fe5dafcca8f9c829b763ecc963a6a";
    revisions = {
      r0 = {
        nix = import ../hackage/rozbir-0.1.0.0-r0-9c76e362bc214950e6aa17a7d73f10a64c394ff7a16c9745155bbe2af1577d60.nix;
        revNum = 0;
        sha256 = "9c76e362bc214950e6aa17a7d73f10a64c394ff7a16c9745155bbe2af1577d60";
      };
      default = "r0";
    };
  };
  "0.1.0.1" = {
    sha256 = "7425ea74826ace5078780097a8a3e44faa27f4f798f52c17c2a7eb8264a0e622";
    revisions = {
      r0 = {
        nix = import ../hackage/rozbir-0.1.0.1-r0-b725d4479a6139a03530922869ebcc9c5428359c2a40d41d6c3b18186b987c96.nix;
        revNum = 0;
        sha256 = "b725d4479a6139a03530922869ebcc9c5428359c2a40d41d6c3b18186b987c96";
      };
      r1 = {
        nix = import ../hackage/rozbir-0.1.0.1-r1-771525d9b5b4d2795a33a2e05ca1c2b542cc20642f099fb84c260876c8bf227e.nix;
        revNum = 1;
        sha256 = "771525d9b5b4d2795a33a2e05ca1c2b542cc20642f099fb84c260876c8bf227e";
      };
      default = "r1";
    };
  };
}