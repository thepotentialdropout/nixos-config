# inspo: https://mattducharme.dev/posts/fake-linux-display/
{ pkgs,
  ...}:
{

  hardware = {
    display.outputs."DP-1" = {
      edid = "edid.bin";
      mode = "e";
    };
    firmware = [
    (pkgs.runCommandNoCC "fetch-edid" { } ''
      mkdir -p $out/lib/firmware/edid
      cp ${./edid.bin} $out/lib/firmware/edid/edid.bin
    '')
  ];
  };
}
