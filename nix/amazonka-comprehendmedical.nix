{
  "2.0" = {
    sha256 = "c5e17d0429937fe82a876a31963cdf11815a4f073366f13b7278dadec206614e";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-comprehendmedical-2.0-r0-6cde369aa7ab3cd3d690b132a0f30a788a2889b5eac1017b1a90ac7f9fb1e6ca.nix;
        revNum = 0;
        sha256 = "6cde369aa7ab3cd3d690b132a0f30a788a2889b5eac1017b1a90ac7f9fb1e6ca";
      };
      r1 = {
        nix = import ../hackage/amazonka-comprehendmedical-2.0-r1-dd99c8b0a760f6f07e671abfe4e771ec167746f903b9860a0c3a88449e22555d.nix;
        revNum = 1;
        sha256 = "dd99c8b0a760f6f07e671abfe4e771ec167746f903b9860a0c3a88449e22555d";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "75b343d26bea762fbf86df0f6a8b8aea66af4df2d501d52127504bb1c39e75a0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-comprehendmedical-2.1-r0-d4346d7d79aa44d66c4e466a16475e8dd4432d6a73b8ca2f9fa7458f48969c54.nix;
        revNum = 0;
        sha256 = "d4346d7d79aa44d66c4e466a16475e8dd4432d6a73b8ca2f9fa7458f48969c54";
      };
      default = "r0";
    };
  };
}