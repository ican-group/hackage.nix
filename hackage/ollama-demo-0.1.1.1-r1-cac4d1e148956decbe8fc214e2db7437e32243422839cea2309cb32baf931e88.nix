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
      identifier = { name = "ollama-demo"; version = "0.1.1.1"; };
      license = "MIT";
      copyright = "2026 Marek Dudek";
      maintainer = "Marek Dudek <marek.dudek@gmail.com>";
      author = "Marek Dudek";
      homepage = "https://github.com/black-belt-badger/ollama-demo#readme";
      url = "";
      synopsis = "Command-line integration checks for Ollama";
      description = "Exercise local and cloud Ollama workflows through the Haskell Ollama Client,\nincluding inference, model lifecycle, streaming and tool calling. List\nworkflows and their prerequisites, or run checks against a selected server\nand report passes, failures and skips. The README and shipped Chat\nwalkthrough explain how the CLI uses the two libraries. Install and run\nthe ollama-demo executable to use the package. Haskell applications can\nuse ollama-api for contracts and ollama-client for HTTP execution.";
      buildType = "Simple";
    };
    components = {
      sublibs = {
        "demo-workflows" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."autodocodec" or (errorHandler.buildDepError "autodocodec"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."ollama-api" or (errorHandler.buildDepError "ollama-api"))
            (hsPkgs."ollama-client" or (errorHandler.buildDepError "ollama-client"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          buildable = true;
        };
      };
      exes = {
        "ollama-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."ollama-demo".components.sublibs.demo-workflows or (errorHandler.buildDepError "ollama-demo:demo-workflows"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."ollama-client" or (errorHandler.buildDepError "ollama-client"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ] ++ pkgs.lib.optional (!system.isWindows) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."ollama-demo".components.sublibs.demo-workflows or (errorHandler.buildDepError "ollama-demo:demo-workflows"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."ollama-api" or (errorHandler.buildDepError "ollama-api"))
            (hsPkgs."ollama-client" or (errorHandler.buildDepError "ollama-client"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."tagsoup" or (errorHandler.buildDepError "tagsoup"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
            (hsPkgs.pkgsBuildBuild.ollama-demo.components.exes.ollama-demo or (pkgs.pkgsBuildBuild.ollama-demo or (errorHandler.buildToolDepError "ollama-demo:ollama-demo")))
          ];
          buildable = true;
        };
      };
    };
  }