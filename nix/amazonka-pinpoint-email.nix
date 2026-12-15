{
  "2.0" = {
    sha256 = "8462bd39b672a2851cc3bce9567f6e97f040d96b71a166eb510d68cd41fda6ac";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-pinpoint-email-2.0-r0-c2e843dfd961bacb35afe38ed193622c6bd6a0a8e862fbc0d5113c0946d1710b.nix;
        revNum = 0;
        sha256 = "c2e843dfd961bacb35afe38ed193622c6bd6a0a8e862fbc0d5113c0946d1710b";
      };
      r1 = {
        nix = import ../hackage/amazonka-pinpoint-email-2.0-r1-151f3cdd6e3552bb5a89faa5a67b2b6b8599a342c106824633c191aa88ebce71.nix;
        revNum = 1;
        sha256 = "151f3cdd6e3552bb5a89faa5a67b2b6b8599a342c106824633c191aa88ebce71";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "d147ab93c47ac1ed5913b30bb8f3ec0d82940ee7173b551c7b4d57ee22406101";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-pinpoint-email-2.1-r0-ba53e4b4c7712fddd757a1b9a9ee42ce1920c9b8bfc0bd01410ff4845f1257ce.nix;
        revNum = 0;
        sha256 = "ba53e4b4c7712fddd757a1b9a9ee42ce1920c9b8bfc0bd01410ff4845f1257ce";
      };
      default = "r0";
    };
  };
}