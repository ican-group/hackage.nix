{
  "2.0" = {
    sha256 = "b22278ce0feec6b422b6570c4d2152b508c68caff873352737d999bdb3a396e8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-dataexchange-2.0-r0-969a3fd2b0ba55fdd873f092db69f340f83d178937d6c3d92ca365eed390206a.nix;
        revNum = 0;
        sha256 = "969a3fd2b0ba55fdd873f092db69f340f83d178937d6c3d92ca365eed390206a";
      };
      r1 = {
        nix = import ../hackage/amazonka-dataexchange-2.0-r1-eda06c4728ed4ad7f6ee7676fd29ded1a678688660fb049b49c8ce1bb318584d.nix;
        revNum = 1;
        sha256 = "eda06c4728ed4ad7f6ee7676fd29ded1a678688660fb049b49c8ce1bb318584d";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "13afac810e9a35899553c6d2f28a7dc49277f5297f7df7a8b00accae847bb43f";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-dataexchange-2.1-r0-7f1b3c3c698822d790ae674bdece473f761f3181f31e73e67b4265d0d3f8a730.nix;
        revNum = 0;
        sha256 = "7f1b3c3c698822d790ae674bdece473f761f3181f31e73e67b4265d0d3f8a730";
      };
      default = "r0";
    };
  };
}