# Slate kernel

> **SlateOS is a fork of [Raye Linux](https://github.com/Raye-Linux) 2.0.** This repository comes from [Raye-Linux/kernel](https://github.com/Raye-Linux/kernel), renamed and restyled for SlateOS (grey accent, SlateOS logo). Raye Linux's copyright notices and licences are kept as they were; SlateOS's own changes are under the same licences.

Ubuntu's kernel, same version and configuration, with a few changes for
desktops and laptops: the BORE scheduler, a build with Clang and ThinLTO
(`docs/bore-clang.md`), a short list of desktop defaults from CachyOS and
XanMod (`docs/cachyos-xanmod-v1.md`), what Easy Anti-Cheat Linux v2 asks
of a kernel (`docs/eac-v2.md`), and the Slate crash screen: when the kernel panics, the
screen turns night violet and shows the Slate logo and a short message in
the system language. The `linux-image-slate` metapackage installs a GRUB
snippet that reads `LANG` from `/etc/default/locale` when GRUB regenerates
its menu. The kernel uses `slate.lang=` to select English, French, Spanish,
German, Portuguese or Italian, with English as the default.

- `patches/` the Slate patches
- `config/` configuration fragments
- `xanmod/` and `xanmod_lts.py` the desktop patch series Slate follows
- `tools/eac-v2-check` the EAC Linux v2 check `build.sh` runs
- `nvidia/` NVIDIA's modules built and signed for the Slate kernel
- `meta/` the archive packages that follow the newest Slate kernel (`linux-slate`,
  `linux-image-slate`, `linux-modules-nvidia-<branch>-slate`)
- `art/` the crash screen picture generator
- `docs/` what was measured, and why each change is in

## Steam Deck compatibility status

The source tree includes Steam Deck-specific patches and kernel configuration entries. That is source-level hardware enablement, not a verified compatibility claim.

- Steam Deck LCD: **UNVERIFIED** — no physical LCD test evidence is stored in this repository.
- Steam Deck OLED: **UNVERIFIED** — no physical OLED test evidence is stored in this repository.
- Steam Machines/future hardware: **UNVERIFIED** — no vendor hardware specification or test matrix is stored here.
- AMDGPU, audio, wireless, controllers and suspend/resume: theoretical until built and tested on the target hardware.
- Slate EAC Linux v2 build-policy checks: verified only at the `.config` and build-script level; runtime behavior and Epic/publisher acceptance remain UNVERIFIED.

See `docs/steamdeck-compatibility.md` for the component matrix and required hardware evidence.

## Build

As root, in an Ubuntu resolute system with deb-src enabled:

    KEYS=/path/to/keys ./build.sh 7.0.0-48.48

It installs the Clang, LLD and LLVM version Ubuntu's source asks for.

`KEYS` is the folder with the signing keys; they are never in this
repository.

## Test

    python3 -m pytest tests/test_crash.py
    ./fetch-sources.sh 7.0.0-42.42     # a few small files from the kernel source
    python3 -m pytest tests/

## License

GPL-2.0, like Linux (`LICENSE`).

## Links

- Website: https://slateinside.com
- Discord: https://www.slateinside.com/discord (questions, bug reports, news)
