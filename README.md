# Noctalia plugins

A personal collection of Noctalia plugins maintained by onez3r0.

## [Biu Lyrics](biu-lyrics/)

Based on [Noctalia Lyrics 1.3.0](https://github.com/noctalia-dev/official-plugins/tree/d654bef80e9b657b333242c0e112d349db1b2ce2/lyrics).
The [Biu parser](biu-lyrics/metadata.luau) extracts the song and artist from
video titles before the original service searches for lyrics. Playback,
controls, timing and the provider order stay the same.

From this checkout, add the repository as a local source and enable the plugin.

```sh
noctalia msg plugins source add onez3r0 path "$PWD"
noctalia msg plugins enable onez3r0/biu-lyrics
```

Select **Biu Lyrics** in the bar or desktop widget picker. Disable other
lyrics services if you want to avoid duplicate lookups.

## Updating from upstream

Run `just upstream-diff` to compare the pinned base with the official source
cached by Noctalia. To use a separate checkout, run
`just upstream-diff /path/to/official-plugins`. Neither command edits files.

Review the patch on a clean branch. Use `just upstream-diff | git apply --check`
before applying it with `just upstream-diff | git apply`. If a hunk conflicts,
merge it manually. Keep the plugin ID, Biu lookup and catalog entry in sync,
then advance `base` in `justfile` to the official commit you imported.

Run `just check` with Noctalia and the Luau CLI on your PATH. The plugin itself
uses Noctalia's embedded Luau runtime.
