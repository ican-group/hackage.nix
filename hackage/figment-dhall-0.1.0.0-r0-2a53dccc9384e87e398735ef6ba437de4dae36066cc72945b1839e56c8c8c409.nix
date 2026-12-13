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
    flags = { dev = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "figment-dhall"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2026 Sabrinathan Nair";
      maintainer = "bombay.boyz@hotmail.com";
      author = "Sabrinathan Nair";
      homepage = "https://github.com/Bombay-Boyz/Figment";
      url = "";
      synopsis = "Dhall as a Figment configuration format";
      description = "Load configuration written in Dhall: typed, total, programmable.\n.\n> F.merge (F.required (F.file Dhall.dhall \"config.dhall\"))\n.\nThe expression is parsed, type-checked and normalised, and the result\n(records, lists, optionals, numbers, text, booleans, union constructors)\nbecomes configuration data. Imports are refused, so evaluating a\nconfiguration can never read another file, an environment variable or the\nnetwork. Evaluation is time-limited, and the result goes through Figment's\nown JSON reader, so every resource limit applies. Errors name the key's\nsource and position but never echo the source text.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."dhall" or (errorHandler.buildDepError "dhall"))
          (hsPkgs."figment" or (errorHandler.buildDepError "figment"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "figment-dhall-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."figment" or (errorHandler.buildDepError "figment"))
            (hsPkgs."figment".components.sublibs.conformance or (errorHandler.buildDepError "figment:conformance"))
            (hsPkgs."figment-dhall" or (errorHandler.buildDepError "figment-dhall"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }