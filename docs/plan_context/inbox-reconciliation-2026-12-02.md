# Inbox reconciliation, 2026-12-02

## TIFF provider

Owner: rawz. The latest consumer request supersedes TIFFZ `5bf64407` with
`ea33108e7a9941d0415d69b23134d1cd4e294f46`. Its dependency manifest is
byte-identical to the current `8b6d4727` manifest (SHA-256
`425933f7f52f8c21b3aa334c8bde3dadcb4f33bc5c8897f6a52dd29cd95cc83c`).
The private LIBJXLZ seed and all other transitive revisions therefore stay
fixed. Pinned Zig 0.16.0 fetched the target as
`tiffz-0.1.0-qutJAQPF5gGyg5iJD8sqzzRA2Luu5rMQf964x2XvcQpH`.

The full provider adds an extent-past-EOF finding for an IFD whose count is
missing and an informational ASCII-type-deviation finding. Rawz still uses
only `tiffz-parser`; adopting the provider does not mean rawz runs all its
full-decoder rules or gains a newly measured camera-RAW detection percentage.
Preserve malformed-input versus work-limit distinctions and numeric statuses.
Acceptance requires complete local tests/build, immutable push evidence,
remote equality, exact-commit CI, and a revision/hash reply to Validate.

The fresh dependency builder proved the same single JPEGZ declaration and
matching private LIBJXLZ package at `ded591ef`. Its measured output hash is
`sha256-zO70O4UOjU72mHObAA6OaN9APefD/oPeepxMkBY8/bI=`. The capability
identity check failed against the old pin before implementation. Complete
local `./test && ./build` passed through Nix, including the codec-free
production-closure gate, seed controls and coverage CLI regressions. All
declared Nix systems evaluate; this is not foreign native runtime qualification.

Published source `d746833dbcee66c329e93bdb35e8d620905784ca`, build receipt
`r51-d74683`, independently matched the fetched remote branch. Its exact
published Zig package is
`rawz-0.1.0-sAg3OhQaAwCkz3UrfG1LQA19ScpSEqt-cUnE8Tr1EE6L`.
Immutable push evidence and all four exact-commit CI targets passed. CI ran
December 2, 22:58:38–22:58:51 UTC with prepared artifact reuse, not a fresh
test-runtime benchmark. The revision/hash receipt was delivered to Validate;
consumer adoption remains separate.

## Mutation-tool release

Owner: rawz. Review and adopt corruption-reader 0.10.0 at
`fe464b1c78c60702406b9329e582e300879f2d63` through the existing measurement-only
flake input. The consumer CLI and profile DSL were read at that exact release.
Keep the four canonical profiles and streaming application. Test the real
executable's mutation shapes, no-op refusal and byte-for-byte record replay,
not only a fake CLI adapter. Do not retroactively relabel or recompute old
coverage receipts under the new scheduler revision.

Pattern and WAT cases may require a persistent matches side file and replay
with `apply --matches`; insertion can change length. The current four-profile
whole-file campaign uses neither custom profiles nor length-changing actions.
Do not imply that adopting the CLI adds a WAT engine or any new production
codec to rawz. Provider-reported foreign-platform coverage is not native rawz
qualification; Windows arm64 runtime coverage remains unestablished.

The real executable contract first failed against the old 0.7.0 tool's version
and passed after the release pin moved. It checks two seeded rounds per profile
on an 8 KiB zero control, deriving change shapes from the public profile
definitions rather than trusting claimed record positions. The complete CLI
check also uses the real tool and C ABI probe in a four-profile campaign on a
192-byte synthetic Sony control. These are integration checks, not statistical
camera-corpus measurements.

The campaign's remaining direct probe compilation was reproduced by a failing
regression. A dedicated `coverage-probe` Nix package now supplies the same
ReleaseSafe probe to campaigns and CLI checks. The normal command uses a
private output link for its lifetime, not a copied product or `zig-out` binary.
Tests substitute the Nix adapter in disposable state and reject a compiler
fallback. The rest of the cross-platform migration remains open.

The provider's WAT engine is part of the already-selected measurement tool,
not a new production codec. Its own locked measurement dependencies move with
the release; rawz's Nixpkgs/toolchain, TIFFZ graph and private LIBJXLZ seed do
not. Zig build steps now honor positive `NIX_BUILD_CORES`; zero omits `-j`.
The pre-update audit does not cover the newly required private measurement-tool
build inputs, so send a separate private delta after exact-source verification.

Complete local `./test && ./build` passed with the new pin and probe package;
all declared Nix systems evaluate. The evaluated build-step limit fragment
also passed explicit zero-, one- and four-core argument checks. The ordinary
campaign command, without executable overrides, completed two applied cases
per profile on the exact ILCE-7M3 control
`250784580ea527442c09004417bb0eead484f2bf3ee8f9121a776ac65bb50d0f`.
Its pristine result remained `structural(analytical_ceiling_unestablished)`;
every result correctly reports `precision_target_met: false`. This smoke run
does not establish a statistically useful camera score or change historical
evidence. Immutable-source publication and CI remain pending here.

## Read-only closure audit and tool repair

The orchestrator's closure audit was performed against exact source
`84394a750aa483fdb8f015c2f9e14dbf563fb602` before these dependency changes.
The full path/hash inventories, sensitive-input classifications and limits
were delivered privately. No audit details or private source payloads are
published here. No cache publication, global configuration or project behavior
was changed by the audit; public-cache eligibility is not established.

Hulk reports the incidental Trash-log latency fixed and pushed in the owning
tool repository at `c2a746a`, with isolated regressions and the live Trash
unchanged. This is a provider repair receipt, not a rawz patch to apply or an
independent rawz performance measurement. Existing Sony and severity-review
holds remain unchanged.
