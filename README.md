# cemu-htpc

The Flathub build of Cemu with patches the HTPC suite needs. It installs as the `master` branch beside
Flathub Cemu, so configs, saves and Steam shortcuts keep working.

## Patches

* `0001-idle-main-core-shutdown-hang.patch` stops Cemu hanging on close when the main emulated core is
  idle. The other cores already check for shutdown in their idle loop, and this adds the same check to
  the main core.

## Releasing

    ./build.sh --release

builds the bundle on this machine and uploads it as the next `<cemu version>-htpc<n>` release. Without
`--release` it only builds.

## Moving to a new Cemu version

Copy the Cemu module sources from the Flathub manifest at https://github.com/flathub/info.cemu.Cemu into
`info.cemu.Cemu.yml`, keep the `patches/htpc` source after the submodules, check the patches still apply,
then release.

---

this code was made using ai assistance
