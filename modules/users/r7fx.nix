{
  den,
  dotnix,
  ...
}:
{
  den = {
    aspects.r7fx = {
      includes =
        (with den.batteries; [
          define-user
          primary-user
        ])
        ++ (with dotnix; [
          base

          bitchord
          limusic
          youtube
          libredb
          localsend
          valent
          anydesk
          nautilus
          luciole
          winbox
          cloudflare-warp
          pangolin
          nix-index
          nixpkgs-multiverse
          snappy-switcher
          flatpak
          zsh
          nv-switch
          desktop
          browsers
          direnv
          code-editors.minimal
          code-editors.ide
          downloaders
          image-editors
          gaming
          craftapps
          office
          media-player
          tools

          docker
          kvm
          waydroid
          guesthouse
          # droidloom

          cliphist
          playerctld

          ai

          programming

          discord
          ferdium
          spotify
          telegram
          zoom

          kitty
          obs-studio

          bruno
          dbeaver
        ]);

      nixos = { user, ... }: {
        users.users.${user.userName}.initialPassword = "123";
      };
    };
    homes.x86_64-linux.r7fx = {
      flakePath = "/home/r7fx/dotnix";
      fullName = "R7FX";
      git = {
        email = "avivbintangaringga90@gmail.com";
        userName = "avivbintangaringga";
      };
    };
  };
}
