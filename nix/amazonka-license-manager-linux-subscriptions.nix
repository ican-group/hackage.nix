{
  "2.0" = {
    sha256 = "7a6b85a2e59b07fa24f20261ef2ae43250d538365f216088ae8a76924a0c9f7f";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-license-manager-linux-subscriptions-2.0-r0-4b0ba4c991a90facb5f737ecd6c473c33dcb75ce82e38ced4aef3d77987095af.nix;
        revNum = 0;
        sha256 = "4b0ba4c991a90facb5f737ecd6c473c33dcb75ce82e38ced4aef3d77987095af";
      };
      r1 = {
        nix = import ../hackage/amazonka-license-manager-linux-subscriptions-2.0-r1-33750550d19ee05bb1572adfb7dfe058c2e10ab1eeee79e30d0dd9d8bccc72a5.nix;
        revNum = 1;
        sha256 = "33750550d19ee05bb1572adfb7dfe058c2e10ab1eeee79e30d0dd9d8bccc72a5";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "7663250d9af68d635f93d964afde239b99b5cbcb623855cc5e416a0fc9306268";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-license-manager-linux-subscriptions-2.1-r0-8c12b7911e5bfd3e0d2b42a7b6b140a8e2ab85a7e195ded46b5f8619c11652f9.nix;
        revNum = 0;
        sha256 = "8c12b7911e5bfd3e0d2b42a7b6b140a8e2ab85a7e195ded46b5f8619c11652f9";
      };
      default = "r0";
    };
  };
}