{
  "2.0" = {
    sha256 = "817af36f66f295b8fd8d6638792a4fc8d14f85ff56bb4d4d78bebe8c344b1e09";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-privatenetworks-2.0-r0-e99747d642326ee3cc0790ac1e674cf65442e9dccf52f0ac9b7ffa8569fafbd2.nix;
        revNum = 0;
        sha256 = "e99747d642326ee3cc0790ac1e674cf65442e9dccf52f0ac9b7ffa8569fafbd2";
      };
      r1 = {
        nix = import ../hackage/amazonka-privatenetworks-2.0-r1-403b7d82cfd6f6bb384ad6d8c850830365ec1995846b992bddc056a89e967a4b.nix;
        revNum = 1;
        sha256 = "403b7d82cfd6f6bb384ad6d8c850830365ec1995846b992bddc056a89e967a4b";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "553e6b239ebdca7f556e45cc766522d18a252b7b5c1026c9b2cfa2dca7c0d0b6";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-privatenetworks-2.1-r0-d6784508af7c6a1e6f4e6e1ec4e30ad5cafb2840e5ae6ebec0fc153f974ffaa6.nix;
        revNum = 0;
        sha256 = "d6784508af7c6a1e6f4e6e1ec4e30ad5cafb2840e5ae6ebec0fc153f974ffaa6";
      };
      default = "r0";
    };
  };
}