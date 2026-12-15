{
  "2.0" = {
    sha256 = "3dc73f8f382693aa53d109bfb47c1d173496ba401018f44e5c086eb09c160265";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotevents-2.0-r0-5c907b1d50f010893d761a7eaa3e15f7158854413e78b93e26071417b14bb7cd.nix;
        revNum = 0;
        sha256 = "5c907b1d50f010893d761a7eaa3e15f7158854413e78b93e26071417b14bb7cd";
      };
      r1 = {
        nix = import ../hackage/amazonka-iotevents-2.0-r1-9075182f98172356d1077b3ce5b781157134c7103ff3dd143190c54b7be12402.nix;
        revNum = 1;
        sha256 = "9075182f98172356d1077b3ce5b781157134c7103ff3dd143190c54b7be12402";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "37cfe3e9d518117b9a84bd0cf43ce49f9d79c7a2f7e4ea76f09e970a6abae6d9";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotevents-2.1-r0-69ba78146cac38502fe34c85a60440ef2b5c5a2e037616fb3e3e169456101564.nix;
        revNum = 0;
        sha256 = "69ba78146cac38502fe34c85a60440ef2b5c5a2e037616fb3e3e169456101564";
      };
      default = "r0";
    };
  };
}