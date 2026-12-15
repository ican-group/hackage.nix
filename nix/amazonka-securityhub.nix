{
  "2.0" = {
    sha256 = "b8bcb8bb38cf6bd54528625a80babaf26ea4f78a380b75fe6f614c87c4cecedd";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-securityhub-2.0-r0-7f8f4c8abba9bd95ef085737be9e44aee6f5a384651b4a7f9788c120c0bb40ab.nix;
        revNum = 0;
        sha256 = "7f8f4c8abba9bd95ef085737be9e44aee6f5a384651b4a7f9788c120c0bb40ab";
      };
      r1 = {
        nix = import ../hackage/amazonka-securityhub-2.0-r1-7f9e8bfafee7c625a808e7e14214a160e92493adcb70d8e8472dbe8969c8d547.nix;
        revNum = 1;
        sha256 = "7f9e8bfafee7c625a808e7e14214a160e92493adcb70d8e8472dbe8969c8d547";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "fedd371f3d93f198edac4eba6db7f53b5b212ef247f524dd0f78be44e0953452";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-securityhub-2.1-r0-e3fb0e0984202702e436406a1b85c984bedbe2e6af5833221fc69f050ad464c0.nix;
        revNum = 0;
        sha256 = "e3fb0e0984202702e436406a1b85c984bedbe2e6af5833221fc69f050ad464c0";
      };
      default = "r0";
    };
  };
}