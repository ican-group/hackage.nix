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
    flags = { simd = true; c-simd = false; ecosystem-bench = false; };
    package = {
      specVersion = "3.4";
      identifier = { name = "talos"; version = "0.2.0.0"; };
      license = "0BSD";
      copyright = "";
      maintainer = "Callan McGill";
      author = "Callan McGill";
      homepage = "https://github.com/boarders/talos";
      url = "";
      synopsis = "Pure Haskell SIMD-accelerated On-Demand JSON parser and encoder (zero FFI)";
      description = "A pure Haskell (zero-FFI by default) JSON parser and encoder modeled on\n@simdjson@'s two-stage On-Demand architecture using GHC 10's native 128-bit\nSIMD primops.\n\n== QuickStart\n\n@\n{-# LANGUAGE DeriveGeneric, DerivingStrategies, DerivingVia, OverloadedStrings #-}\n\nimport Data.Int (Int64)\nimport Data.Talos\nimport Data.Text (Text)\nimport GHC.Generics (Generic, Generically(..))\n\ndata Event\n  = Ping\n  | Move { x :: !Int64, y :: !Int64, label :: !(Maybe Text) }\n  deriving stock (Show, Eq, Generic)\n  deriving (FromJson, ToJson) via (Generically Event)\n\nmain :: IO ()\nmain = do\n  let bytes = encode (Move 10 25 (Just \"player-1\"))\n  print (decode \\@Event bytes)\n@\n\nFor benchmarks, streaming folds (@Data.Talos.Fold@), single-pass\n@ObjectQuery@, effectful @DecoderT@, @QualifiedDo@ encoding, diagnostics,\nand SIMD backend flags (@-f-simd@, @-f+c-simd@), see the full README on\nGitHub: <https://github.com/boarders/talos>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
          (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "talos-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "talos-readme-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          buildable = true;
        };
        "talos-doctest" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "talos-bench" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "talos-ecosystem-bench" = {
          depends = if flags.ecosystem-bench
            then [
              (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
              (hsPkgs."base" or (errorHandler.buildDepError "base"))
              (hsPkgs."byteslice" or (errorHandler.buildDepError "byteslice"))
              (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
              (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
              (hsPkgs."json-stream" or (errorHandler.buildDepError "json-stream"))
              (hsPkgs."json-syntax" or (errorHandler.buildDepError "json-syntax"))
              (hsPkgs."jsonifier" or (errorHandler.buildDepError "jsonifier"))
              (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
              (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
              (hsPkgs."scientific-notation" or (errorHandler.buildDepError "scientific-notation"))
              (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
              (hsPkgs."text" or (errorHandler.buildDepError "text"))
            ]
            else [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
          buildable = if flags.ecosystem-bench then true else false;
        };
      };
    };
  }