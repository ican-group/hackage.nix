{ system
  , compiler
  , flags
  , pkgs
  , hsPkgs
  , pkgconfPkgs
  , errorHandler
  , config
  , ... }:
  {
    flags = {};
    package = {
      specVersion = "3.0";
      identifier = { name = "gongju-dissect"; version = "0.1.2.0"; };
      license = "(EUPL-1.2 OR Apache-2.0)";
      copyright = "";
      maintainer = "nadia.yvette.chambers@ik.me";
      author = "Nadia Yvette Chambers";
      homepage = "";
      url = "";
      synopsis = "Zero-dependency McBride dissection & constant-stack traversals";
      description = "Implements Conor McBride's 'Clowns to the Left of me, Jokers to the Right'\n(POPL 2008) polynomial dissection over GHC.Generics, paired with an orphan-free\nDissectDict dictionary and tail-recursive tmap and cataTail running in O(1) host stack.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      tests = {
        "gongju-dissect-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."gongju-dissect" or (errorHandler.buildDepError "gongju-dissect"))
          ];
          buildable = true;
        };
      };
    };
  }