hostname := `hostname`
cachix-cache-name := "tilde"
attic-cache-name := "tilde"
cache-jobs := "5"
nh-build-flags := "--out-link result"

default:
    @just --list

[doc("Builds the current host")]
build: (build-system hostname)

[doc("Build a host by name")]
build-system name:
    nh darwin build .#darwinConfigurations.{{ name }} {{ nh-build-flags }}

[doc("Build a specific home-manager user")]
build-home name:
    nh home build .#homeConfigurations.{{ name }}.activation-script {{ nh-build-flags }}

[doc("Build a specific package")]
build-package name:
    nom build .#packages.aarch64-darwin.{{ name }}

[doc("Switch to the current host profile")]
switch:
    nh darwin switch .#

[doc("Check flake")]
check:
    nix flake check --impure --all-systems

[doc("Open a Nix REPL for this flake")]
repl:
    nix repl --expr "builtins.getFlake \"$PWD\""

[doc("Format code")]
format:
    treefmt

[doc("Push the `result` to the binary caches")]
push-result-to-cache: (push-to-cache "result")

[doc("Push an arbitrary path to the binary caches")]
push-to-cache path:
    cachix push --jobs {{ cache-jobs }} {{ cachix-cache-name }} {{ path }}
    attic push --jobs {{ cache-jobs }} {{ attic-cache-name }} {{ path }}

[doc("Move `bashrc` and `zshrc` files so they don't get clobbered")]
move-rc-files:
    sudo mv /etc/bashrc /etc/bashrc.before-nix-darwin
    sudo mv /etc/zshrc /etc/zshrc.before-nix-darwin
    sudo mv /etc/zprofile /etc/zprofile.before-nix-darwin

[doc("Edit a secret file")]
edit-secret file:
    EDITOR="zeditor --wait" sops {{ file }}

[doc("Update all secret files with new keys")]
update-secret-files:
    find . -regextype egrep -regex '^.*secrets\.(json|yml)' -execdir sops updatekeys {} -y ';'

[doc("Generate an age key for the current user")]
generate-user-age-key:
    mkdir -p ~/.config/sops/age
    nix shell nixpkgs#age --command sh -c "age-keygen -o ~/.config/sops/age/keys.txt"

[doc("Get the age key for the current host")]
host-age-key:
    nix shell nixpkgs#ssh-to-age --command sh -c "sudo cat /etc/ssh/ssh_host_ed25519_key.pub | ssh-to-age"

[doc("Render the GitHub workflow files")]
render-workflows:
    nix run .#render-workflows

[doc("Restarts the `linux-builder` QEMU VM")]
restart-linux-builder:
    sudo launchctl unload -w /Library/LaunchDaemons/org.nixos.linux-builder.plist
    sudo launchctl load -w /Library/LaunchDaemons/org.nixos.linux-builder.plist
    sudo launchctl kickstart -kp system/org.nixos.linux-builder

[doc("Update a package using `nix-update`")]
update-package package:
    nix-update --flake --use-update-script {{ package}}
