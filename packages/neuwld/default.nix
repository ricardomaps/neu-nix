{
  lib,
  meson,
  pkg-config,
  wayland-scanner,
  doxygen,
  ninja,
  fontconfig,
  pixman,
  freetype,
  libdrm,
  wayland,
  stdenv,
  fetchgit,
  drmSupport ? true,
  waylandSupport ? true,
  documentationSupport ? false,
}:
stdenv.mkDerivation {
  pname = "neuwld";
  version = "0.0";

  src = fetchgit {
    url = "https://srcdump.net/shrub/neuwld.git";
    rev = "712fa71";
    hash = "sha256-f2g7zGd81Ld8zNClNCIt901gvq78hBxpCRvFOJmCRts=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ]
  ++ lib.optional (waylandSupport && drmSupport) wayland-scanner
  ++ lib.optional documentationSupport doxygen;

  buildInputs = [
    fontconfig
    pixman
    freetype
  ]
  ++ lib.optional drmSupport libdrm
  ++ lib.optional waylandSupport wayland;

  mesonAutoFeatures = "auto";

  mesonFlags = [
    (lib.mesonEnable "wayland" waylandSupport)
    (lib.mesonEnable "drm" drmSupport)
    (lib.mesonEnable "doxygen" documentationSupport)
  ];

  meta = {
    description = "Drawing library that targets Wayland";
    platforms = lib.platforms.unix;
    homepage = "https://srcdump.net/shrub/neuwld";
    license = lib.licenses.mit;
  };
}
