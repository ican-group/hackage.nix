{
  "0.1.0" = {
    sha256 = "e4d725eee993cbb8d89e4fc416558adc1d419694bcceeadbcbfa85482b4fbad9";
    revisions = {
      r0 = {
        nix = import ../hackage/podman-test-0.1.0-r0-7924870e8ee773a6546f11abaca9c36c59a44e02164385548fa4c48e7df170b6.nix;
        revNum = 0;
        sha256 = "7924870e8ee773a6546f11abaca9c36c59a44e02164385548fa4c48e7df170b6";
      };
      r1 = {
        nix = import ../hackage/podman-test-0.1.0-r1-0075c74eb912f2a2b93a8bd7271f0cab39d2381108f1b8582e20acc7e9f343b0.nix;
        revNum = 1;
        sha256 = "0075c74eb912f2a2b93a8bd7271f0cab39d2381108f1b8582e20acc7e9f343b0";
      };
      default = "r1";
    };
  };
}