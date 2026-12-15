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
    flags = { bootstrap = false; };
    package = {
      specVersion = "1.10";
      identifier = { name = "ghc-boot-th"; version = "9.12.5"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "ghc-devs@haskell.org";
      author = "";
      homepage = "";
      url = "";
      synopsis = "Shared functionality between GHC and the template-haskell\nlibrary";
      description = "This library contains various bits shared between the @ghc@ and\n@template-haskell@ libraries.\n\nThis package exists to ensure that @template-haskell@ has a\nminimal set of transitive dependencies, since it is intended to\nbe depended upon by user code.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
          (hsPkgs."pretty" or (errorHandler.buildDepError "pretty"))
        ] ++ pkgs.lib.optional (!flags.bootstrap) (hsPkgs."ghc-internal" or (errorHandler.buildDepError "ghc-internal"));
        buildable = true;
      };
    };
  }