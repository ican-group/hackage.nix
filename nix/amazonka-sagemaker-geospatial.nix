{
  "2.0" = {
    sha256 = "f81fe29e84e79cf869d71589afdfdbcd98a4e927c867ce427e56d492c08d093c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sagemaker-geospatial-2.0-r0-7eed1e64d0e38a63d63479ede482fd1a306ad79f57e6000a0a349e40098ce700.nix;
        revNum = 0;
        sha256 = "7eed1e64d0e38a63d63479ede482fd1a306ad79f57e6000a0a349e40098ce700";
      };
      r1 = {
        nix = import ../hackage/amazonka-sagemaker-geospatial-2.0-r1-63c7de1eecbc206e6a839042ab1e72141bee14b2e10280a8c6776e04e52bdb20.nix;
        revNum = 1;
        sha256 = "63c7de1eecbc206e6a839042ab1e72141bee14b2e10280a8c6776e04e52bdb20";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "a82c918e5c964c4bfde7e8edbc3c628f12a265a66664fc0a217b314054140fe9";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-sagemaker-geospatial-2.1-r0-6dca55d1841e844a9e7c25a12821a2df2514d8137b5b6203e9fe532d5d5e7af5.nix;
        revNum = 0;
        sha256 = "6dca55d1841e844a9e7c25a12821a2df2514d8137b5b6203e9fe532d5d5e7af5";
      };
      default = "r0";
    };
  };
}