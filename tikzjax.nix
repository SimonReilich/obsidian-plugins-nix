{
  lib,
  pkgs,
  ...
}:

pkgs.stdenv.mkDerivation rec {
  pname = "obsidian.plugins.tikzjax";
  version = "0.5.2";
  repo = "https://github.com/artisticat1/obsidian-tikzjax";

  mainJs = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/main.js";
    sha256 = "sha256-y64a1DYtRBc+VrpRLwHmXeH3zGmkv0czvFcRot4QH0E=";
  };

  manifest = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/manifest.json";
    sha256 = "sha256-Cfu7Ba7/wyvGU2XYUm/CIi7pcUF9zUr93rmJSYpeHeE=";
  };

  stylesCss = pkgs.fetchurl {
    url = "${repo}/releases/download/${version}/manifest.json";
    sha256 = "sha256-Cfu7Ba7/wyvGU2XYUm/CIi7pcUF9zUr93rmJSYpeHeE=";
  };

  phases = [ "installPhase" ];

  installPhase = ''
    mkdir -p $out
    cp $mainJs $out/main.js
    cp $manifest $out/manifest.json
    cp $stylesCss $out/styles.css
  '';
}
