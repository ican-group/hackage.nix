{
  "0.1.0.0" = {
    sha256 = "4a3a2e12f4bd7dc1657f30bceba2fd87419c3d6ba9d0103c813bb5f4d39d4bb2";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-conduit-0.1.0.0-r0-4f31961e9edcc47f07531584ced17072fd6f67dcc0ecfa5121fad2740dfcbcb5.nix;
        revNum = 0;
        sha256 = "4f31961e9edcc47f07531584ced17072fd6f67dcc0ecfa5121fad2740dfcbcb5";
      };
      r1 = {
        nix = import ../hackage/fast-xml-conduit-0.1.0.0-r1-3f55edcd92e22d42d69794723b655e7bf5de4e61f6d828491a3cea23b48f0e63.nix;
        revNum = 1;
        sha256 = "3f55edcd92e22d42d69794723b655e7bf5de4e61f6d828491a3cea23b48f0e63";
      };
      default = "r1";
    };
  };
}