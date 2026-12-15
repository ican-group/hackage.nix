{
  "2.0" = {
    sha256 = "bfb856c5b7b01352eead289a91238bae5f4573ff600a455c4eebb278a7240b9b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-pinpoint-sms-voice-2.0-r0-1c461808024d50129e5347c97e166c01526254baaaa8611b9426700ceacfa07a.nix;
        revNum = 0;
        sha256 = "1c461808024d50129e5347c97e166c01526254baaaa8611b9426700ceacfa07a";
      };
      r1 = {
        nix = import ../hackage/amazonka-pinpoint-sms-voice-2.0-r1-74f3996acc128e69a94ef489a350961b24d631257a5f7cdd1214c51329571a89.nix;
        revNum = 1;
        sha256 = "74f3996acc128e69a94ef489a350961b24d631257a5f7cdd1214c51329571a89";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "cfe3770b45091e32ae523bdf5c81ed1bbee2495f2ce921eb2cf1a2775900524a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-pinpoint-sms-voice-2.1-r0-c91b48d8676eb61ccf83f3321db45c82b891a4edf24a0e1172bcde72fb2bce8e.nix;
        revNum = 0;
        sha256 = "c91b48d8676eb61ccf83f3321db45c82b891a4edf24a0e1172bcde72fb2bce8e";
      };
      default = "r0";
    };
  };
}