{
  "2.0" = {
    sha256 = "26726b74e0a902be9477932e9b1f4846469e860b6f1d7f2e5a9b6ad4bc9ec432";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sso-admin-2.0-r0-fb719d76d5086eebdddad54016f8c2be5afea69a34f63dfbf2b6f30605cd75d0.nix;
        revNum = 0;
        sha256 = "fb719d76d5086eebdddad54016f8c2be5afea69a34f63dfbf2b6f30605cd75d0";
      };
      r1 = {
        nix = import ../hackage/amazonka-sso-admin-2.0-r1-ea96af9017013923f4bfdecef176d165ca076cc6624988ec483a82e9a37d2fd2.nix;
        revNum = 1;
        sha256 = "ea96af9017013923f4bfdecef176d165ca076cc6624988ec483a82e9a37d2fd2";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "6423e89c91c825fb10cd53b3f209082e9489a4d986c4ca1a2f6b0ddb7c392c3a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sso-admin-2.1-r0-bcf44b845fce7709e9533b82be70a1c74d0fefc4b43148d6f0418b99a5ca2f0b.nix;
        revNum = 0;
        sha256 = "bcf44b845fce7709e9533b82be70a1c74d0fefc4b43148d6f0418b99a5ca2f0b";
      };
      default = "r0";
    };
  };
}