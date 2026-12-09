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
      default = "r1";
    };
  };
}