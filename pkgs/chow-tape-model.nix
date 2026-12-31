{
  alsa-lib,
  at-spi2-core,
  cmake,
  curl,
  dbus,
  libepoxy,
  fetchFromGitHub,
  libglut,
  freetype,
  gtk3,
  lib,
  libGL,
  libxcursor,
  libxdmcp,
  libxext,
  libxinerama,
  libxrandr,
  libxtst,
  libdatrie,
  libjack2,
  libpsl,
  libselinux,
  libsepol,
  libsysprof-capture,
  libthai,
  libuuid,
  libxkbcommon,
  lv2,
  pcre2,
  pkg-config,
  python3,
  sqlite,
  stdenv,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "chow-tape-model";
  version = "2.11.4";

  src = fetchFromGitHub {
    owner = "jatinchowdhury18";
    repo = "AnalogTapeModel";
    tag = "v${finalAttrs.version}";
    hash = "sha256-WriHi68Y6hAsrwE+74JtVlAKUR9lfTczj6UK9h2FOGM=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    pkg-config
    cmake
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    alsa-lib
    at-spi2-core
    curl
    dbus
    libepoxy
    libglut
    freetype
    gtk3
    libGL
    libxcursor
    libxdmcp
    libxext
    libxinerama
    libxrandr
    libxtst
    libdatrie
    libjack2
    libpsl
    libselinux
    libsepol
    libsysprof-capture
    libthai
    libuuid
    libxkbcommon
    lv2
    pcre2
    python3
    sqlite
  ];

  cmakeFlags =
    lib.optionals stdenv.hostPlatform.isLinux [
      "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
      "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
      "-DCMAKE_NM=${stdenv.cc.cc}/bin/gcc-nm"
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
    ];

  cmakeBuildType = "Release";

  postPatch =
    (lib.optionalString stdenv.hostPlatform.isDarwin
      (import ../lib/patches/juce-audio-plugin-instance.nix "Plugin/modules/JUCE"))
    + ''
      sed -i '/namespace juce/i #include <utility>' Plugin/modules/JUCE/modules/juce_gui_basics/windows/juce_ComponentPeer.h

      cd Plugin
      substituteInPlace modules/RTNeural/CMakeLists.txt --replace-fail \
        'cmake_minimum_required(VERSION 3.1)' \
        'cmake_minimum_required(VERSION 4.0)'

      substituteInPlace modules/JUCE/extras/Build/CMake/JUCEUtils.cmake --replace-fail \
        'find_program(JUCE_XCRUN xcrun)' \
        'set(JUCE_XCRUN "")'
    '';

  installPhase =
    if stdenv.hostPlatform.isDarwin
    then ''
      runHook preInstall

      artefacts=CHOWTapeModel_artefacts/${finalAttrs.cmakeBuildType}
      mkdir -p \
        "$out/Applications" \
        "$out/Library/Audio/Plug-Ins/CLAP" \
        "$out/Library/Audio/Plug-Ins/Components" \
        "$out/Library/Audio/Plug-Ins/VST3" \
        "$out/share/doc/CHOWTapeModel"
      cp -R "$artefacts/Standalone/CHOWTapeModel.app" "$out/Applications/"
      cp -R "$artefacts/AU/CHOWTapeModel.component" "$out/Library/Audio/Plug-Ins/Components/"
      cp -R "$artefacts/VST3/CHOWTapeModel.vst3" "$out/Library/Audio/Plug-Ins/VST3/"
      cp -R "$artefacts/CLAP/CHOWTapeModel.clap" "$out/Library/Audio/Plug-Ins/CLAP/"
      cp ../../Manual/ChowTapeManual.pdf "$out/share/doc/CHOWTapeModel/"

      runHook postInstall
    ''
    else ''
      runHook preInstall

      mkdir -p $out/lib/lv2 $out/lib/vst3 $out/lib/clap $out/bin $out/share/doc/CHOWTapeModel
      cd CHOWTapeModel_artefacts/${finalAttrs.cmakeBuildType}
      cp -r LV2/CHOWTapeModel.lv2 $out/lib/lv2
      cp -r VST3/CHOWTapeModel.vst3 $out/lib/vst3
      cp -r CLAP/CHOWTapeModel.clap $out/lib/clap
      cp Standalone/CHOWTapeModel $out/bin
      cp ../../../../Manual/ChowTapeManual.pdf $out/share/doc/CHOWTapeModel/

      runHook postInstall
    '';

  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString [
    "-lX11"
    "-lXext"
    "-lXcursor"
    "-lXinerama"
    "-lXrandr"
  ]);

  meta = {
    homepage = "https://github.com/jatinchowdhury18/AnalogTapeModel";
    description = "Physical modelling signal processing for analog tape recording";
    license = with lib.licenses; [gpl3Only];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    mainProgram = "CHOWTapeModel";
  };
})
