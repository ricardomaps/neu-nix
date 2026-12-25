{ lib
, stdenv
, fetchFromSourcehut
, makeWrapper
, qbe
}:

stdenv.mkDerivation {
  pname = "cproc";
  version = "unstable-2026-12-10"; # set to the date of the commit you pin

  src = fetchFromSourcehut {
    owner = "~mcf";
    repo = "cproc";
    rev = "d1c53ddf56571573a7025324c8dd5c6d547a4d1f";
    hash = "";
  };

  strictDeps = true;
  nativeBuildInputs = [ makeWrapper ];

  # configurePhase = ''
  #   runHook preConfigure
  #   ./configure --prefix=$out
  #   runHook postConfigure
  # '';

  doCheck = true;

  postInstall = ''
    wrapProgram $out/bin/cproc \
      --prefix PATH : ${lib.makeBinPath [ qbe stdenv.cc ]}
  '';

  meta = with lib; {
    description = "C11 compiler front end for QBE";
    homepage = "https://sr.ht/~mcf/cproc/";
    license = licenses.isc;
    platforms = platforms.unix;
    mainProgram = "cproc";
  };
}
