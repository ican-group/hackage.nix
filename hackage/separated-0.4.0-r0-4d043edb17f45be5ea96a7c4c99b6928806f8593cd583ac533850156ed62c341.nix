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
      identifier = { name = "separated"; version = "0.4.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Tony Morris";
      author = "Tony Morris";
      homepage = "https://gitlab.com/system-f/code/separated";
      url = "";
      synopsis = "Sequences of values and the separators between them";
      description = "Alternating sequences of separators and values, with the shape of each\nsequence in its type:\n.\n* 'Data.Separated.Leading.Leading': @(s a)*@, each value after a separator;\n* 'Data.Separated.Trailing.Trailing': @(a s)*@, each value before a separator;\n* 'Data.Separated.Separated.Separated': @a (s a)*@, values with a separator\n  between each two;\n* 'Data.Separated.Surrounded.Surrounded': @s (a s)*@, values with a\n  separator around each.\n.\nThe separator is always the first type parameter and the value the last,\nso the functor, foldable and traversable instances of every type are over\nits values, and the bifunctor instances over both.\n.\n<<https://logo.systemf.com.au/systemf-450.png>>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."assoc" or (errorHandler.buildDepError "assoc"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bifunctors" or (errorHandler.buildDepError "bifunctors"))
          (hsPkgs."comonad" or (errorHandler.buildDepError "comonad"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
          (hsPkgs."monoidal-functors" or (errorHandler.buildDepError "monoidal-functors"))
          (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
          (hsPkgs."selective" or (errorHandler.buildDepError "selective"))
          (hsPkgs."semigroupoids" or (errorHandler.buildDepError "semigroupoids"))
          (hsPkgs."witherable" or (errorHandler.buildDepError "witherable"))
        ];
        buildable = true;
      };
      tests = {
        "hedgehog" = {
          depends = [
            (hsPkgs."assoc" or (errorHandler.buildDepError "assoc"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bifunctors" or (errorHandler.buildDepError "bifunctors"))
            (hsPkgs."comonad" or (errorHandler.buildDepError "comonad"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."hedgehog-classes" or (errorHandler.buildDepError "hedgehog-classes"))
            (hsPkgs."hedgehog-fn" or (errorHandler.buildDepError "hedgehog-fn"))
            (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
            (hsPkgs."monoidal-functors" or (errorHandler.buildDepError "monoidal-functors"))
            (hsPkgs."monoidal-functors".components.sublibs.laws or (errorHandler.buildDepError "monoidal-functors:laws"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."selective" or (errorHandler.buildDepError "selective"))
            (hsPkgs."semigroupoids" or (errorHandler.buildDepError "semigroupoids"))
            (hsPkgs."separated" or (errorHandler.buildDepError "separated"))
            (hsPkgs."witherable" or (errorHandler.buildDepError "witherable"))
          ];
          buildable = true;
        };
        "doctests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."doctest-parallel" or (errorHandler.buildDepError "doctest-parallel"))
            (hsPkgs."separated" or (errorHandler.buildDepError "separated"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "fusion" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."criterion" or (errorHandler.buildDepError "criterion"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."separated" or (errorHandler.buildDepError "separated"))
            (hsPkgs."witherable" or (errorHandler.buildDepError "witherable"))
          ];
          buildable = true;
        };
      };
    };
  }