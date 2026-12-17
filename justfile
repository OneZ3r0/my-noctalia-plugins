# Last official commit imported into biu-lyrics/ (Lyrics 1.3.0).
base := "d654bef80e9b657b333242c0e112d349db1b2ce2"
official := env("XDG_STATE_HOME", home_directory() / ".local/state") / "noctalia/plugins/sources/official/repo"

check:
    noctalia plugins lint .
    luau tests/metadata.luau

# Show only upstream changes. The patch paths match this repository.
upstream-diff repo=official:
    @git -C "{{repo}}" diff --binary --src-prefix=a/biu-lyrics/ --dst-prefix=b/biu-lyrics/ {{base}}:lyrics HEAD:lyrics
