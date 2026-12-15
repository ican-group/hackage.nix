{
  "2.0" = {
    sha256 = "ed7c3d5c0954bfe2f17e800b02575daa7ee99574dd7cca10572e37fcaf3113f2";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-customer-profiles-2.0-r0-45379a5d7bfb59af91ac3056fdddc51a68f663fd0b189fab2de250cd166cfaa9.nix;
        revNum = 0;
        sha256 = "45379a5d7bfb59af91ac3056fdddc51a68f663fd0b189fab2de250cd166cfaa9";
      };
      r1 = {
        nix = import ../hackage/amazonka-customer-profiles-2.0-r1-ea7d2627d7ccf2df2d9e28a2f74e0b02670a72cc8ae735649f6982d264b4f79a.nix;
        revNum = 1;
        sha256 = "ea7d2627d7ccf2df2d9e28a2f74e0b02670a72cc8ae735649f6982d264b4f79a";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "a933f1b27c88c9e22357d9c2a9da74d96761dc7c9ee9cb2ba0a9672b287e59bb";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-customer-profiles-2.1-r0-ab3943b10ef6d39a3aa57f7a5d4b1d819ae5db7307e5263d7b7197dc736a9796.nix;
        revNum = 0;
        sha256 = "ab3943b10ef6d39a3aa57f7a5d4b1d819ae5db7307e5263d7b7197dc736a9796";
      };
      default = "r0";
    };
  };
}