{
  "2.0" = {
    sha256 = "890e9d36d68644b534cd0d3c7167e01fe04dd8991887ad61f112eae79fc56542";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kafkaconnect-2.0-r0-c6045f98126d206bfd9ec64c9c94858e46e9f345557a5ab2ae4a8fbd5dbbb7b6.nix;
        revNum = 0;
        sha256 = "c6045f98126d206bfd9ec64c9c94858e46e9f345557a5ab2ae4a8fbd5dbbb7b6";
      };
      r1 = {
        nix = import ../hackage/amazonka-kafkaconnect-2.0-r1-e2b67eca9a6ce0837496e4b37a7b3c1ac537d5ae77bc826548ab3abd5b3a757a.nix;
        revNum = 1;
        sha256 = "e2b67eca9a6ce0837496e4b37a7b3c1ac537d5ae77bc826548ab3abd5b3a757a";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "ea1d89b4d6f4a9501e15ee681d5eaf599ffb819401024eb27b131d7cf233668a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-kafkaconnect-2.1-r0-a16eac67296265c303bcb04671492d7933d7cd800caa55bb43f25ef85926d648.nix;
        revNum = 0;
        sha256 = "a16eac67296265c303bcb04671492d7933d7cd800caa55bb43f25ef85926d648";
      };
      default = "r0";
    };
  };
}