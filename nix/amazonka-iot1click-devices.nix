{
  "2.0" = {
    sha256 = "038427b50f1aadd2a40bd8f2d19238d701b8f7f986c0d3118cd80dba28e89d92";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iot1click-devices-2.0-r0-e5644f49365989be3ae98745e4c518fd7ca0d041324959899dfdb9ef7d913cfa.nix;
        revNum = 0;
        sha256 = "e5644f49365989be3ae98745e4c518fd7ca0d041324959899dfdb9ef7d913cfa";
      };
      r1 = {
        nix = import ../hackage/amazonka-iot1click-devices-2.0-r1-c1898fa46f503be6b5b1e4de46e63c574a69402da8202ec34b36225371da243e.nix;
        revNum = 1;
        sha256 = "c1898fa46f503be6b5b1e4de46e63c574a69402da8202ec34b36225371da243e";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "f42e644260906aa159eb03b509f5f9aa1c4bf3e806059105de8e5e9dffc36de9";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iot1click-devices-2.1-r0-42ec6f6f8f3ecf3ef6ce84b42937a9fd1d43db0dc55f2ed229645a6782caeb44.nix;
        revNum = 0;
        sha256 = "42ec6f6f8f3ecf3ef6ce84b42937a9fd1d43db0dc55f2ed229645a6782caeb44";
      };
      default = "r0";
    };
  };
}