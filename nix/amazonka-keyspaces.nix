{
  "2.0" = {
    sha256 = "0ba85e9927e070792d18663e122c8a32086455c35ea91acfda85da9e595ca205";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-keyspaces-2.0-r0-16dcf27ccc771cbd930008ea0d7e587c110f7f11f3ee1ffd690793ee0a39862e.nix;
        revNum = 0;
        sha256 = "16dcf27ccc771cbd930008ea0d7e587c110f7f11f3ee1ffd690793ee0a39862e";
      };
      r1 = {
        nix = import ../hackage/amazonka-keyspaces-2.0-r1-e4ffb8b49f76643f4c897be51a4015cc3443a3bad1725723cc38fa3823574f3c.nix;
        revNum = 1;
        sha256 = "e4ffb8b49f76643f4c897be51a4015cc3443a3bad1725723cc38fa3823574f3c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "bace7c6def4983262925374130b6d2bc504134c4d219e35b72d0ea57de095da5";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-keyspaces-2.1-r0-4323d617b39d8547373761406b1ad662086beb2761253d7d37657f2b8b75a9c3.nix;
        revNum = 0;
        sha256 = "4323d617b39d8547373761406b1ad662086beb2761253d7d37657f2b8b75a9c3";
      };
      default = "r0";
    };
  };
}