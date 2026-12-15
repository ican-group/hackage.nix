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
      r2 = {
        nix = import ../hackage/mssql-simple-entra-0.1.0.0-r2-3a8c664c294b6ffc6a8abcd093258610881591608d129eed36d3d0052709be7f.nix;
        revNum = 2;
        sha256 = "3a8c664c294b6ffc6a8abcd093258610881591608d129eed36d3d0052709be7f";
      };
      r3 = {
        nix = import ../hackage/mssql-simple-entra-0.1.0.0-r3-4a3d07f918bc0e5a783ca394c42307e17f17e32c70e4cb02596d9fe1abf22f88.nix;
        revNum = 3;
        sha256 = "4a3d07f918bc0e5a783ca394c42307e17f17e32c70e4cb02596d9fe1abf22f88";
      };
      default = "r3";
    };
  };
}