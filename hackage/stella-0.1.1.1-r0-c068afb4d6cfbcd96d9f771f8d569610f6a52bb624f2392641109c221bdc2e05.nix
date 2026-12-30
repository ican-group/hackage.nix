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
      identifier = { name = "stella"; version = "0.1.1.1"; };
      license = "GPL-3.0-or-later";
      copyright = "";
      maintainer = "viego443@proton.me";
      author = "Ondřej Staněk";
      homepage = "";
      url = "";
      synopsis = "A Gemini client and library";
      description = "Stella is a Gemini client and library. It provides some Gemini\nprotocol definitions and facilities to fetch data from servers.\n\n__Note that the library currently only supports some types of__\n__responses. I'm working on this right now, but it is definitely__\n__not complete. However, it is already suitable for a chunk of__\n__Geminispace.__";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          (hsPkgs."url" or (errorHandler.buildDepError "url"))
        ];
        buildable = true;
      };
      exes = {
        "stella" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."stella" or (errorHandler.buildDepError "stella"))
          ];
          buildable = true;
        };
      };
      tests = {
        "stella-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."stella" or (errorHandler.buildDepError "stella"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }