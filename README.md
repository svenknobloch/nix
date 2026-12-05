# macOS Nix Configuration (`nix-darwin` + Home Manager)

Shared declarative macOS configuration managed via Nix Flakes, `nix-darwin`, and Home Manager.

## Layout

```text
.
├── flake.nix                  # Flake inputs and darwinConfigurations per host
├── lib/mkDarwinHost.nix       # Helper to assemble a macOS host cleanly
├── modules/
│   ├── darwin/                # Shared macOS system modules (Nix, Homebrew, defaults, Touch ID, zsh)
│   └── home/                  # Shared Home Manager modules (Zed, AI tool settings)
├── config/                    # Declarative app config files synced via Home Manager
└── hosts/
    └── freya/                 # Host-specific overrides (default.nix + home.nix)
```

## Day-to-Day Commands

Once activated, the following shell aliases are available:

- `nix-switch` — Rebuild and activate the current host (`sudo darwin-rebuild switch --flake ~/src/nix`)
- `nix-build` — Build without activating (`darwin-rebuild build --flake ~/src/nix`)
- `nix-check` — Validate flake evaluation (`nix flake check ~/src/nix`)
- `nix-update` — Update `flake.lock` inputs (`nix flake update --flake ~/src/nix`)

> **Note:** Nix flakes only evaluate files tracked by Git. Run `git add <file>` (or let `jj` snapshot it) before building when adding new files.

## Editing App Config Files

Files under `config/` are linked into `$HOME` via `mkConfigSymlink` (defined in `modules/home/default.nix`), which creates writable out-of-store symlinks directly into `~/src/nix/config/`. You can edit configs in-app or inline and commit the diff directly with `jj`.

## Adding a New Mac

1. Add a new entry in `flake.nix`:
   ```nix
   darwinConfigurations = {
     freya = mkDarwinHost {
       hostname = "freya";
       username = "svenknobloch";
     };
     my-other-mac = mkDarwinHost {
       hostname = "my-other-mac";
       username = "sven";
       system = "aarch64-darwin"; # or "x86_64-darwin"
     };
   };
   ```
2. Optionally create `hosts/<hostname>/default.nix` and/or `hosts/<hostname>/home.nix` for machine-specific overrides (extra Homebrew casks, packages, or settings). Both files are loaded automatically if present.

## Bootstrapping a Fresh macOS Device

1. Install Xcode Command Line Tools, Homebrew, and Nix (with flakes enabled).
2. Clone this repository:
   ```sh
   git clone git@github.com:svenknobloch/nix.git ~/src/nix
   ```
3. Perform the initial activation (replace `<hostname>` with the host key in `flake.nix`):
   ```sh
   sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin -- switch --flake ~/src/nix#<hostname>
   ```
4. Future rebuilds only require:
   ```sh
   nix-switch
   ```
