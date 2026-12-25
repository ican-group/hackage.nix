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
      identifier = { name = "hask-redis-mux"; version = "0.3.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "sspeaks610@gmail.com";
      author = "Seth Speaks";
      homepage = "https://github.com/sspeaks/redis-client";
      url = "";
      synopsis = "A RESP2-first multiplexed Redis client library";
      description = "hask-redis-mux provides a RESP2-first Redis client with TLS support, CRC16\nhash slot computation, and a multiplexed Redis Cluster client with\nconnection pooling and automatic topology discovery. Its public RESP\nparser and encoder support simple strings, errors, integers, bulk strings\n(including null bulk strings), non-null arrays, and the RESP3-shaped map\nand set aggregates. It does not provide general RESP3 session or scalar\ntype support.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
          (hsPkgs."hask-redis-mux".components.sublibs.crc16 or (errorHandler.buildDepError "hask-redis-mux:crc16"))
          (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
          (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
          (hsPkgs."hask-redis-mux".components.sublibs.redis or (errorHandler.buildDepError "hask-redis-mux:redis"))
        ];
        buildable = true;
      };
      sublibs = {
        "resp" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."attoparsec" or (errorHandler.buildDepError "attoparsec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = true;
        };
        "client" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."crypton-x509-system" or (errorHandler.buildDepError "crypton-x509-system"))
            (hsPkgs."data-default-class" or (errorHandler.buildDepError "data-default-class"))
            (hsPkgs."dns" or (errorHandler.buildDepError "dns"))
            (hsPkgs."iproute" or (errorHandler.buildDepError "iproute"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          buildable = true;
        };
        "crc16" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          ];
          buildable = true;
        };
        "redis-command-client" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."attoparsec" or (errorHandler.buildDepError "attoparsec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "cluster" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."attoparsec" or (errorHandler.buildDepError "attoparsec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hask-redis-mux".components.sublibs.crc16 or (errorHandler.buildDepError "hask-redis-mux:crc16"))
            (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
            (hsPkgs."file-embed" or (errorHandler.buildDepError "file-embed"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "redis" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "internal" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
          ];
          buildable = true;
        };
      };
      tests = {
        "RespSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."attoparsec" or (errorHandler.buildDepError "attoparsec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "TLSConfigSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = true;
        };
        "ConnectionSetupSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
        "PublicApiSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis or (errorHandler.buildDepError "hask-redis-mux:redis"))
          ];
          buildable = true;
        };
        "ClusterSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "ClusterCommandSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "CommandGrammarSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
          ];
          buildable = true;
        };
        "MultiplexerSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "ConnectionPoolSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = true;
        };
        "ConnectionPoolBenchSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = true;
        };
        "StandaloneSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "FromRespSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "MultiplexPoolSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "NodeConnectionSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "EnvSpec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."hask-redis-mux".components.sublibs.redis-command-client or (errorHandler.buildDepError "hask-redis-mux:redis-command-client"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "ConnectionPoolBench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = true;
        };
        "SlotPoolBurstBench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
          ];
          buildable = true;
        };
        "MultiplexerBackpressureBench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.client or (errorHandler.buildDepError "hask-redis-mux:client"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
            (hsPkgs."hask-redis-mux".components.sublibs.resp or (errorHandler.buildDepError "hask-redis-mux:resp"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          ];
          buildable = true;
        };
        "GrammarProfile" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
          ];
          buildable = true;
        };
        "SmartProxyRoutingBench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hask-redis-mux".components.sublibs.cluster or (errorHandler.buildDepError "hask-redis-mux:cluster"))
          ];
          buildable = true;
        };
      };
    };
  }