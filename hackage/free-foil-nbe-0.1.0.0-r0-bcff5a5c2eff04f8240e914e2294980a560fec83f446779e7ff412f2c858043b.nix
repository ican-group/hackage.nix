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
      identifier = { name = "free-foil-nbe"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "rentacat45@gmail.com";
      author = "Renata Shakirova, Nikolai Kudasov";
      homepage = "https://github.com/p50000/free-foil-NBE";
      url = "";
      synopsis = "Generic normalisation by evaluation via free-foil";
      description = "Normalisation by evaluation for languages defined with free-foil.\nAn instance of @Eval@ supplies the elimination rules of a language.\nThe library provides evaluation, readback, normalisation under binders\n(@nf@), weak-head normalisation (@whnf@), and conversion checking.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bifunctors" or (errorHandler.buildDepError "bifunctors"))
          (hsPkgs."free-foil" or (errorHandler.buildDepError "free-foil"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
        ];
        buildable = true;
      };
    };
  }