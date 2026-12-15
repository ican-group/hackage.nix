{
  "2.0" = {
    sha256 = "92b44f8bd39c655da0ebb0f7424b7bb8c04474e7340f77bc556368499b9a2dd5";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connect-contact-lens-2.0-r0-9d81aa0de9d71b4cf6972f86fb611302e7e5858e1777f1d1a7a8d8a82a60e561.nix;
        revNum = 0;
        sha256 = "9d81aa0de9d71b4cf6972f86fb611302e7e5858e1777f1d1a7a8d8a82a60e561";
      };
      r1 = {
        nix = import ../hackage/amazonka-connect-contact-lens-2.0-r1-9e82d58e55acd5ab4f4467a19cb5835c54d51043ef8dec669fd483b0f02bbc8e.nix;
        revNum = 1;
        sha256 = "9e82d58e55acd5ab4f4467a19cb5835c54d51043ef8dec669fd483b0f02bbc8e";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "83a9cfb8af40ce06f630ea81af03f5fac333edb75fcbc75c5d9bc78f5d46a753";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connect-contact-lens-2.1-r0-0d6680f6f102129903199d8a07c2dae42fe235a565c32df85b8b6506f8dfdcda.nix;
        revNum = 0;
        sha256 = "0d6680f6f102129903199d8a07c2dae42fe235a565c32df85b8b6506f8dfdcda";
      };
      default = "r0";
    };
  };
}