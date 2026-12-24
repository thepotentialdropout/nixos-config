{ pkgs,
  ...}:
{
  boot.kernelParams = [
    "drm.edid_firmware=DP-1:edid/edid.bin"
    "video=DP-1:D"
  ];

  hardware.firmware = [
    (pkgs.runCommandNoCC "fetch-edid" { buildInputs = [ pkgs.curl ];} ''
      mkdir -p $out/lib/firmware/edid
      curl -L -o $out/lib/firmware/edid/edid.bin https://edid.build/3858c47e-bcd4-4d3b-8097-6832ac14e4c1
    '')
  ];
}
