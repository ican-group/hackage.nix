{
  "2.0" = {
    sha256 = "54bba85d6e283a683b101ad8bd4ef27716a0be0c19c9c96f43a6960cce7284e0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sso-oidc-2.0-r0-cd74ffd667751bde082434adcec0213e5bea8312d88b725c97bbff8846800cd2.nix;
        revNum = 0;
        sha256 = "cd74ffd667751bde082434adcec0213e5bea8312d88b725c97bbff8846800cd2";
      };
      r1 = {
        nix = import ../hackage/amazonka-sso-oidc-2.0-r1-c4424093aa0ffc5e5f20cdcfc18dedf5804487a59eed0e3990c1c97ccaf351ac.nix;
        revNum = 1;
        sha256 = "c4424093aa0ffc5e5f20cdcfc18dedf5804487a59eed0e3990c1c97ccaf351ac";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "ae4f59e0ef1f7d9d06bc600d7dff3b6bdfb0975515c2aaf18cd859037d0ddd30";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sso-oidc-2.1-r0-86591926a60477e612db7002386edeac18a175eaab713ec0060fb7758388c166.nix;
        revNum = 0;
        sha256 = "86591926a60477e612db7002386edeac18a175eaab713ec0060fb7758388c166";
      };
      default = "r0";
    };
  };
}