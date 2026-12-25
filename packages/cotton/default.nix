{
  stdenv,
  lib,
  fetchgit
}:
stdenv.mkDerivation {
  pname = "cotton";
  version = "0.1.2";
  src = fetchgit {
    url = "https://srcdump.net/soggy/cotton.git";
    rev = "d0f6afd";
    hash = "sha256-tUMvod+5pAguuXBeP20yIq15EgDn6khimp4ny+2UYfw=";
  };

  makeFlags = [
    "PREFIX=$(out)"
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp cotton $out/bin/cotton
    runHook postInstall
    
  '';

  strictDeps = true;
  __structuredAttrs = true;

  meta = {
    description = "Cotton is a tiny virtual computer that lives in your windows - it was written in C99 and has 64 KiB of memory and runs programs written in the cot programming language";
    license = lib.licenses.isc;
    homepage = "https://git.ouppyawa.xyz/0uppy/cotton/";
    mainProgram = "cotton";
  };
}
