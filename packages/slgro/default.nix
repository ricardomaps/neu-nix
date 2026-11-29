{
  lib,
  meson,
  ninja,
  stdenv,
  fetchgit,
  pkg-config,
  pixman,
  wayland,
  neuswc,
  neuwld,
  libxcb,
  libxcb-wm,
  udev,
  libdrm,
  libinput,
  libxkbcommon,
  fontconfig,
  luajit,
}:
stdenv.mkDerivation {
  pname = "slgro";
  version = "1.4";
  src = fetchgit {
    url = "https://srcdump.net/soggy/slgro.git";
    rev = "8a9a955";
    hash = "sha256-uWmtZ24OjWHDBlcicmKi8DxBLrqz9yUahinpX+lMxXs=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ];

  buildInputs = [
    pixman
    wayland
    neuswc
    neuwld
    libxcb
    libxcb-wm
    udev
    libdrm
    libinput
    libxkbcommon
    fontconfig
    luajit
  ];

  postPatch = ''
    sed -i "/install_data('source\/config.lua'/,/)/d" meson.build
  '';

  meta = {
    description = "slgro is a floating (with keyboard-driven window movement, resizing and added centering and snapping) window manager for swc configurable using lua";
    homepage = "https://git.ouppyawa.xyz/0uppy/slgro";
    license = lib.licenses.isc;
    mainProgram = "slgro";
  };
}
