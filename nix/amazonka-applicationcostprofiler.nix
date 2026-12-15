{
  "2.0" = {
    sha256 = "9d366848eae10f9ddcb86a54a98d05b990580cfd936d7d02f494ea518ae01fcf";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-applicationcostprofiler-2.0-r0-148f03e833ec624faf151db77beecdf9f88f40ac50408090a0265cde4aada7ba.nix;
        revNum = 0;
        sha256 = "148f03e833ec624faf151db77beecdf9f88f40ac50408090a0265cde4aada7ba";
      };
      r1 = {
        nix = import ../hackage/amazonka-applicationcostprofiler-2.0-r1-c29f37a15b39abbe8a03c16f1fd79478e1dfd532e3298b7e48fda359d1cc09f2.nix;
        revNum = 1;
        sha256 = "c29f37a15b39abbe8a03c16f1fd79478e1dfd532e3298b7e48fda359d1cc09f2";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "6f8681c01dbbe2ec19d5159847b48bf70567f523571681b42eae9c2577fcab25";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-applicationcostprofiler-2.1-r0-d53778767e829315bce79c03e7ea1bc65a76ff06f910a995e937dea212be0faf.nix;
        revNum = 0;
        sha256 = "d53778767e829315bce79c03e7ea1bc65a76ff06f910a995e937dea212be0faf";
      };
      default = "r0";
    };
  };
}