{
  "0.1.0.0" = {
    sha256 = "88d80e67b6d44df25746eb31c03aba512b83c91a81c4ad4ecdcc683a08669b94";
    revisions = {
      r0 = {
        nix = import ../hackage/raft-consensus-0.1.0.0-r0-c3fd76592764dede7de670567aa8edd763e18c65c64ab3e1310705c066c7399f.nix;
        revNum = 0;
        sha256 = "c3fd76592764dede7de670567aa8edd763e18c65c64ab3e1310705c066c7399f";
      };
      default = "r0";
    };
  };
  "0.1.1.0" = {
    sha256 = "672eff7922f0da0721d3b47867c8d19411b45edd68d2702ad88fef7870821864";
    revisions = {
      r0 = {
        nix = import ../hackage/raft-consensus-0.1.1.0-r0-bf2e9f890275fbd68ca9d8ab9d381efa471e83afb1abf81c67c628d5a24f30dd.nix;
        revNum = 0;
        sha256 = "bf2e9f890275fbd68ca9d8ab9d381efa471e83afb1abf81c67c628d5a24f30dd";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "b4685afdf1de5e84019b4fe53e47a7025a319cb2e8751c6ef4de1cb75856bd46";
    revisions = {
      r0 = {
        nix = import ../hackage/raft-consensus-0.2.0.0-r0-79ba0ed7c01bf4efc55d7e6ea866cb78c15661fa59f85868f1434b18634ccbb6.nix;
        revNum = 0;
        sha256 = "79ba0ed7c01bf4efc55d7e6ea866cb78c15661fa59f85868f1434b18634ccbb6";
      };
      default = "r0";
    };
  };
}