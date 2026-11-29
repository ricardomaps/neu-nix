{
  lib,
  meson,
  pkg-config,
  wayland-scanner,
  libdrm,
  neuwld,
  wayland,
  xwayland,
  wayland-protocols,
  pixman,
  udev,
  ninja,
  fontconfig,
  libxkbcommon,
  libinput,
  libxcb,
  libxcb-wm,
  stdenv,
  fetchgit,
  patches ? [ ],
  xwaylandSupport ? true,
  videoBackend ? "drm",
}:

assert lib.assertOneOf "videoBackend" videoBackend [
  "drm"
  "fb"
];
assert lib.assertMsg (
  xwaylandSupport -> videoBackend == "drm"
) "Xwayland requires the DRM video backend";

stdenv.mkDerivation {
  pname = "neuswc";
  version = "0.0";

  src = fetchgit {
    url = "https://srcdump.net/shrub/neuswc.git";
    rev = "0a80f1f8a1a0792c61eb74f42933ff09b95e7215";
    hash = "sha256-oiFeggDxg4eKqvPnWiD2SghB4uPSb6J77XtMFMcGaqw=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    wayland-scanner
  ];

  buildInputs = [
    (neuwld.override { drmSupport = videoBackend == "drm"; })
    wayland
    pixman
    libxkbcommon
    fontconfig
    wayland-protocols
  ]
  ++ lib.optionals xwaylandSupport [
    xwayland
    libxcb
    libxcb-wm
  ]
  # the oasislinux libinput fork is the only way to build with libinput but without udev
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    libinput
    udev
  ]
  ++ lib.optional (videoBackend == "drm") libdrm;

  postPatch = lib.optionalString xwaylandSupport ''
    substituteInPlace libswc/xserver.c \
      --replace-fail 'execlp("Xwayland",' 'execlp("${lib.getExe xwayland}",'
  '';

  mesonAutoFeatures = "auto";

  mesonFlags = [
    (lib.mesonEnable "xwayland" xwaylandSupport)
    (lib.mesonOption "video" videoBackend)
  ];

  inherit patches;

  meta = {
    description = "Fork of swc created by wayland.fyi.";
    homepage = "https://srcdump.net/shrub/neuswc";
    platforms = lib.platforms.unix;
    license = lib.licenses.mit;
    mainProgram = "swc-launch";
  };
}
