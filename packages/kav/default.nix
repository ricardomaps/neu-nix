{
  stdenv,
  fetchgit,
  fetchzip,
  lib,
  re2c,
  makeWrapper,
  qbe,
  binutils,
}:
stdenv.mkDerivation {
  pname = "kav";
  version = "0.0";
  src = fetchgit {
    url = "https://srcdump.net/shrub/kav.git";
    rev = "9ddab64";
    hash = "sha256-2Ab5r/iD0TQavo4y+vLpFHaVdhcx0GRFC2swkRDVbNw=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  nativeBuildInputs = [
    re2c
    makeWrapper
  ];

  makeFlags = [
    "PREFIX=$(out)"
  ];

  postInstall = ''
    wrapProgram $out/bin/kav \
      --set-default KAVPATH $out/lib/kav \
      --prefix PATH : ${lib.makeBinPath [ (qbe.overrideAttrs {
      version = "1.3";
      src = fetchzip {
        url = "https://c9x.me/compile/release/qbe-1.3.tar.xz";
        hash = "sha256-IzHO5GT81G7xwoDVhkvQlDwdQGm1ijpJ+dl+IH1P/1s=";
      };
      }) binutils ]}
  '';

  meta = {
    description = "A programming language!";
    homepage = "https://srcdump.net/shrub/kav";
    license = lib.licenses.unfree;
    mainProgram = "kav";
  };
}
