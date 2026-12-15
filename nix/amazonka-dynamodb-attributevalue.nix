{
  "2.1" = {
    sha256 = "35a59a4cb480f6442484ac1f5ddf04bbd96cca2e37fcb6f8a5e231bd4f68b3c1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-dynamodb-attributevalue-2.1-r0-4004d6c517a65a3288a0f7793c633d8f4c7e98bf8b93e6e9df175d2427be8220.nix;
        revNum = 0;
        sha256 = "4004d6c517a65a3288a0f7793c633d8f4c7e98bf8b93e6e9df175d2427be8220";
      };
      r1 = {
        nix = import ../hackage/amazonka-dynamodb-attributevalue-2.1-r1-b17f58b04f87396ad66ed80eb5aede7177fd155663573b8f994e3e19aff273e3.nix;
        revNum = 1;
        sha256 = "b17f58b04f87396ad66ed80eb5aede7177fd155663573b8f994e3e19aff273e3";
      };
      default = "r1";
    };
  };
}