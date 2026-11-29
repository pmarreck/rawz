# Dependency reconciliation, 2026-11-29

## Current request and boundary

Owner: rawz. The consumer requests published TIFFZ
`8b6d4727731d7a0ccb076fa800db60409708e400`, carrying JPEGZ
`ce95b4bc90778849fd143624c2005fa6948a29f9` and private LIBJXLZ
`ded591efe06173ac26f5d4e52eade003e3832a50`. This supersedes the November 28
drift notice about TIFFZ `db226562` and the previous `f214bbaa` adoption.

The provider reports that this chain includes LIBJXLZ `0c467d06`, a fix for
a crafted 59-byte JPEG XL input that aborts safety-checked decoding and has
undefined behavior without those checks. Rawz does not decode JPEG XL:
its compiled production path remains the codec-free TIFF parser. The full
fetch closure still visits TIFFZ's JPEGZ dependency and therefore must agree
with the consumer's single private LIBJXLZ seed. No second codec instance or
alternate decoder route is introduced.

## Acceptance

Verify the exact published package identities using pinned Zig 0.16.0, align
the locked private source, regenerate the dependency cache hash from actual
fetched content, and retain the single-private-package seed check. Pass the
complete local `./test` and `./build`, all declared Nix-system evaluations,
immutable push evidence, remote branch equality, and exact-commit CI. Reply
to Validate with the rawz revision, package hash, and actual gate results.

This is dependency convergence, not independent rawz reproduction of the
provider's JPEG XL crash fix or a new camera-RAW detection measurement.
Existing Sony evidence, severity-review holds, and platform qualification
limits remain unchanged. The fleet bug-handoff policy is recorded in the
shared operating contract; defects encountered here must be fixed locally
or routed to the designated bug-fixing owner with a reproducer.

## Verified package graph

Pinned Zig 0.16.0 independently fetched TIFFZ as
`tiffz-0.1.0-qutJAfwr5gEU_EV1mmS9GQbMvAHmmYeP3__1WBYZfTLd`.
Its JPEGZ package is
`jpegz-0.1.0-staw4FxjJgBmKpQe0XbL1Q5BUYd2JurKEmLxJZ9syVRI`.
The Nix dependency builder proved that its sole fetched JPEGZ package declares
the seeded LIBJXLZ package
`libjxlz-0.1.0-H-8wm_Z9mwFJreVUI5owxl6AP4AslEs8HRTM1tRnRbmC`
at revision `ded591efe06173ac26f5d4e52eade003e3832a50`.

The independently regenerated dependency output hash is
`sha256-NL3OloddVm8x0i55JVBd6J0in3HHvc+IzmU2sS8W7MA=`. Only the
requested private-source lock entry changed; toolchain and unrelated flake
inputs did not move. The capability identity test failed against the old
provider identity before the pin change and passed after it. No test or
production validation behavior was weakened.

The complete local `nix develop -c bash -c './test && ./build'` passed,
including ReleaseSafe tests, the ReleaseFast package and codec-free closure
gate, adversarial private-seed controls, and the coverage CLI regression
suite. `nix flake check --no-build --all-systems` passed for all three declared
Nix systems. This evaluation is not native runtime qualification on each
system.

## Published receipt

Source revision `e1513e6dfb04c346f0f6f9e69d5d3a0c7fb08280`, build receipt
`r49-e1513e`, was pushed and independently matched against the fetched remote
branch. Fetching that exact published source with pinned Zig 0.16.0 returned
`rawz-0.1.0-sAg3OhQaAwADm6BcunA9Crh0CnoQpWt799wRPeKdMcA3`.
Immutable push evidence verified all four required targets. Exact-commit CI
passed all four manifest targets on November 29, 16:55:40–16:55:46 UTC.
Those six seconds reused prepared artifacts and are not a fresh test-runtime
benchmark. The exact provider's eleven CI targets also passed independently.

A durable reply to Validate contains the source revision, package identities,
cache hashes, and actual gate results. This completes rawz's requested pin
reconciliation. Consumer adoption and any provider crash replay remain
Validate-owned; delivery is not a claim that the consumer has adopted it.
