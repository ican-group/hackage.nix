{
  "0.1.0.0" = {
    sha256 = "5afaf652d9fdf69831f6c9ba45e579044671cf1d38e7723d6c74c7b685ab3976";
    revisions = {
      r0 = {
        nix = import ../hackage/sec-edgar-client-0.1.0.0-r0-3de707a123e699a3be1732236c4b572f7a4d0fe025270c76da5068d577bca416.nix;
        revNum = 0;
        sha256 = "3de707a123e699a3be1732236c4b572f7a4d0fe025270c76da5068d577bca416";
      };
      default = "r0";
    };
  };
  "0.1.1.0" = {
    sha256 = "dce89d44bb17d4bd31f5f363b5f3eff046761d6b36336fe773fe965abc1fc58c";
    revisions = {
      r0 = {
        nix = import ../hackage/sec-edgar-client-0.1.1.0-r0-026fd54b9e1f075c79343505180c45ddbf5f06206867617529f8973cc193af4f.nix;
        revNum = 0;
        sha256 = "026fd54b9e1f075c79343505180c45ddbf5f06206867617529f8973cc193af4f";
      };
      default = "r0";
    };
  };
}