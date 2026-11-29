{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "neural-amp-modeler-lv2";
  version = "v0.2.3";

  src = fetchFromGitHub {
    owner = "mikeoliphant";
    repo = "neural-amp-modeler-lv2";
    tag = finalAttrs.version;
    deepClone = true;
    fetchSubmodules = true;
    postFetch = "rm -rf $out/.git";
    hash = "sha256-40yrWYQDFItGmm6F3jHexjPrn4aLvKv2Dt4l7RMFJXo=";
  };

  postPatch = ''
    # source_group's named-group form does not accept a directory argument.
    substituteInPlace \
      deps/NeuralAudio/NeuralAudio/CMakeLists.txt \
      deps/NeuralAudio/NeuralAudioCAPI/CMakeLists.txt --replace-fail \
      ' ''${CMAKE_CURRENT_SOURCE_DIR} FILES' ' FILES'
    substituteInPlace src/CMakeLists.txt --replace-fail \
      'source_group(NAM ''${CMAKE_CURRENT_SOURCE_DIR} FILES' 'source_group(NAM FILES'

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
