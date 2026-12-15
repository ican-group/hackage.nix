{
  "2.0" = {
    sha256 = "dc8f766e6985adb1e6529a62e18850665c464e141f334e859680bec0062e42b8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migrationhub-config-2.0-r0-342fb714f3051a9569d2984197709bfbc3d24534492433d843aa194a412241ed.nix;
        revNum = 0;
        sha256 = "342fb714f3051a9569d2984197709bfbc3d24534492433d843aa194a412241ed";
      };
      r1 = {
        nix = import ../hackage/amazonka-migrationhub-config-2.0-r1-436f1d28588e5a0ffaff34bd4b78b16f3af9f4b9ea724db7048c04a4b208041b.nix;
        revNum = 1;
        sha256 = "436f1d28588e5a0ffaff34bd4b78b16f3af9f4b9ea724db7048c04a4b208041b";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "62f5befdd5ca588269aac5ae142a897fd4d43106b8afec50822f3ef194b85784";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-migrationhub-config-2.1-r0-e210d70e6cf13620b8b31bc85fd9c906b12a6f08b5821e8a719d95513c3224fa.nix;
        revNum = 0;
        sha256 = "e210d70e6cf13620b8b31bc85fd9c906b12a6f08b5821e8a719d95513c3224fa";
      };
      default = "r0";
    };
  };
}