{ ...
  }:
{
  virtualisation.libvirtd = {
    enable = true;
  };
  users.user.user.extraGroups = [ "libvirtd" ] ;

}
