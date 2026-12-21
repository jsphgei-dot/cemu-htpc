# cemu-htpc

[Cemu](https://github.com/cemu-project/Cemu) with a few patches for couch play. Each release has a Windows build, which
the [HTPC suite](https://github.com/jsphgei-dot/htpc-suite) installs on Windows PCs, and can carry a Linux Flatpak built
from Flathub's Cemu, which installs as the `master` branch beside Flathub Cemu so configs, saves and Steam shortcuts keep
working.

## Changes from Cemu

* **The phone as the GamePad microphone:** under General settings, Audio, Microphone (Experimental), choose **Phone**
  (`InputDevice` `phone` in `settings.xml`). Cemu then takes the microphone of a phone running
  [Moonlight HTPC](https://github.com/jsphgei-dot/moonlight-htpc) from [sunshine-htpc](https://github.com/jsphgei-dot/sunshine-htpc)
  on the same PC (TCP on `127.0.0.1:47995`, 48 kHz mono), so no virtual microphone driver is needed. The phone sends
  sound only while a game has the microphone open (`0002`).
* **No hang on close** when the main emulated core is idle. The other cores already check for shutdown in their idle
  loop, and this adds the same check to the main core (`0001`).

## Builds

`upstream-version` names the Cemu release to build. Each push to `main` builds it for Windows with the patches in
`patches/htpc` (`git am`), and releases `cemu-htpc-windows-x64.zip` as `<version>-htpcN`, signed with
`ssh-keygen -Y sign -n cemu-htpc`. Check a download with
`ssh-keygen -Y verify -f allowed_signers -I cemu-htpc -n cemu-htpc -s cemu-htpc-windows-x64.zip.sig < cemu-htpc-windows-x64.zip`.

On Linux, `./build.sh` builds the Flatpak bundle from `info.cemu.Cemu.yml`, and `./build.sh --release` adds it to the
newest release.

To change a patch, check out the release, `git am` the patches, commit the change, and `git format-patch --zero-commit`
them back into `patches/htpc`. To move to a new Cemu version, change `upstream-version`, copy the Cemu module sources from
the Flathub manifest at https://github.com/flathub/info.cemu.Cemu into `info.cemu.Cemu.yml` (keeping the `patches/htpc`
source after the submodules), and check the patches still apply.

## License

Cemu is MPL-2.0, and so are these patches. See [LICENSE](LICENSE).

---

this code was made using ai assistance
