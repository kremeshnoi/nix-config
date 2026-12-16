{ rustPlatform, fetchFromGitHub, shared }:

let
  version = (builtins.fromTOML (builtins.readFile "${shared}/herdr/versions.toml")).helix-sessions;
  src = fetchFromGitHub {
    owner = "kremeshnoi";
    repo = "herdr-helix-sessions";
    rev = "v${version}";
    hash = "sha256-wK2x8WSPmST20EeOf0iwwRaMQd/P9SG3cQODxC3lA5g=";
  };
in
rustPlatform.buildRustPackage {
  pname = "herdr-helix-sessions";
  inherit version src;
  cargoHash = "sha256-nJuc1elaijXvd0bTK0ndyT1MMn59szegZfa8rc8OasI=";
  postInstall = ''
    root=$out/share/herdr-helix-sessions
    install -Dm644 herdr-plugin.toml $root/herdr-plugin.toml
    mkdir -p $root/target/release
    ln -s $out/bin/herdr-helix-sessions $root/target/release/herdr-helix-sessions
  '';
}
