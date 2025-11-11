# To learn more about how to use Nix to configure your environment
# see: https://developers.google.com/idx/guides/customize-idx-env
{ pkgs, ... }: {
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"
  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.nodejs_20,
    pkgs.bun
  ];
  # Sets environment variables in the workspace
  env = {
    GEMINI_API_KEY = "AIzaSyCiBvmaGZaBFnTp_QdJ7ev9ZjutPlDOZvA";
  };
  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "google.gemini-cli-vscode-ide-companion"
    ];
    # Enable previews
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["bun" "run" "dev"];
          manager = "web";
          env = {
            PORT = "$PORT";
          };
        };
      };
    };
    # Workspace lifecycle hooks
    workspace = {
      # Runs when a workspace is first created
      onCreate = {
        npm-install = "cd PokeListings/PokeListings && bun install";
      };
      # Runs when the workspace is (re)started
      onStart = {
        # Start the backend server
        start-backend = "cd PokeListings/PokeListings && bun run dev:backend";
      };
    };
  };
}
