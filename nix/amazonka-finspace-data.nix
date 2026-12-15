{
  "2.0" = {
    sha256 = "784ec8dfda4fc43e5beddfff863f188373cb3af929f436cb949d01757f06693b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-finspace-data-2.0-r0-cec39033cd24c00f3bae3239bc7c95a1a9a9be94c7f4d5c78761849c14cf3a67.nix;
        revNum = 0;
        sha256 = "cec39033cd24c00f3bae3239bc7c95a1a9a9be94c7f4d5c78761849c14cf3a67";
      };
      r1 = {
        nix = import ../hackage/amazonka-finspace-data-2.0-r1-146492428fe7d719a6879a90ce1e82f94cb680d54a6397348cf8f15a7626a988.nix;
        revNum = 1;
        sha256 = "146492428fe7d719a6879a90ce1e82f94cb680d54a6397348cf8f15a7626a988";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "6d695a94ae84a7e1204ead76669395bac8f7e29f5a5154cad37c2faa63182b1c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-finspace-data-2.1-r0-09a871874606478d56b63b8e96003f8b85f690fcbec70ebdc2c474ae9e3b37be.nix;
        revNum = 0;
        sha256 = "09a871874606478d56b63b8e96003f8b85f690fcbec70ebdc2c474ae9e3b37be";
      };
      default = "r0";
    };
  };
}