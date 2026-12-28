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
  "0.1.0.1" = {
    sha256 = "1d881a9b6735a40a8f6dd3433a264be85eac9a5089795c33353a1d684db55db0";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-conduit-0.1.0.1-r0-0cb2d1e856689634628fed517d6b4e0b132c9e3b6cc54dcd8d28dd43956f5a76.nix;
        revNum = 0;
        sha256 = "0cb2d1e856689634628fed517d6b4e0b132c9e3b6cc54dcd8d28dd43956f5a76";
      };
      default = "r0";
    };
  };
  "0.1.0.2" = {
    sha256 = "62559c2b05bfa855968aeb9a3d22d56169bd97479b5983a32ea96ba0d1e376e2";
    revisions = {
      r0 = {
        nix = import ../hackage/fast-xml-conduit-0.1.0.2-r0-9e594c55d91ed2da0914b7399f1ae8605e931f972e1f331dc892fc68a042b121.nix;
        revNum = 0;
        sha256 = "9e594c55d91ed2da0914b7399f1ae8605e931f972e1f331dc892fc68a042b121";
      };
      default = "r0";
    };
  };
}