{
  description = "Infrastructure as code with OpenTofu";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/fe13242281a67641c0102cdb1087f0ebe586c7df";
    flake-utils.url = "github:numtide/flake-utils/b7a79d3fea1e214f6d668d521cecec0c01e26544";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            # Infrastructure as Code
            opentofu

            # Cloudflare CLI tools
            cf-terraforming # Import existing Cloudflare resources to Terraform
            flarectl # CLI for Cloudflare account management
            cloudflare-cli # Node-based CLI for Cloudflare

            sops

            # Formatting tools
            treefmt
            nixfmt
            prettier
            terraform-docs

            # Version control
            git
            gh
          ];
        };
      }
    );
}
