{
  "2.0" = {
    sha256 = "e534a95dbb10f86afd2c638b587352361dfa877b5035f3a393061e39e86faafb";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-fsx-2.0-r0-29eca91582273adc25911c7f682c51a9c624182550bbe67a617aa9ecf8ccfdbd.nix;
        revNum = 0;
        sha256 = "29eca91582273adc25911c7f682c51a9c624182550bbe67a617aa9ecf8ccfdbd";
      };
      r1 = {
        nix = import ../hackage/amazonka-fsx-2.0-r1-b4c4d8432800fc4a1f5e95bdf1afd24a2f110689cec945d774e568ed3c2e4377.nix;
        revNum = 1;
        sha256 = "b4c4d8432800fc4a1f5e95bdf1afd24a2f110689cec945d774e568ed3c2e4377";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "11648d2e749e329be5b8efb13b5c8bbe1d605270d741b92f8c6ea9081de1695c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-fsx-2.1-r0-95fb133be0d8db7fa869e309b303fd6f1339bc4d7de53931bc964950e0aae29f.nix;
        revNum = 0;
        sha256 = "95fb133be0d8db7fa869e309b303fd6f1339bc4d7de53931bc964950e0aae29f";
      };
      default = "r0";
    };
  };
}