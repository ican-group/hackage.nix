{
  "2.0" = {
    sha256 = "63570761f36dd0cf43c818391288c6d3ae8d647b1deeee5b3d8f35d7baedf6a3";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kendra-2.0-r0-6f7f70830405371df6071a60d3c08c978ba0dde7a4e1d6f846d798b2f30287a7.nix;
        revNum = 0;
        sha256 = "6f7f70830405371df6071a60d3c08c978ba0dde7a4e1d6f846d798b2f30287a7";
      };
      r1 = {
        nix = import ../hackage/amazonka-kendra-2.0-r1-cf2c55b7069af09ff9b8214b397354b3f92af5a0a604f93fdebe813e2c5316fd.nix;
        revNum = 1;
        sha256 = "cf2c55b7069af09ff9b8214b397354b3f92af5a0a604f93fdebe813e2c5316fd";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "5bb8af8d0a46c8a030bc9d52f9e5002591730286631a0ac7eac9f85fefbc58db";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kendra-2.1-r0-63195f073577da639d582d46309969aedabe559696193db2c81a95495c905c20.nix;
        revNum = 0;
        sha256 = "63195f073577da639d582d46309969aedabe559696193db2c81a95495c905c20";
      };
      default = "r0";
    };
  };
}