{
  "2.0" = {
    sha256 = "32ae2bbd842c4690294d06670fc3338d6d3f64f310ff0f940912a991716a7d04";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-simspaceweaver-2.0-r0-29fe931df0dec035599991e1b46bde0f099d89929602fdbed624a67a728390be.nix;
        revNum = 0;
        sha256 = "29fe931df0dec035599991e1b46bde0f099d89929602fdbed624a67a728390be";
      };
      r1 = {
        nix = import ../hackage/amazonka-simspaceweaver-2.0-r1-aba7e4a4737588725dd7b5eaf2c056e2228b7a5bc0507565defea94fae0f03d7.nix;
        revNum = 1;
        sha256 = "aba7e4a4737588725dd7b5eaf2c056e2228b7a5bc0507565defea94fae0f03d7";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "6d1bd68ce96734f0096a8d0881300195d07481c9176fe763d75c4cd8dcccdb86";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-simspaceweaver-2.1-r0-0e28370d226c0afbe76fb81e7a2cbdff06b75beb8ddb0103b8ddc5cad1d67cc0.nix;
        revNum = 0;
        sha256 = "0e28370d226c0afbe76fb81e7a2cbdff06b75beb8ddb0103b8ddc5cad1d67cc0";
      };
      default = "r0";
    };
  };
}