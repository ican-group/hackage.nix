{
  "2.0" = {
    sha256 = "ae4cd098c43f0236b8bb9e3e6d426501aace308ffbc4c7c346868382f30733c8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotfleetwise-2.0-r0-c77f448ed5b224a990dee4be7daa679514015accc6ed14f0ee4201048ae030ac.nix;
        revNum = 0;
        sha256 = "c77f448ed5b224a990dee4be7daa679514015accc6ed14f0ee4201048ae030ac";
      };
      r1 = {
        nix = import ../hackage/amazonka-iotfleetwise-2.0-r1-a72592126a3acd8c54a9b79bd6bccba1f1d3065cb2d6e0ca7b88cc19093a690a.nix;
        revNum = 1;
        sha256 = "a72592126a3acd8c54a9b79bd6bccba1f1d3065cb2d6e0ca7b88cc19093a690a";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "33045473e19abdeb756d2aa30638ba9f93278ab0f3ae3e98915aa760a572c218";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotfleetwise-2.1-r0-e3264f40e6b7b374d9988e1129adc95f0457910b70dd2f28d78da8f79104961a.nix;
        revNum = 0;
        sha256 = "e3264f40e6b7b374d9988e1129adc95f0457910b70dd2f28d78da8f79104961a";
      };
      default = "r0";
    };
  };
}