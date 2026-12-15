{
  "2.0" = {
    sha256 = "19d3e32c2cb57f64ff949725c12e840b907319f56f0f143e597cc71a13b623b7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appmesh-2.0-r0-e5d8fbef6daf2dcd0efe0aaae0cc329d1b3d479c8249d153df9207b3b1701659.nix;
        revNum = 0;
        sha256 = "e5d8fbef6daf2dcd0efe0aaae0cc329d1b3d479c8249d153df9207b3b1701659";
      };
      r1 = {
        nix = import ../hackage/amazonka-appmesh-2.0-r1-3f7efecf02d195ede1a7b3bff66589fe2a9a23494afa5ba55c4667600e0721fb.nix;
        revNum = 1;
        sha256 = "3f7efecf02d195ede1a7b3bff66589fe2a9a23494afa5ba55c4667600e0721fb";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "aaf5f15fa814e272c0781957332f00ba54664de66c54071e370913a3fab36ab7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appmesh-2.1-r0-e4a05d2d1f0aeb38cd2114a8ebee405f23ee708b59c92997d9e260afbfcf09a2.nix;
        revNum = 0;
        sha256 = "e4a05d2d1f0aeb38cd2114a8ebee405f23ee708b59c92997d9e260afbfcf09a2";
      };
      default = "r0";
    };
  };
}