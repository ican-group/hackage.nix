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
    flags = { simd = true; };
    package = {
      specVersion = "3.4";
      identifier = { name = "talos-simd"; version = "0.1.0.0"; };
      license = "0BSD";
      copyright = "";
      maintainer = "Callan McGill";
      author = "Callan McGill";
      homepage = "https://github.com/boarders/talos-simd";
      url = "";
      synopsis = "Pure Haskell 128-bit SIMD, SWAR, bit-parallel, UTF-8, and IEEE-754 primitives";
      description = "Format-agnostic, pure-Haskell (zero-FFI, zero-@-XCPP@) foundation powering\nthe Talos parser and encoder family (@talos@, @talos-csv@) on 64-bit\nlittle-endian platforms (@x86_64@, @AArch64@) with GHC >= 10.0 (and a\nportable @-f-simd@ SWAR-only mode supporting GHC >= 9.6).\n\nProvides:\n\n* 64-byte-aligned space-padded @PaddedBuffer@ with zero-copy carry+chunk\n  fusion (\"Data.Talos.Simd.Buffer\")\n* 128-bit native @Word8X16#@ SIMD byte classification, movemask reduction,\n  and lane indexing (\"Data.Talos.Simd.Vec16\")\n* Portable 64-bit borrow-free SWAR byte primitives (\"Data.Talos.Simd.Swar\")\n* Bit-parallel structural primitives: 6-step shift-XOR @prefixXor#@,\n  branchless @escapeStep#@, inline SWAR @fastPopCnt64#@, and RBIT+CLZ\n  @writeBitIndexes#@ (\"Data.Talos.Simd.BitLogic\")\n* Zero-CAF RFC 3629 UTF-8 state machine and UTF-8 codepoint writer\n  (\"Data.Talos.Simd.Utf8\")\n* Low-level zero-allocation @ByteArray#@ slice comparison and copying\n  (\"Data.Talos.Simd.Bytes\")\n* Exact IEEE-754 binary64 decimal parsing via Eisel-Lemire 128-bit arithmetic\n  (\"Data.Talos.Simd.Number.EiselLemire\")\n* Exact shortest-representation IEEE-754 binary64 formatting via Ryu @d2s@\n  (\"Data.Talos.Simd.Number.Ryu\")\n* Fast 2-digits-at-a-time decimal integer, @BoundedPrim@, and static @Addr#@\n  @Builder@ writers (\"Data.Talos.Simd.Number.Decimal\")\n\nFor benchmarks, missing GHC 10 SIMD primop notes, and GHCi usage\n(@-f-simd@), see the full README on GitHub:\n<https://github.com/boarders/talos-simd>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
        ] ++ [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
        ];
        buildable = true;
      };
      tests = {
        "talos-simd-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
        "talos-simd-readme-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
            (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "talos-simd-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
            (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
          ];
          buildable = true;
        };
      };
    };
  }