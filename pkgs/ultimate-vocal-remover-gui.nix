{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchPypi,
  makeWrapper,
  python3,
  ffmpeg,
  rubberband,
  qt6,
}: let
  pythonEnv = python3.withPackages (ps: let
    spafe = ps.buildPythonPackage rec {
      pname = "spafe";
      version = "0.3.3";
      pyproject = true;
      src = fetchPypi {
        inherit pname version;
        hash = "sha256-/DA02NdKMDTezfkc9sgaB/TxNRjoTRpJUD2gJjuk52A=";
      };
      # The sdist omits the requirements file read by setup.py.
      postPatch = "echo numpy scipy typing-extensions > requirements.txt";
      build-system = [ps.setuptools];
      dependencies = with ps; [numpy scipy typing-extensions];
      pythonImportsCheck = ["spafe"];
    };

    diffq = ps.buildPythonPackage rec {
      pname = "diffq";
      version = "0.2.4";
      format = "setuptools";

      src = fetchPypi {
        inherit pname version;
        hash = "sha256-BJBkhh6XTr8A0LrauLMkx3UDc3FBntoxUJhbnUd7W9I=";
      };

      nativeBuildInputs = [ps.cython];

      propagatedBuildInputs = with ps; [
        numpy
        torch
      ];

      doCheck = false;
    };

    matchering = ps.buildPythonPackage rec {
      pname = "matchering";
      version = "2.0.6";
      format = "setuptools";

      src = fetchPypi {
        inherit pname version;
        hash = "sha256-aD9f92saLx6FLHkQjPzP2rS6+QE1epfThVW02l1cWiU=";
      };

      propagatedBuildInputs = with ps; [
        librosa
        matplotlib
        numpy
        scipy
        soundfile
        statsmodels
      ];

      doCheck = false;
    };

    onnx2pytorch = ps.buildPythonPackage rec {
      pname = "onnx2pytorch";
      version = "0.6.0";
      format = "setuptools";

      src = fetchPypi {
        inherit pname version;
        hash = "sha256-s4dioUJpROEnPoCKNhARNYiV2+fL2H8tdi4PBY6Yr6g=";
      };

      propagatedBuildInputs = with ps; [
        onnx
        torch
        torchvision
      ];

      doCheck = false;
    };
  in
    with ps; [
      beartype
      diffq
      einops
      julius
      librosa
      matchering
      ml-collections
      natsort
      numpy
      onnx
      onnx2pytorch
      onnxruntime
      packaging
      pyside6
      pyyaml
      resampy
      rotary-embedding-torch
      samplerate
      scipy
      soundfile
      soxr
      spafe
      torch
      torchaudio
      tqdm
    ]);
in
  stdenv.mkDerivation (finalAttrs: {
    pname = "ultimate-vocal-remover-gui";
    version = "6.0.3";

    src = fetchFromGitHub {
      owner = "Anjok07";
      repo = "ultimatevocalremovergui";
      tag = "v${finalAttrs.version}";
      hash = "sha256-eTSjVdq8dsPXTB7at/M/XgtBpmVdfWdFFDKXJS5jJEY=";
    };

    nativeBuildInputs = [makeWrapper qt6.wrapQtAppsHook];
    buildInputs = [qt6.qtbase] ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;

    dontWrapQtApps = true;
    dontConfigure = true;
    dontBuild = true;

    installPhase = ''
      runHook preInstall

      appdir="$out/share/ultimate-vocal-remover-gui"
      mkdir -p "$appdir" "$out/bin" "$out/share/applications" "$out/share/icons/hicolor/256x256/apps"
      cp -r uvr6 run_uvr6.py "$appdir"

      install -Dm644 uvr6/ui/resources/img/uvr_logo_256.png "$out/share/icons/hicolor/256x256/apps/ultimate-vocal-remover-gui.png"

      # Keep incompatible desktop style plugins out of the packaged Qt runtime.
      makeShellWrapper ${pythonEnv}/bin/python "$out/bin/ultimate-vocal-remover-gui" \
        --set QT_STYLE_OVERRIDE Fusion \
        "''${qtWrapperArgs[@]}" \
        --add-flags "$appdir/run_uvr6.py" \
        --prefix PATH : ${lib.makeBinPath [ffmpeg rubberband]} \
        --run 'export UVR_MODELS_DIR="''${UVR_MODELS_DIR:-''${XDG_DATA_HOME:-$HOME/.local/share}/ultimate-vocal-remover-gui/models}"'

      cat > "$out/share/applications/ultimate-vocal-remover-gui.desktop" <<EOF
      [Desktop Entry]
      Type=Application
      Name=Ultimate Vocal Remover
      Comment=Source separation GUI for removing vocals from audio files
      Exec=ultimate-vocal-remover-gui
      Icon=ultimate-vocal-remover-gui
      Categories=AudioVideo;Audio;
      Terminal=false
      EOF

      runHook postInstall
    '';

    meta = {
      description = "GUI for vocal removal and source separation using deep neural networks";
      homepage = "https://github.com/Anjok07/ultimatevocalremovergui";
      license = lib.licenses.mit;
      mainProgram = "ultimate-vocal-remover-gui";
      platforms = ["x86_64-linux" "aarch64-linux" "aarch64-darwin"];
    };
  })
