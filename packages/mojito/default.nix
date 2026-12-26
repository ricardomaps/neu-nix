{
  lib,
  fetchFromSourcehut,
  stdenv,
  pixman,
  wayland,
  wayland-scanner,
  wayland-protocols,
  pkg-config,
  libdrm,
  neuwld,
  neuswc,
  fontconfig,
}:
stdenv.mkDerivation {
  pname = "mojito";
  version = "0.0";

  src = fetchFromSourcehut {
    owner = "~dlm";
    repo = "mojito";
    rev = "ca8b8012942f436f761f00b6b2ff0b51cc6acfd6";
    hash = "sha256-Jkiiub7NlBdVtfNtDhYR24pw8NJ1xPN+FH1IuqEb6uA=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = [
    pkg-config
    wayland-scanner
  ];

  buildInputs = [
    pixman
    wayland
    libdrm
    neuwld
    neuswc
    fontconfig
    wayland
    # wayland-scanner
    wayland-protocols
  ];

  makeFlags = [
    "PREFIX=$(out)"
  ];

  meta = {
    description = "A featherweight, lime-scented (and somewhat alcoholic) bar for Wayland";
    homepage = "https://git.sr.ht/~dlm/mojito";
    license = lib.licenses.isc;
  };
}
