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
    flags = { examples = false; sdl-examples = false; };
    package = {
      specVersion = "2.4";
      identifier = { name = "AFSM"; version = "0.5.0.0"; };
      license = "MIT";
      copyright = "Hanzhong Xu, Meng Meng";
      maintainer = "hanzh.xu@gmail.com";
      author = "Hanzhong Xu, Meng Meng";
      homepage = "https://github.com/PseudoPower/AFSM";
      url = "";
      synopsis = "Arrowized functional state machines";
      description = "Arrowized functional state machines.\nAFSM v0.5 provides closure-free parameterized monadic Mealy machines (@AFSM.Para@),\noverloaded 3-character @ParaArrow@ operators (@AFSM.Para.Arrow@),\nwhole-network JSON/Binary state persistence and time-travel (@AFSM.Snapshot@),\ntyped GADT circuit reification with schema-hashed named checkpoints and Mermaid/DOT/ASCII rendering (@AFSM.Circuit@),\nstatic tropical-semiring feedback causality verification (@AFSM.Circuit.Causality@),\nschema-preserving circuit optimization and compact compilation (@AFSM.Circuit.Optimize@),\nbounded BFS formal model checking with minimal counterexamples (@AFSM.Verify@),\ninvertible component-level diffs and atomic schema hot migration (@AFSM.Migrate@),\ncrash-safe atomic checkpoints and delta WAL durability with automatic startup migration (@AFSM.Durable@),\npure Outbox effect protocols with crash-safe idempotent effect journals and reconciliation (@AFSM.Effect@),\nseeded deterministic simulation testing with fault injection (@AFSM.DST@),\nGGPO-style speculative rollback netcode with irreversible effect commit fences (@AFSM.Rollback@),\na two-level zero-UB synchronous circuit kernel IR (@AFSM.Kernel@) with bit-exact ISO C99 (@AFSM.Codegen.C99@), Rust (@AFSM.Codegen.Rust@), and direct WebAssembly 1.0 + TypeScript (@AFSM.Codegen.Wasm@) backends,\ndelta-compressed counterfactual trace recording (@AFSM.Trace@),\noffline single-file interactive SVG time-travel debugging (@AFSM.Debug.HTML@),\nbackpressured & multi-rate concurrent signal pipelines (@AFSM.Concurrent@),\nsingle-source staged concurrent circuit partitioning with Epoch Barrier global snapshots (@AFSM.Circuit.Concurrent@),\nand full backwards compatibility with 2016 @Control.AFSM@ / @Data.AFSM@ (@AFSM.Compat@).";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."profunctors" or (errorHandler.buildDepError "profunctors"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      exes = {
        "afsm-v2-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-v3-showcase" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-v4-durable-pipeline" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-v5-trading-kernel" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-rpn" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-sf-rpn" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-sfm-elevator" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
          ];
          buildable = if !flags.examples then false else true;
        };
        "afsm-clock" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."StateVar" or (errorHandler.buildDepError "StateVar"))
            (hsPkgs."linear" or (errorHandler.buildDepError "linear"))
            (hsPkgs."sdl2" or (errorHandler.buildDepError "sdl2"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = if !flags.sdl-examples then false else true;
        };
      };
      tests = {
        "afsm-legacy-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          ];
          buildable = true;
        };
        "afsm-v2-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."profunctors" or (errorHandler.buildDepError "profunctors"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "afsm-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."AFSM" or (errorHandler.buildDepError "AFSM"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          ];
          buildable = true;
        };
      };
    };
  }