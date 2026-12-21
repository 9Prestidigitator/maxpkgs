{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "neural-amp-modeler-lv2";
  version = "v0.2.5";

  src = fetchFromGitHub {
    owner = "mikeoliphant";
    repo = "neural-amp-modeler-lv2";
    tag = finalAttrs.version;
    deepClone = true;
    fetchSubmodules = true;
    postFetch = "rm -rf $out/.git";
    hash = "sha256-ONyegcccDX04LiUXOhAruYFhoco9Ww4mY9Nn04SyBQk=";
  };

  postPatch = ''
    substituteInPlace resources/manifest.ttl.in --replace-fail \
      '@CMAKE_SHARED_MODULE_SUFFIX@' \
      '@CMAKE_SHARED_LIBRARY_SUFFIX@'
  '';

  nativeBuildInputs = [cmake];

  meta = {
    maintainers = [lib.maintainers.viraptor];
    description = "Neural Amp Modeler LV2 plugin implementation";
    homepage = finalAttrs.src.meta.homepage;
    license = [lib.licenses.gpl3];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
