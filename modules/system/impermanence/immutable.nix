{ ... }:

{
  security.apparmor.policies."tetonix-immutable" = {
    enable = true;
    profile = ''
      #include <tunables/global>

      profile tetonix_immutable /{usr/,}bin/*sh, /run/current-system/sw/bin/* {
        #include <abstractions/base>
        #include <abstractions/nameservice>

        /** r,

        /var/** rwl,
        /home/** rwl,
        /tmp/** rwl,
        /run/user/** rwl,

        deny /etc/** w,
        deny /bin/** w,
        deny /usr/** w,
        deny /run/current-system/** w,
        deny /nix/var/nix/profiles/** w,

        /run/current-system/sw/bin/** ix,
        /{usr/,}bin/** ix,
      }
    '';
  };
}
