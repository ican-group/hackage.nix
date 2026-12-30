{
  "0.1.0.0" = {
    sha256 = "9fbf0e840e8344a2a51c803f60d3425a2bc0071eff37b76f0bd5a921112f8bcb";
    revisions = {
      r0 = {
        nix = import ../hackage/sec-edgar-demo-0.1.0.0-r0-05d34024bd16a2a31457311b47c88767873043452a4ace78fae10d23bf61aabc.nix;
        revNum = 0;
        sha256 = "05d34024bd16a2a31457311b47c88767873043452a4ace78fae10d23bf61aabc";
      };
      default = "r0";
    };
  };
  "0.1.1.0" = {
    sha256 = "8372eda3e7a8b4e0496b54d608091350f52e1034567c34e619acef5ffc0924fc";
    revisions = {
      r0 = {
        nix = import ../hackage/sec-edgar-demo-0.1.1.0-r0-8345d5fda00c8f24089cff5b03aba4d7b09eee2c390f08a170f55b2a999522f2.nix;
        revNum = 0;
        sha256 = "8345d5fda00c8f24089cff5b03aba4d7b09eee2c390f08a170f55b2a999522f2";
      };
      default = "r0";
    };
  };
}