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
declared Nix systems evaluate. Publication and exact-commit CI remain pending
at this checkpoint; this is not foreign native runtime qualification.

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
