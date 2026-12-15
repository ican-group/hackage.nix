{
  "2.0" = {
    sha256 = "92a3a7db5bfde0d204bf4197f8715a80b7dcb06f3c96786a3fbdc5ed2445dd97";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-apigatewaymanagementapi-2.0-r0-84a616519bac3f80010b708c18799122f98a6d9b9d919e0f63e76b5335d0af60.nix;
        revNum = 0;
        sha256 = "84a616519bac3f80010b708c18799122f98a6d9b9d919e0f63e76b5335d0af60";
      };
      r1 = {
        nix = import ../hackage/amazonka-apigatewaymanagementapi-2.0-r1-b5f6b2408458a57be3d7aa90412fd49293d73d245ccd6f736615027d649c2f74.nix;
        revNum = 1;
        sha256 = "b5f6b2408458a57be3d7aa90412fd49293d73d245ccd6f736615027d649c2f74";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "efd863911532745fe3a34ab3f7209eb0da5025c9030af081bf13204bc01d4924";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-apigatewaymanagementapi-2.1-r0-12a164323104d77f964cc1d2603d4f9a464128bbdd032349ee56a6eefa6fa273.nix;
        revNum = 0;
        sha256 = "12a164323104d77f964cc1d2603d4f9a464128bbdd032349ee56a6eefa6fa273";
      };
      default = "r0";
    };
  };
}