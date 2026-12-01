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
      specVersion = "2.0";
      identifier = { name = "ghc-bignum"; version = "1.4"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "libraries@haskell.org";
      author = "Sylvain Henry";
      homepage = "";
      url = "";
      synopsis = "GHC BigNum library";
      description = "This package used to provide the low-level implementation of the standard\n'BigNat', 'Natural' and 'Integer' types.\nUse `base:GHC.Num.{Integer,Natural,BigNat}` instead or other modules from\n`ghc-internal`.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."ghc-internal" or (errorHandler.buildDepError "ghc-internal"))
        ];
        buildable = true;
      };
    };
  }