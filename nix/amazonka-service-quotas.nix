{
  "2.0" = {
    sha256 = "546bf2b3b60f2ea53aef9138659d949528aafa413def340d816eaeed1ea02ea7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-service-quotas-2.0-r0-825b9fbcfd608b8ffe42ba5b0a280c17696e5349bf514456ce52624c144e78f8.nix;
        revNum = 0;
        sha256 = "825b9fbcfd608b8ffe42ba5b0a280c17696e5349bf514456ce52624c144e78f8";
      };
      r1 = {
        nix = import ../hackage/amazonka-service-quotas-2.0-r1-5390ec9ce03724bdb54e5fc142383b4e23de9d9885037461f736260d80e4a7d3.nix;
        revNum = 1;
        sha256 = "5390ec9ce03724bdb54e5fc142383b4e23de9d9885037461f736260d80e4a7d3";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "0a448fb07d9e666268e97cfbb6985167378abe7bc42acda34893e5b739261135";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-service-quotas-2.1-r0-f93c8309efd93cc2e608afee4f4c634eccbabef9eebb290c9356a7d3e6cf1832.nix;
        revNum = 0;
        sha256 = "f93c8309efd93cc2e608afee4f4c634eccbabef9eebb290c9356a7d3e6cf1832";
      };
      default = "r0";
    };
  };
}