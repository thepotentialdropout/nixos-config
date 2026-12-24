{ pkgs,
  ...}:
{
  boot.kernelParams = [
    "drm.edid_firmware=DP-1:edid/edid.bin"
    "video=DP-1:D"
  ];

  hardware.firmware = [
    (pkgs.runCommandNoCC "fetch-edid" { } ''
      mkdir -p $out/lib/firmware/edid
      cp ${./edid.bin} $out/lib/firmware/edid/edid.bin
    '')
  ];
}
