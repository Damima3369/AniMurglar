{
  appimageTools,
  fetchurl,
  symlinkJoin,
  makeWrapper,
  makeDesktopItem,
  stdenv,
  coreutils,
  libGL,
  mesa,
  libdrm,
  alsa-lib,
  libpulseaudio,
  pipewire,
  gtk3,
  dbus,
  libxkbcommon,
  libx11,
  libxext,
  libxrender,
  libxtst,
  libxi,
  libxrandr,
  libxcursor,
}:

let
  pname = "animurglar";
  version = "2.1"; # UPDATE_VERSION

  sources = {
    x86_64-linux = {
      url = "https://github.com/badmannersteam/AniMurglar/releases/download/v2.1/AniMurglar-2.1-linux-x86_64.appimage"; # UPDATE_URL_X86
      hash = "sha256-clQOn6cbCqKVIbKUAQhFiEiB4e/uscg3RASjr5zcX6I="; # UPDATE_HASH_X86
    };
  };

  system = stdenv.hostPlatform.system;
  selectedSource =
    sources.${system} or (throw "Архитектура ${system} не поддерживается этим пакетом");

  src = fetchurl {
    url = selectedSource.url;
    hash = selectedSource.hash;
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };

  desktopItem = makeDesktopItem {
    name = pname;
    exec = pname;
    icon = pname;
    comment = "Anime downloader";
    desktopName = "AniMurglar";
    categories = [ "Video" ];
    startupWMClass = "AniMurglar";
  };

  appimage = appimageTools.wrapType2 {
    inherit pname version src;
    extraPkgs = _: [
      libGL
      mesa
      libdrm
      alsa-lib
      libpulseaudio
      pipewire
      gtk3
      dbus
      libxkbcommon
      libx11
      libxext
      libxrender
      libxtst
      libxi
      libxrandr
      libxcursor
    ];
  };
in
symlinkJoin {
  name = "${pname}-${version}";
  paths = [ appimage ];

  nativeBuildInputs = [ makeWrapper ];

  postBuild = ''
    wrapProgram $out/bin/${pname} \
      --run 'DATA_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/AniMurglar"; ${coreutils}/bin/mkdir -p "$DATA_DIR"; export APPIMAGE="''${APPIMAGE:-$DATA_DIR/AniMurglar.appimage}"'

    mkdir -p $out/share/applications
    cp ${desktopItem}/share/applications/* $out/share/applications/

    mkdir -p $out/share/icons/hicolor/256x256/apps
    cp -L ${appimageContents}/icon.png $out/share/icons/hicolor/256x256/apps/${pname}.png
  '';

  meta = {
    description = "AniMurglar — anime downloader";
    homepage = "https://github.com/badmannersteam/AniMurglar";
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
