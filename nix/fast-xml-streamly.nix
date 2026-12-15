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
}