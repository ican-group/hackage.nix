{
  "0.1.0" = {
    sha256 = "62982a4f41094a261d368c4ae9d6b56b88e1835deafc22e306765eb64a24fbf3";
    revisions = {
      r0 = {
        nix = import ../hackage/antelude-0.1.0-r0-d72db1811f2643dfbb80988924441eafc45a17692e9035e11d731e2cf57594a1.nix;
        revNum = 0;
        sha256 = "d72db1811f2643dfbb80988924441eafc45a17692e9035e11d731e2cf57594a1";
      };
      default = "r0";
    };
  };
  "0.2.0" = {
    sha256 = "9c866cca4e8e3f12f403cd7a448ca709ea91d4f1d2d7817dbf251f8de172c47a";
    revisions = {
      r0 = {
        nix = import ../hackage/antelude-0.2.0-r0-4e115055782d808789e7837dc09e85030b1c0023b77b0888e94d217d2b714562.nix;
        revNum = 0;
        sha256 = "4e115055782d808789e7837dc09e85030b1c0023b77b0888e94d217d2b714562";
      };
      default = "r0";
    };
  };
}