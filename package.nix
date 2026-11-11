{
  lib,

  rustPlatform,
  makeWrapper,
  wakatime-cli,
}:

let
  inherit (lib) makeBinPath;

  src = ./.;
  cargoTOML = lib.importTOML "${src}/Cargo.toml";
in
rustPlatform.buildRustPackage {
  pname = cargoTOML.package.name;
  version = cargoTOML.package.version;

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
  };

  nativeBuildInputs = [
    makeWrapper
  ];
  buildInputs = [ ];

  postFixup = ''
    wrapProgram $out/bin/wakatime-ls \
      --suffix PATH : ${makeBinPath [ wakatime-cli ]}
  '';

  meta = {
    inherit (cargoTOML.package) description homepage license;
    maintainers = [ "mrnossiom" ];
    mainProgram = "wakatime-ls";
  };
}
