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
      identifier = { name = "classy-boolean"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Tony Morris";
      author = "Tony Morris";
      homepage = "https://gitlab.com/system-f/code/classy-boolean";
      url = "";
      synopsis = "Classy optics for types that are like Bool";
      description = "Classes whose methods are optics onto 'Bool', and onto its two\nconstructors, so that any type that is like 'Bool' can be used where a\n'Bool' is:\n\n* 'Data.Boolean.Boolean.BooleanLike': @boolean@, an optic onto a 'Bool'\n  (an iso for 'Data.Monoid.All', a lens for a pair, a setter for a\n  predicate);\n* 'Data.Boolean.True.TrueLike' and 'Data.Boolean.False.FalseLike':\n  @_True@ and @_False@, prisms onto @()@ that match the true and the\n  false values (@1@ and @0@ of an integral type);\n* 'Data.Boolean.Xor.Xor', 'Data.Boolean.Xnor.Xnor' and\n  'Data.Boolean.Negation.Negation': booleans with the monoids of\n  exclusive or, of equivalence, and of the negation of another.\n\nA @Bool@ is a bit whose meaning has been lost: what Bob Harper calls\n<https://existentialtype.wordpress.com/2011/03/15/boolean-blindness/ Boolean blindness>.\nPrefer types that keep the evidence of what a test found: @Maybe@,\n@Either@, or a sum type of your own. Where code works with values like\n@Bool@ anyway, this library is the next best thing: one set of lawful\nnames for all of them.\n\n<<https://logo.systemf.com.au/systemf-450.png>>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."adjunctions" or (errorHandler.buildDepError "adjunctions"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."comonad" or (errorHandler.buildDepError "comonad"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."distributive" or (errorHandler.buildDepError "distributive"))
          (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
          (hsPkgs."monoidal-functors" or (errorHandler.buildDepError "monoidal-functors"))
          (hsPkgs."selective" or (errorHandler.buildDepError "selective"))
          (hsPkgs."semialign" or (errorHandler.buildDepError "semialign"))
          (hsPkgs."semigroupoids" or (errorHandler.buildDepError "semigroupoids"))
          (hsPkgs."tagged" or (errorHandler.buildDepError "tagged"))
          (hsPkgs."these" or (errorHandler.buildDepError "these"))
        ];
        buildable = true;
      };
      tests = {
        "hedgehog" = {
          depends = [
            (hsPkgs."adjunctions" or (errorHandler.buildDepError "adjunctions"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."classy-boolean" or (errorHandler.buildDepError "classy-boolean"))
            (hsPkgs."comonad" or (errorHandler.buildDepError "comonad"))
            (hsPkgs."distributive" or (errorHandler.buildDepError "distributive"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."hedgehog-classes" or (errorHandler.buildDepError "hedgehog-classes"))
            (hsPkgs."hedgehog-fn" or (errorHandler.buildDepError "hedgehog-fn"))
            (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
            (hsPkgs."monoidal-functors" or (errorHandler.buildDepError "monoidal-functors"))
            (hsPkgs."monoidal-functors".components.sublibs.laws or (errorHandler.buildDepError "monoidal-functors:laws"))
            (hsPkgs."selective" or (errorHandler.buildDepError "selective"))
            (hsPkgs."semialign" or (errorHandler.buildDepError "semialign"))
            (hsPkgs."semigroupoids" or (errorHandler.buildDepError "semigroupoids"))
            (hsPkgs."tagged" or (errorHandler.buildDepError "tagged"))
            (hsPkgs."these" or (errorHandler.buildDepError "these"))
          ];
          buildable = true;
        };
        "doctests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."classy-boolean" or (errorHandler.buildDepError "classy-boolean"))
            (hsPkgs."doctest-parallel" or (errorHandler.buildDepError "doctest-parallel"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "names" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."classy-boolean" or (errorHandler.buildDepError "classy-boolean"))
            (hsPkgs."criterion" or (errorHandler.buildDepError "criterion"))
            (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
          ];
          buildable = true;
        };
      };
    };
  }