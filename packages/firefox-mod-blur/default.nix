{ pkgs, lib, ... }:

pkgs.fetchFromGitHub {
  owner = "datguypiko";
  repo = "Firefox-Mod-Blur";
  rev = "3125887b0af715597586e71040600c30ec4c42e6";
  sha256 = "sha256-wAesB3IVsNUHsVv36rEATUQ30ue442YI3zZl4diatIw=";
  name = "firefox-mod-blur";
}
