{
  "2.0" = {
    sha256 = "3808826f1a6e0dc590b659b42c8528a46fd1104d623546e181bc5f71b34b9186";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sesv2-2.0-r0-0b329f0d9a384bd8a708d946701869bf8accc5808d3a83f0132797ab316663b2.nix;
        revNum = 0;
        sha256 = "0b329f0d9a384bd8a708d946701869bf8accc5808d3a83f0132797ab316663b2";
      };
      r1 = {
        nix = import ../hackage/amazonka-sesv2-2.0-r1-c447952387732f1e43f3af93e33f513e73cd8a68208b68a1bb5405dcaa9da713.nix;
        revNum = 1;
        sha256 = "c447952387732f1e43f3af93e33f513e73cd8a68208b68a1bb5405dcaa9da713";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "dd8768cea2e3ec9ab5d8523e4f8bb066cfaf08879a5a3f38387dbff4a414b3c0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sesv2-2.1-r0-ea293a268c68c7655435a614f161a286e41c31ac485b26adf7bb8533559bcc21.nix;
        revNum = 0;
        sha256 = "ea293a268c68c7655435a614f161a286e41c31ac485b26adf7bb8533559bcc21";
      };
      default = "r0";
    };
  };
}