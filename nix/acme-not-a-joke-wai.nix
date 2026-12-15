{
  "0.1.0.0" = {
    sha256 = "0a7af47f64604d4f8b7c7c342935737fc51194dda8da88de21f783e5240bf019";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-wai-0.1.0.0-r0-95e0562b227e6ff5a7cbc68f960e7187ec657df01e376a63871a4e10ed43f70d.nix;
        revNum = 0;
        sha256 = "95e0562b227e6ff5a7cbc68f960e7187ec657df01e376a63871a4e10ed43f70d";
      };
      r1 = {
        nix = import ../hackage/acme-not-a-joke-wai-0.1.0.0-r1-2ac88c0cc17bf0bb8a80fc10c5b0c0c209862b48cb4ff27984a6edbe153a0365.nix;
        revNum = 1;
        sha256 = "2ac88c0cc17bf0bb8a80fc10c5b0c0c209862b48cb4ff27984a6edbe153a0365";
      };
      r2 = {
        nix = import ../hackage/acme-not-a-joke-wai-0.1.0.0-r2-ad84a3b3590e04b47747ed65235dffd12463cd85941e927ee47c2b7e8f6dbf75.nix;
        revNum = 2;
        sha256 = "ad84a3b3590e04b47747ed65235dffd12463cd85941e927ee47c2b7e8f6dbf75";
      };
      default = "r2";
    };
  };
}