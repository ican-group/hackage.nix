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
    flags = { build-examples = false; };
    package = {
      specVersion = "3.4";
      identifier = { name = "talos-query"; version = "0.1.0.0"; };
      license = "0BSD";
      copyright = "";
      maintainer = "Callan McGill";
      author = "Callan McGill";
      homepage = "https://github.com/boarders/talos-query";
      url = "";
      synopsis = "Format-extensible, vectorized streaming query engine for CSV & NDJSON";
      description = "A format-extensible, vectorized streaming query engine unifying @talos-csv@\n(CSV\\/DSV) and @talos@ (NDJSON\\/JSON), built on @talos-simd@ (GHC 10 native\n128-bit SIMD primops).\n\n== QuickStart\n\n@\n{-# LANGUAGE DataKinds, OverloadedLabels, OverloadedStrings, TypeApplications, TypeOperators #-}\n\nimport Talos.Query.Prelude\n\ntype CorridorLog =\n  '[ \"hallway\"     ::: Text\n   , \"interior_ft\" ::: Double\n   , \"exterior_ft\" ::: Double\n   , \"temp_c\"      ::: Double\n   ]\n\nanomalyReport :: Query CorridorLog (Map Text ((Int, Maybe Double), (Int, Maybe Double)))\nanomalyReport =\n  from \\@CorridorLog\n    ≫ #delta_ft   ≔ #interior_ft - #exterior_ft\n    ≫ #impossible ≔ #delta_ft .> 0.025\n    ≫ by #hallway (split #impossible (count &&& mean #temp_c))\n\nmain :: IO ()\nmain = do\n  r1 <- run (csvBytes    rawCsv)  anomalyReport\n  r2 <- run (csvPar      bigCsv)  anomalyReport\n  r3 <- run (csvFile     \"h.csv\") anomalyReport\n  r4 <- run (ndjsonBytes rawJson) anomalyReport\n  print (r1, r2, r3, r4)\n@\n\nFor benchmarks, multi-core parallel CSV\\/NDJSON execution (@csvPar@,\n@ndjsonPar@), rolling\\/stateful scans, schema-typed hash joins (@⋈@, @⟕@),\nnested JSON paths (@(.:)@, @zoom@), dictionary-encoded columnar batches\n(@ColDictText@, @ColDictText8@), and streaming emitters, see the full README\non GitHub: <https://github.com/boarders/talos-query>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
          (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
          (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
          (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
          (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      exes = {
        "talos-query-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = if flags.build-examples then true else false;
        };
      };
      tests = {
        "talos-query-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."cassava" or (errorHandler.buildDepError "cassava"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "talos-query-readme-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "talos-query-doctest" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "talos-query-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."cassava" or (errorHandler.buildDepError "cassava"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "talos-query-bluesky-bench" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."talos-query" or (errorHandler.buildDepError "talos-query"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }