{
  "2.0" = {
    sha256 = "6b0c9624b7625dad4436c6dd7eb87bfca7df7fc723efe0eda80087ef2aee11fa";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-healthlake-2.0-r0-1af9972bf2b0c260ba7dcb4d35038bcb1da2ec3518a2e2011720ad73f4cb308a.nix;
        revNum = 0;
        sha256 = "1af9972bf2b0c260ba7dcb4d35038bcb1da2ec3518a2e2011720ad73f4cb308a";
      };
      r1 = {
        nix = import ../hackage/amazonka-healthlake-2.0-r1-cc4b9b55d2b64373dffeba0f84dfadba2ebb4085046406ac365e7398f5bfdd5f.nix;
        revNum = 1;
        sha256 = "cc4b9b55d2b64373dffeba0f84dfadba2ebb4085046406ac365e7398f5bfdd5f";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "3bc59e27e89465ceedadfe86752f1be5b326fa21786b37a65d1633d1191a3c9b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-healthlake-2.1-r0-57e5d33767eb5a58d0fe9cae60980efade93c2b5df411426129a1b7a3659378f.nix;
        revNum = 0;
        sha256 = "57e5d33767eb5a58d0fe9cae60980efade93c2b5df411426129a1b7a3659378f";
      };
      default = "r0";
    };
  };
}