{
  "2.0" = {
    sha256 = "103d145ed9a56022fb4773e5b811faaa7a697890558ca2d133bbe9544bab0a06";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-globalaccelerator-2.0-r0-dcbbcbc6eed991b8d61ccf84b9a69cd7cff5025c012d27b2d6a20d5e83aa46d4.nix;
        revNum = 0;
        sha256 = "dcbbcbc6eed991b8d61ccf84b9a69cd7cff5025c012d27b2d6a20d5e83aa46d4";
      };
      r1 = {
        nix = import ../hackage/amazonka-globalaccelerator-2.0-r1-a1128f3b6c72ed08621ce8ef03be51eb97513df26b4cd3864df703453af9d67e.nix;
        revNum = 1;
        sha256 = "a1128f3b6c72ed08621ce8ef03be51eb97513df26b4cd3864df703453af9d67e";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "330d5e210d3cb22218dfe2bd359ae5039a437c572501bf4fc5982011a6c69c98";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-globalaccelerator-2.1-r0-38b02341e2751181c82dc0d4111a6b2e9ea5320a4235a1914436e969ba36ce59.nix;
        revNum = 0;
        sha256 = "38b02341e2751181c82dc0d4111a6b2e9ea5320a4235a1914436e969ba36ce59";
      };
      default = "r0";
    };
  };
}