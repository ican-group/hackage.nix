{
  "0.1.0.0" = {
    sha256 = "e79ad8f0d004d23970464268532f50bc6ea1b99a18a44bf48ac306bf1f51844b";
    revisions = {
      r0 = {
        nix = import ../hackage/mssql-simple-entra-0.1.0.0-r0-666ba629e70b71f70114c05459caf908862cb20e7d33875db719bb802193a031.nix;
        revNum = 0;
        sha256 = "666ba629e70b71f70114c05459caf908862cb20e7d33875db719bb802193a031";
      };
      r1 = {
        nix = import ../hackage/mssql-simple-entra-0.1.0.0-r1-6a4f2311bb6e702a1932ed0b22541de03696d9e5a18569346e3dd9743b115b1e.nix;
        revNum = 1;
        sha256 = "6a4f2311bb6e702a1932ed0b22541de03696d9e5a18569346e3dd9743b115b1e";
      };
      default = "r1";
    };
  };
}