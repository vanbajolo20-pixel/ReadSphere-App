# To learn more about how to use Nix to configure your environment
# see: https://firebase.google.com/docs/studio/customize-workspace
{ pkgs, ... }:
let
  # The following is a workaround to fix the issue of missing Android SDK licenses
  # It creates a new flutter package with the licenses pre-accepted
  android-sdk-licenses = pkgs.runCommand "android-sdk-licenses" { buildInputs = [ pkgs.unzip ]; } ''
    mkdir -p $out/licenses
    echo "8933bad161af4178b1185d1a37fbf41ea5269c55\n" > $out/licenses/android-sdk-license
    echo "d56f5187479451eabf01fb78af6df6dc433359f6\n" >> $out/licenses/android-sdk-license
    echo "24333f8a63b6825ea9c5514f83c272964DB5AB86\n" > $out/licenses/android-sdk-preview-license
  '';

  # The following creates a new flutter package that includes the android-sdk-licenses
  flutter-with-licenses = pkgs.flutter.override {
    android-sdk-license-fix = true;
    android-sdk-licenses-dir = android-sdk-licenses;
  };
in
{
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"
  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.jdk21
    pkgs.unzip
    flutter-with-licenses
  ];
  # Sets environment variables in the workspace
  env = {};
  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "Dart-Code.flutter"
      "Dart-Code.dart-code"
    ];
    workspace = {
      # Runs when a workspace is first created with this `dev.nix` file
      onCreate = { };
      # To run something each time the workspace is (re)started, use the `onStart` hook
    };
    # Enable previews and customize configuration
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["flutter" "run" "--machine" "-d" "web-server" "--web-hostname" "0.0.0.0" "--web-port" "$PORT"];
          manager = "flutter";
        };
        android = {
          command = ["flutter" "run" "--machine" "-d" "android" "-d" "localhost:5555"];
          manager = "flutter";
        };
      };
    };
  };
}
