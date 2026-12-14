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
      specVersion = "3.4";
      identifier = { name = "haskavel-miso"; version = "0.3.0.1"; };
      license = "MIT";
      copyright = "";
      maintainer = "George Fernandez";
      author = "George Fernandez";
      homepage = "https://georgebuilds.github.io/haskavel/";
      url = "";
      synopsis = "Opt-in client-only Miso/WASM hydration, CSRF fetch, and Patch helpers";
      description = "Client-only MIT-licensed WebAssembly package (arch(wasm32) guarded) pairing Miso with Haskavel's pure zero-C haskavel-contract package. Built strictly under cabal.project.wasm and excluded from native server plans.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."haskavel-contract" or (errorHandler.buildDepError "haskavel-contract"))
          (hsPkgs."miso" or (errorHandler.buildDepError "miso"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        buildable = if !system.isWasm32 then false else true;
      };
      tests = {
        "haskavel-miso-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."haskavel-contract" or (errorHandler.buildDepError "haskavel-contract"))
            (hsPkgs."haskavel-miso" or (errorHandler.buildDepError "haskavel-miso"))
          ];
          buildable = if !system.isWasm32 then false else true;
        };
      };
    };
  }