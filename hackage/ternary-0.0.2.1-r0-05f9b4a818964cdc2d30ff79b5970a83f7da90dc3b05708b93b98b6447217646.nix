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
    flags = { pedantic = false; };
    package = {
      specVersion = "1.12";
      identifier = { name = "ternary"; version = "0.0.2.1"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2026 Peter Trško";
      maintainer = "peter.trsko@gmail.com";
      author = "Peter Trško";
      homepage = "https://github.com/trskop/ternary#readme";
      url = "";
      synopsis = "Versatile implementation of three-valued logic";
      description = "Versatile implementation of three-valued logic that can be used as a drop-in\nreplacement for the standard @Bool@ type.\n\nThe following logical values are defined by this package:\n\n* `False`, `Unknown`, `True`\n\nThe above values can be also represented using alternative data constructors:\n\n* @IsBool Data.Bool.False@, @Unknown@, @IsBool Data.Bool.True@\n\n* @MkTernary (Just Data.Bool.False)@, @MkTernary Nothing@,\n@MkTernary (Just Data.Bool.True)@\n\nFor /usage examples/ see section with the same name in\n\"Data.Ternary\" module.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."dhall" or (errorHandler.buildDepError "dhall"))
          (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
          (hsPkgs."lattices" or (errorHandler.buildDepError "lattices"))
        ] ++ pkgs.lib.optional (compiler.isGhc && compiler.version.lt "9.6") (hsPkgs."foldable1-classes-compat" or (errorHandler.buildDepError "foldable1-classes-compat"));
        buildable = true;
      };
      tests = {
        "ternary-unit-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
            (hsPkgs."lattices" or (errorHandler.buildDepError "lattices"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."ternary" or (errorHandler.buildDepError "ternary"))
          ];
          buildable = true;
        };
      };
    };
  }