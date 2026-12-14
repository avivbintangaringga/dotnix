{
  dotnix.dbeaver.homeManager = { pkgs, ... }: {
    # home.packages = with pkgs; [
    #   dbeaver-bin
    # ];
    multiverse.pins.dbeaver-bin = "26.2.5.2";
  };
}
