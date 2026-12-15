{
  "2.0" = {
    sha256 = "6fb89dd82c28ff9deb5791f58f37bbb8a971e0ebb7ee023606ae9120fc233e49";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-scheduler-2.0-r0-64c7c40dbedd21d2fdfb271a52e7a86fe9cb407a00c8252c4c965b8629e2b669.nix;
        revNum = 0;
        sha256 = "64c7c40dbedd21d2fdfb271a52e7a86fe9cb407a00c8252c4c965b8629e2b669";
      };
      r1 = {
        nix = import ../hackage/amazonka-scheduler-2.0-r1-10db1eef995561c6b0e65abef4fa88cc3e01695d6a7aa3dcf89ec9c9aea0e0ac.nix;
        revNum = 1;
        sha256 = "10db1eef995561c6b0e65abef4fa88cc3e01695d6a7aa3dcf89ec9c9aea0e0ac";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "c69a3f0069d52e2bd3ca1eab1d74bc95003fceea49084af04d130fb3e0632df8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-scheduler-2.1-r0-c8bbbeb372935fb68471d4218e39af08927342664c1a3f6ad71d9c52708b5098.nix;
        revNum = 0;
        sha256 = "c8bbbeb372935fb68471d4218e39af08927342664c1a3f6ad71d9c52708b5098";
      };
      default = "r0";
    };
  };
}