{
  "2.0" = {
    sha256 = "e906d19a77526804b23710f546916c84cae8bc629a9d0f9b8326e17aa2d0e29f";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-workspaces-web-2.0-r0-c8892692c2e89b7032e7822f5f57448b9f7b1ff643e172b4378e1e0112d68d8f.nix;
        revNum = 0;
        sha256 = "c8892692c2e89b7032e7822f5f57448b9f7b1ff643e172b4378e1e0112d68d8f";
      };
      r1 = {
        nix = import ../hackage/amazonka-workspaces-web-2.0-r1-6d411dcf0a0a5c761f9c2cd3a05eadf13883e79b53b84a63b05be50e9582b52c.nix;
        revNum = 1;
        sha256 = "6d411dcf0a0a5c761f9c2cd3a05eadf13883e79b53b84a63b05be50e9582b52c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "0b979279225caefd4b9cc6dca6454f9029effd8e6d799f9f38048f7b8b5579a0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-workspaces-web-2.1-r0-eec350f5dbff9db6eece62b1c8d1425670e58f5faf061e1e2683d2a1fdd55a98.nix;
        revNum = 0;
        sha256 = "eec350f5dbff9db6eece62b1c8d1425670e58f5faf061e1e2683d2a1fdd55a98";
      };
      default = "r0";
    };
  };
}