{
  "2.0" = {
    sha256 = "3c2fc9b52e2d0710c3646dda82fb884898ec78c1c6962c2e36ecb7fec4662bcc";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-codeguru-reviewer-2.0-r0-b7a9a7f2e883785fef9812aa267c0f5ba08d42abb4ec2a90c32449ecbc51bffd.nix;
        revNum = 0;
        sha256 = "b7a9a7f2e883785fef9812aa267c0f5ba08d42abb4ec2a90c32449ecbc51bffd";
      };
      r1 = {
        nix = import ../hackage/amazonka-codeguru-reviewer-2.0-r1-b16568e6a66f826c3029072da2d568611848671e19acdceb6566b5546015d53c.nix;
        revNum = 1;
        sha256 = "b16568e6a66f826c3029072da2d568611848671e19acdceb6566b5546015d53c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "56c016ef9122c0c9c424c4a96acf2f6e6a304d16a47c0fc87494d4ab319f52b3";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-codeguru-reviewer-2.1-r0-ebbc0f34728865f2b3956fdcb0d5bff970012e08dbc26ba9dec280053847085b.nix;
        revNum = 0;
        sha256 = "ebbc0f34728865f2b3956fdcb0d5bff970012e08dbc26ba9dec280053847085b";
      };
      default = "r0";
    };
  };
}