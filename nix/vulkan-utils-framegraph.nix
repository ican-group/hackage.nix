{
  "0.1.0.0" = {
    sha256 = "c6ccef43affd0186a9de24e057e9cf4420604155c51d25a596c647f5b01acc4a";
    revisions = {
      r0 = {
        nix = import ../hackage/vulkan-utils-framegraph-0.1.0.0-r0-0d7950bf06db89479de3791f3d6ec0f93bc75800fcc060d13100d0ca7eeca5ca.nix;
        revNum = 0;
        sha256 = "0d7950bf06db89479de3791f3d6ec0f93bc75800fcc060d13100d0ca7eeca5ca";
      };
      r1 = {
        nix = import ../hackage/vulkan-utils-framegraph-0.1.0.0-r1-ad934178ab232fcd6e6b80c39a987cad74cb1ae13d771175b901d01339f6c4e5.nix;
        revNum = 1;
        sha256 = "ad934178ab232fcd6e6b80c39a987cad74cb1ae13d771175b901d01339f6c4e5";
      };
      default = "r1";
    };
  };
}