{ pkgs, ... }: {
  # Use the stable-24.05 channel for Nix packages
  channel = "stable-24.05";

  # Install Node.js 20
  packages = [
    pkgs.nodejs_20
  ];

  # Workspace lifecycle hooks
  idx = {
    # VS Code extensions to install
    extensions = [
      "dbaeumer.vscode-eslint"
      "esbenp.prettier-vscode"
    ];

    workspace = {
      # Runs when a workspace is first created
      onCreate = {
        npm-install = "cd PokeListings/PokeListings && npm install";
      };

      # Runs every time the workspace is (re)started
      onStart = {
        # Start the backend server
        backend = "cd PokeListings/PokeListings && npm run dev:backend";
        # Start the frontend dev server
        frontend = "cd PokeListings/PokeListings && npm run dev";
      };
    };

    # Configure a web preview for your application
    previews = {
      enable = true;
      previews = {
        web = {
          # The command to start the web preview
          command = ["cd", "PokeListings/PokeListings", "&&", "npm", "run", "dev", "--", "--port", "$PORT"];
          # The web preview manager
          manager = "web";
        };
      };
    };
  };
}
