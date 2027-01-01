{
  lib,
  pkgs,
  ...
}:

pkgs.stdenv.mkDerivation rec {
  pname = "obsidian.plugins.tikzjax-next";
  version = "0.4.0";
  repo = "https://github.com/jackvinati/tikzjax-next";

  mainJs = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/main.js";
    sha256 = "sha256-fnaQh5LNiB255T+bSxUyN94wIzs2Z6SuG3f4ZObvDFk=";
  };

  manifest = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/manifest.json";
    sha256 = "sha256-+D3FuALuro387ccoELzleT6N9K3AmKbp4Y0zDP09gNk=";
  };

  stylesCss = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/manifest.json";
    sha256 = "sha256-+D3FuALuro387ccoELzleT6N9K3AmKbp4Y0zDP09gNk=";
  };

  phases = [ "installPhase" ];

  installPhase = ''
    mkdir -p $out
    cp $mainJs $out/main.js
    cp $manifest $out/manifest.json
    cp $stylesCss $out/styles.css
  '';
}
