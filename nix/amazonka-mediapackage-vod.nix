{
  "2.0" = {
    sha256 = "037340b14b08bad1a4ad1e0574e9d1af5a63afbf492259aa1666b54b4a7a1c34";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-mediapackage-vod-2.0-r0-7c9d4af920f14d219b60e07f42b70d33f29f901c84759f41f990e02bcae8b64c.nix;
        revNum = 0;
        sha256 = "7c9d4af920f14d219b60e07f42b70d33f29f901c84759f41f990e02bcae8b64c";
      };
      r1 = {
        nix = import ../hackage/amazonka-mediapackage-vod-2.0-r1-b8972c42279014151c538461312fbb70ac2124bd7e54f51a64e1ff9871931a37.nix;
        revNum = 1;
        sha256 = "b8972c42279014151c538461312fbb70ac2124bd7e54f51a64e1ff9871931a37";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "e9c7f05b78f1f46422950f81a0d52400beb1b2c4df506f1bfee5be7f15fa530b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-mediapackage-vod-2.1-r0-8203ea046fad623f56501ad5edd1db45d81a40d827344ffaca62eceb11ee7204.nix;
        revNum = 0;
        sha256 = "8203ea046fad623f56501ad5edd1db45d81a40d827344ffaca62eceb11ee7204";
      };
      default = "r0";
    };
  };
}