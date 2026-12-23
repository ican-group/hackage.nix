{
  "2.0.0.0" = {
    sha256 = "d92ea550cf8d9819d79506cc2350d901d982d11cabee449fa0f8a8fafca58d45";
    revisions = {
      r0 = {
        nix = import ../hackage/tadka-2.0.0.0-r0-ef6feeeac9f36a4fa78d9b2c31b9c75a25dc551d6085a2a1f687137483beefad.nix;
        revNum = 0;
        sha256 = "ef6feeeac9f36a4fa78d9b2c31b9c75a25dc551d6085a2a1f687137483beefad";
      };
      default = "r0";
    };
  };
  "3.0.0.0" = {
    sha256 = "fd36bcb568b63ff2924e5ba9a0cca1b41a0b36f884f407313c1321b11c8f1788";
    revisions = {
      r0 = {
        nix = import ../hackage/tadka-3.0.0.0-r0-56439cbd5e9c32fbc1aeb1d290c4515048ab8b461de9f4ee6e1506bd2f0536df.nix;
        revNum = 0;
        sha256 = "56439cbd5e9c32fbc1aeb1d290c4515048ab8b461de9f4ee6e1506bd2f0536df";
      };
      default = "r0";
    };
  };
  "3.0.0.2" = {
    sha256 = "e152aa22f1ac884eeb38b27d28a1e0b3bf02ba807f0b26d04b9e9e33bd245fb9";
    revisions = {
      r0 = {
        nix = import ../hackage/tadka-3.0.0.2-r0-ff3fa474ac2926cde9fda806724cb0959d9378304c900b8d2e8dcc444f975dc1.nix;
        revNum = 0;
        sha256 = "ff3fa474ac2926cde9fda806724cb0959d9378304c900b8d2e8dcc444f975dc1";
      };
      default = "r0";
    };
  };
}