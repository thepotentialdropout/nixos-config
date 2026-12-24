{
  lib,
  stdenvNoCC, 
  fetchurl,
  ...}:
stdenvNoCC.mkDerivation {
  pname = "edid-gen";
  version = "v0.1";

  src = fetchurl {
    url = "blob:https://edid.build/3858c47e-bcd4-4d3b-8097-6832ac14e4c1";
    hash = "sha256-6saJ9t1KZeIkCwR6ePKSnJxSsba0XRmck8g8/JDuuBE=";
  };

  installPhase  = ''
    runHook preInstall

    mkdir -p $out/lib/firmware/edid

    cp $src $out/lib/firmware/edid 

    runHook postInstall
    '';
}
