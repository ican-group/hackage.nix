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
      identifier = { name = "modelname"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Nour";
      maintainer = "whizi@whizi.io";
      author = "Nour";
      homepage = "https://whizi.io/models/";
      url = "";
      synopsis = "Parse AI model IDs into vendor, family, version and date";
      description = "Every lab names its models differently: @claude-3-5-sonnet@ became\n@claude-sonnet-4-5@, OpenRouter puts the vendor in front, Mistral adds a\ndate code. This library reads API IDs and display names the same way, so\n@claude-3-5-sonnet-20241022@ and @Claude Sonnet 4.5@ land in the same\nfamily and sort correctly. A list of current model names lives at\n<https://whizi.io/models/>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      tests = {
        "modelname-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."modelname" or (errorHandler.buildDepError "modelname"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
      };
    };
  }