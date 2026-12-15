{
  "2.0" = {
    sha256 = "e354cb32ffcdd52ee6d4085788921de3cd9b68b40da4330788f9972728726e95";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iot1click-projects-2.0-r0-3f42423378d7e5826b6e71d4afee51e455e1a8cb7238d7784c15d474382e9869.nix;
        revNum = 0;
        sha256 = "3f42423378d7e5826b6e71d4afee51e455e1a8cb7238d7784c15d474382e9869";
      };
      r1 = {
        nix = import ../hackage/amazonka-iot1click-projects-2.0-r1-6ab623db4107c4da3bc77875966e9ab074b2562d568aef349b29ca4e33c4b019.nix;
        revNum = 1;
        sha256 = "6ab623db4107c4da3bc77875966e9ab074b2562d568aef349b29ca4e33c4b019";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "cafdf553c5df7111c354ff1f572aa5fb620532ede5dc494dfd3365d4b9b1c590";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iot1click-projects-2.1-r0-6ef24bc97d453f0ae2a35035db7573a4adf46f61de181f22cfa2e98634f9e462.nix;
        revNum = 0;
        sha256 = "6ef24bc97d453f0ae2a35035db7573a4adf46f61de181f22cfa2e98634f9e462";
      };
      default = "r0";
    };
  };
}