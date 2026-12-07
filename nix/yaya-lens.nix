{
  "0.0.1.0" = {
    sha256 = "829d2e805825e5887193ace31f4e93fcdfc12e99f70d58e240eaa0aaf580212e";
    revisions = {
      r0 = {
        nix = import ../hackage/yaya-lens-0.0.1.0-r0-aba726ec9ed1afbfa4f9e0c23303e030d3268d7fcbaba63844acec5919790fc3.nix;
        revNum = 0;
        sha256 = "aba726ec9ed1afbfa4f9e0c23303e030d3268d7fcbaba63844acec5919790fc3";
      };
      r1 = {
        nix = import ../hackage/yaya-lens-0.0.1.0-r1-e0d9134ee45f5d875212fb7099f6537d3b1a191d4237b620d9bc84b069997ff3.nix;
        revNum = 1;
        sha256 = "e0d9134ee45f5d875212fb7099f6537d3b1a191d4237b620d9bc84b069997ff3";
      };
      r2 = {
        nix = import ../hackage/yaya-lens-0.0.1.0-r2-914648e3917299425ca24753b8b272ab8e32e6d512a5b1abba6b24b575cf4e92.nix;
        revNum = 2;
        sha256 = "914648e3917299425ca24753b8b272ab8e32e6d512a5b1abba6b24b575cf4e92";
      };
      default = "r2";
    };
  };
}