{
  "2.0" = {
    sha256 = "536764124b473e0005b413a050fc2857cda939cb8df06140b0618b4089c17003";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-m2-2.0-r0-f4607f8ffe2deb5fdbda470f3ac158f9a4e535f1b6d43d76239fc3e1b364929e.nix;
        revNum = 0;
        sha256 = "f4607f8ffe2deb5fdbda470f3ac158f9a4e535f1b6d43d76239fc3e1b364929e";
      };
      r1 = {
        nix = import ../hackage/amazonka-m2-2.0-r1-4fbd8965f7a715f74be09514d0fbdbb2aa408e469d680661a7b8a59ee0791c57.nix;
        revNum = 1;
        sha256 = "4fbd8965f7a715f74be09514d0fbdbb2aa408e469d680661a7b8a59ee0791c57";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "517b5364e5d5c5e55f1fbc7938b9b0f1299779cfa3b15a409c590f748c346534";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-m2-2.1-r0-f07c98f3d5c7e06f86c7c936acf4e93ec2178d7c727ceeadefe05a7fb81ee6a2.nix;
        revNum = 0;
        sha256 = "f07c98f3d5c7e06f86c7c936acf4e93ec2178d7c727ceeadefe05a7fb81ee6a2";
      };
      default = "r0";
    };
  };
}