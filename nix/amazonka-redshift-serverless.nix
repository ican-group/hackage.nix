{
  "2.0" = {
    sha256 = "598f772ae54c3e802e0cb47f7b34e39b27cb683acf9ca39faaf8df15a5179b3e";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-redshift-serverless-2.0-r0-e5fc8a65917571071d7cc1c48f48be9e1c332c8afd7f8d85e45d0be19cf5335e.nix;
        revNum = 0;
        sha256 = "e5fc8a65917571071d7cc1c48f48be9e1c332c8afd7f8d85e45d0be19cf5335e";
      };
      r1 = {
        nix = import ../hackage/amazonka-redshift-serverless-2.0-r1-cfa74240e81c929f28cb362164108fe14588fca5977df7357c1b6989a9cdd63f.nix;
        revNum = 1;
        sha256 = "cfa74240e81c929f28cb362164108fe14588fca5977df7357c1b6989a9cdd63f";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "cdb07d0d5ffff89471153f295f060bd3c5a8a2ea932f14ccb0fc10e6868b3863";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-redshift-serverless-2.1-r0-e88ae5fa5e44318bed04fea28da056435e1d9bc6b52324c38e0f39e5cd648851.nix;
        revNum = 0;
        sha256 = "e88ae5fa5e44318bed04fea28da056435e1d9bc6b52324c38e0f39e5cd648851";
      };
      default = "r0";
    };
  };
}