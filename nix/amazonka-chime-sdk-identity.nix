{
  "2.0" = {
    sha256 = "24ab443fd1c5a2454bd9b8663dd3f197ca541a4e3f4b1f083db2ba7cf3e8de48";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-sdk-identity-2.0-r0-6225dfe73442ca0591a33dff9ea44328b98aa61ede8ff7316684d627cf970d82.nix;
        revNum = 0;
        sha256 = "6225dfe73442ca0591a33dff9ea44328b98aa61ede8ff7316684d627cf970d82";
      };
      r1 = {
        nix = import ../hackage/amazonka-chime-sdk-identity-2.0-r1-1d263dff09bdf103a30191f9845e36410eb66758ade473b12805dc8d1a1fcd7a.nix;
        revNum = 1;
        sha256 = "1d263dff09bdf103a30191f9845e36410eb66758ade473b12805dc8d1a1fcd7a";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "4f4883f880357842f1ef56cd65d0666d469ab5be462a93702b51c737ea6911e6";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-sdk-identity-2.1-r0-b873c2e161526f02cc403944abbc4cc1cc4cfd5fa58bc8fa759b27095c88ad3c.nix;
        revNum = 0;
        sha256 = "b873c2e161526f02cc403944abbc4cc1cc4cfd5fa58bc8fa759b27095c88ad3c";
      };
      default = "r0";
    };
  };
}