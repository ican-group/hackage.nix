{
  "2.0" = {
    sha256 = "d63f569e54c836edc891961a963e8e74bbfdc43bb3c8cae9865aa66547e9b0d9";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migrationhuborchestrator-2.0-r0-c7ad449a8d9c5a80374932134105b65ccf81c631276b92c9b1531b670e06682c.nix;
        revNum = 0;
        sha256 = "c7ad449a8d9c5a80374932134105b65ccf81c631276b92c9b1531b670e06682c";
      };
      r1 = {
        nix = import ../hackage/amazonka-migrationhuborchestrator-2.0-r1-4949b0e1391126e72f8e4c842f54190f0a9aa4b83c2e7636e647baef5e967fb1.nix;
        revNum = 1;
        sha256 = "4949b0e1391126e72f8e4c842f54190f0a9aa4b83c2e7636e647baef5e967fb1";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "1dc4cb0ff9e8ae9d54ebb7331516b85ab17a2cd878cf0482448f3ac9c4fa5da5";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migrationhuborchestrator-2.1-r0-6fd7671c8488e9cc50acf168223c9342d70d83e979ea39009916ab8ff2fbe821.nix;
        revNum = 0;
        sha256 = "6fd7671c8488e9cc50acf168223c9342d70d83e979ea39009916ab8ff2fbe821";
      };
      default = "r0";
    };
  };
}