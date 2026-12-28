{
  "0.1.0.0" = {
    sha256 = "22340eb56be126bf2450721cf78e464b7a94401789a514f3151a3aa03e7cd88b";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-streamly-0.1.0.0-r0-8d7f69f809199eac3b3f787343441bb4d70d87e0cab83dc272ddb70c803aebd2.nix;
        revNum = 0;
        sha256 = "8d7f69f809199eac3b3f787343441bb4d70d87e0cab83dc272ddb70c803aebd2";
      };
      r1 = {
        nix = import ../hackage/fast-xml-streamly-0.1.0.0-r1-1add5712e4c4a81682ebd5be884377ec75d6de1f033b372252a5c6b64017d23c.nix;
        revNum = 1;
        sha256 = "1add5712e4c4a81682ebd5be884377ec75d6de1f033b372252a5c6b64017d23c";
      };
      default = "r1";
    };
  };
  "0.1.0.1" = {
    sha256 = "9b11a7023b9f31698841c15dbc4b97c21825f5423be10ea01cd32787f4c77724";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-streamly-0.1.0.1-r0-32ca46df287ca66b8f8a003916b7700ba5df2dea9d39496a03a3d006d6bd0214.nix;
        revNum = 0;
        sha256 = "32ca46df287ca66b8f8a003916b7700ba5df2dea9d39496a03a3d006d6bd0214";
      };
      default = "r0";
    };
  };
  "0.1.0.2" = {
    sha256 = "c749fefb2f32e6b20e64ac19d0ff1e2d64920903ed16f8d4693aaf4c0269cd47";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-streamly-0.1.0.2-r0-bb614d9229dba4fb2d762316c54688120d1b376501faff1cf3383915634020cf.nix;
        revNum = 0;
        sha256 = "bb614d9229dba4fb2d762316c54688120d1b376501faff1cf3383915634020cf";
      };
      default = "r0";
    };
  };
}