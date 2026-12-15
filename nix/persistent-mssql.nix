{
  "0.1.0.0" = {
    sha256 = "48fe96f368852aaf4e063eb8b950125c5a962817f1a2234333775c6d39558ed9";
    revisions = {
      r0 = {
        nix = import ../hackage/persistent-mssql-0.1.0.0-r0-8daf488044d3ee3dd6d362eb79fd446ea86f57f0dfd05f77f067d6cfc114a093.nix;
        revNum = 0;
        sha256 = "8daf488044d3ee3dd6d362eb79fd446ea86f57f0dfd05f77f067d6cfc114a093";
      };
      r1 = {
        nix = import ../hackage/persistent-mssql-0.1.0.0-r1-9b666db48c2b5c43c5f03e787cadc2f212dfb6d4e0acc94208ea809b0cbec90e.nix;
        revNum = 1;
        sha256 = "9b666db48c2b5c43c5f03e787cadc2f212dfb6d4e0acc94208ea809b0cbec90e";
      };
      r2 = {
        nix = import ../hackage/persistent-mssql-0.1.0.0-r2-f5a659c65156efc48dbb32bbe92344673301aca6731cf31499f8ee23be6a6557.nix;
        revNum = 2;
        sha256 = "f5a659c65156efc48dbb32bbe92344673301aca6731cf31499f8ee23be6a6557";
      };
      default = "r2";
    };
  };
  "0.1.1.0" = {
    sha256 = "38b807b42a3ee3c9737272b9e7ac126b6d679882e233cc7e81263db76bdacd42";
    revisions = {
      r0 = {
        nix = import ../hackage/persistent-mssql-0.1.1.0-r0-9edae94de1d59576e5e12d02bd72c6c40a1dc654f9e67b5453b88e07344baa85.nix;
        revNum = 0;
        sha256 = "9edae94de1d59576e5e12d02bd72c6c40a1dc654f9e67b5453b88e07344baa85";
      };
      default = "r0";
    };
  };
}