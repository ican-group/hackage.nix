{
  "0.1.0.0" = {
    sha256 = "96b05323a2908b8cbc7ac9e7297e2b65169991d9acaea46c6cfbb9b6f3071083";
    revisions = {
      r0 = {
        nix = import ../hackage/wayland-client-0.1.0.0-r0-b3094d145b61ebb289f32e94bab8a7095120ff8d6023759d99becf78a1db9499.nix;
        revNum = 0;
        sha256 = "b3094d145b61ebb289f32e94bab8a7095120ff8d6023759d99becf78a1db9499";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "6f6dfa94c985b0dfb3a4460516516bacbca17bc82c63f63de4d97a09cf563b8b";
    revisions = {
      r0 = {
        nix = import ../hackage/wayland-client-0.2.0.0-r0-89af41203a3a7177d85b3262b0164bb5771bef3404c6b41a16aa58e55e402ced.nix;
        revNum = 0;
        sha256 = "89af41203a3a7177d85b3262b0164bb5771bef3404c6b41a16aa58e55e402ced";
      };
      default = "r0";
    };
  };
}