{
  "2.0" = {
    sha256 = "8a3e95b6f52a7178b5f179a80b8682d3b633eab18f4ff7f7f5a0d660d86b6da7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-codestar-connections-2.0-r0-e094cb91a91d87570304595ec85bfbbff1c18c16eca11e5a95485383c0a6f60c.nix;
        revNum = 0;
        sha256 = "e094cb91a91d87570304595ec85bfbbff1c18c16eca11e5a95485383c0a6f60c";
      };
      r1 = {
        nix = import ../hackage/amazonka-codestar-connections-2.0-r1-eeb3177a9c546fbf715b532179c7b0e09b678cbbc1cbd0b54b1deba0ce41c5cf.nix;
        revNum = 1;
        sha256 = "eeb3177a9c546fbf715b532179c7b0e09b678cbbc1cbd0b54b1deba0ce41c5cf";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "dd4a68d92ad05cccc275cef05b07b30a3b88b1657978f5aa8c53c8e859c2373a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-codestar-connections-2.1-r0-54b49b2386c0a9adff02028335ea85a3c44be6c1e0c9ec26fc73ec05d9961dfe.nix;
        revNum = 0;
        sha256 = "54b49b2386c0a9adff02028335ea85a3c44be6c1e0c9ec26fc73ec05d9961dfe";
      };
      default = "r0";
    };
  };
}