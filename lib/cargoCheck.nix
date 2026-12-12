{
  mkCargoDerivation,
}:

{
  cargoArtifacts,
  cargoExtraArgs ? "--locked",
  ...
}@origArgs:
let
  args = builtins.removeAttrs origArgs [
    "cargoExtraArgs"
  ];
in
mkCargoDerivation (
  args
  // {
    inherit cargoArtifacts;
    pnameSuffix = "-check";

    buildPhaseCargoCommand = "cargoWithProfile check ${cargoExtraArgs}";
  }
)
