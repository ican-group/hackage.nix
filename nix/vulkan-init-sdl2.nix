{
  "0.1.0.0" = {
    sha256 = "26895e433d0bfc9a92616ee37fc408b43607145b3beb03fdbef65caa2567d8ac";
    revisions = {
      r0 = {
        nix = import ../hackage/vulkan-init-sdl2-0.1.0.0-r0-8baec71551f14ddcbc4d3395fd3611fc69b7f77638287429725fe4abf8f37a2c.nix;
        revNum = 0;
        sha256 = "8baec71551f14ddcbc4d3395fd3611fc69b7f77638287429725fe4abf8f37a2c";
      };
      r1 = {
        nix = import ../hackage/vulkan-init-sdl2-0.1.0.0-r1-f7aa6e65664507e4cdd5f5b52f1503d8b2d651a4263db89c2fd4636bdd1b91eb.nix;
        revNum = 1;
        sha256 = "f7aa6e65664507e4cdd5f5b52f1503d8b2d651a4263db89c2fd4636bdd1b91eb";
      };
      default = "r1";
    };
  };
}