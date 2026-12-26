{
  "0.0.0" = {
    sha256 = "422f7e27c550878c9b0b05146cd935d775bf1fbf8f8b163c0923ed1b6f99e4c0";
    revisions = {
      r0 = {
        nix = import ../hackage/sockaddr-0.0.0-r0-abd855de908f0b846409335d60ffc69b279ff869f9575fb85934f4fe0d378867.nix;
        revNum = 0;
        sha256 = "abd855de908f0b846409335d60ffc69b279ff869f9575fb85934f4fe0d378867";
      };
      default = "r0";
    };
  };
  "0.0.1" = {
    sha256 = "e4a1e071d9be61cf0409cd2d8fcceb99af81284d655d121861e6d8252c73f56b";
    revisions = {
      r0 = {
        nix = import ../hackage/sockaddr-0.0.1-r0-509bebd377a2f3649d27ad1d40afedf76169883644475497b22d308ed79b27c9.nix;
        revNum = 0;
        sha256 = "509bebd377a2f3649d27ad1d40afedf76169883644475497b22d308ed79b27c9";
      };
      default = "r0";
    };
  };
  "0.1.0" = {
    sha256 = "13f2b5fa35478a0e9cf4b5b45b5c9c472b8dc8a4cda48715ad9412d09ea4e22f";
    revisions = {
      r0 = {
        nix = import ../hackage/sockaddr-0.1.0-r0-f5ae3bc22e07e31e5fc8343e8c251cb635aba1659eee92bf24a7e69992b8569e.nix;
        revNum = 0;
        sha256 = "f5ae3bc22e07e31e5fc8343e8c251cb635aba1659eee92bf24a7e69992b8569e";
      };
      r1 = {
        nix = import ../hackage/sockaddr-0.1.0-r1-2cc24f0ad1388a24f8225944c6a1edea373aad831a5a6d1e27c0ba01e91a3846.nix;
        revNum = 1;
        sha256 = "2cc24f0ad1388a24f8225944c6a1edea373aad831a5a6d1e27c0ba01e91a3846";
      };
      default = "r1";
    };
  };
}