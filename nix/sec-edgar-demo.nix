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
      r1 = {
        nix = import ../hackage/sec-edgar-demo-0.1.1.0-r1-0d7a1ded1d542251b96485c3e2eecbf5aa9ed017235e88d2a36f45113d194f97.nix;
        revNum = 1;
        sha256 = "0d7a1ded1d542251b96485c3e2eecbf5aa9ed017235e88d2a36f45113d194f97";
      };
      r2 = {
        nix = import ../hackage/sec-edgar-demo-0.1.1.0-r2-c78d902f0a04a13ac6786cd4f05c3fb480ae0b6ccbd3c131bb5151cc7763c0f6.nix;
        revNum = 2;
        sha256 = "c78d902f0a04a13ac6786cd4f05c3fb480ae0b6ccbd3c131bb5151cc7763c0f6";
      };
      r3 = {
        nix = import ../hackage/sec-edgar-demo-0.1.1.0-r3-a6c785d0673ad280f8c50722eb9b538c62fa07e127bfa07aa5194a0a94899c3b.nix;
        revNum = 3;
        sha256 = "a6c785d0673ad280f8c50722eb9b538c62fa07e127bfa07aa5194a0a94899c3b";
      };
      default = "r3";
    };
  };
  "0.1.1.1" = {
    sha256 = "c6384a49b1295c5ac9b983e6606b905a405ace1a547cd8995c735233b1dcdc3e";
    revisions = {
      r0 = {
        nix = import ../hackage/sec-edgar-demo-0.1.1.1-r0-a63368e711b0bf436292772933e4647a857e2d2440c72d40ec79c8e7b7fd4b55.nix;
        revNum = 0;
        sha256 = "a63368e711b0bf436292772933e4647a857e2d2440c72d40ec79c8e7b7fd4b55";
      };
      default = "r0";
    };
  };
}