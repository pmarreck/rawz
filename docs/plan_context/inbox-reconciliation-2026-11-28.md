# Inbox reconciliation, 2026-11-28

All 44 pending notes dated October 23 through November 28 were read. The latest
consumer request supersedes the earlier provider candidates. This is a new
dependency reconciliation, not a claim that the October shipment resolves it.

## Dependency convergence

Owner: rawz. Adopted published TIFFZ
`f214bbaa2a7787ad956433747b06cf9426b43a4c`, which carries JPEGZ
`76b0dfd94862b5e91b50e7c6fa1f66aeef63b5fb` and LIBJXLZ
`1d3c7b2093ccf3b86ddbf78f1a04076963ec2c3c`. Preserve one provider instance
and the codec-free parser boundary. Validate's transitive fetch walks rawz's
declared dependencies even when it injects its own TIFF parser module; a stale
private seed prevents its dependency collection.

The older requests for `985ca6e1`, `4bba9948`, `c19db3e1`, `97ffd715`,
`288a65d3`, `0971f738`, and `60904888` are superseded, not separate repins.
Acceptance requires exact package/cache hashes, complete local tests and build,
exact-commit CI, and a published revision/hash receipt to Validate and TIFFZ.
The pending status of those gates must be reported accurately.

Fetched with pinned Zig 0.16.0, the TIFFZ package identity is
`tiffz-0.1.0-qutJAdli5QEk0Gl9T2JxjJc1uYF-CnwiFisLqBYtNWBA`. The measured
Nix dependency-cache hash is
`sha256-C+PCojvF1V1GZU/CNZOZPcM8ryK08L4059Fh3L5LK88=`. Its builder
verified one JPEGZ declaration and one matching LIBJXLZ package with hash
`libjxlz-0.1.0-H-8wm6RsmAG1zWrZbsaps84_XFvkgWjgbduqnla_fF0U`.

Local `./test && ./build` passed after the repin. Core/C API/probe regressions
retain the impossible ten-byte entry table as malformed and separately exercise
a complete 4,097-entry table as a work limit, leaving the C output untouched.
The production closure remains codec-free. All three declared Nix systems
evaluate; this does not establish native runtime qualification on each system.
The provider's exact `f214bbaa` CI passed all ten targets in 23 seconds on
November 28.

Rawz source commit `4ef1c2c6007537025f54b8e6827a5f59252ab859`, build receipt
`r46-4ef1c2`, was pushed and independently matched against the remote branch.
Its exact-commit CI passed all four manifest targets at 21:16:04 UTC on
November 28 in five seconds with prepared artifact reuse. This is not a fresh
test-runtime benchmark. Fetching that exact published source produced
`rawz-0.1.0-sAg3OhQaAwDs3jbgrZ3O1e4T55Pv9iK4oWKIhspT97IS`.
The dependency reconciliation is complete; consumer adoption remains
Validate-owned and is not claimed here.

Provider notes announce KNOWN_DEFECT verdict 4, typed TIFF findings 17 onward,
reason-dependent finding-18 payloads, nested JPEG findings, additional codec
fetches, and strict directory/DNG rules. Those belong to the full provider;
rawz must not claim to run them through its parser-only module. Do not add a
second JPEGZ dependency or interpret `isValid() == false` as generic corruption.

The parser-specific November 5 correction supersedes the original unknown-type
announcement. Entries retain unknown field types and raw type codes. The
announced `outOfRangeType`/`hasOutOfRangeType` helpers were removed. An entry
table or value array that cannot fit in a known-size source is a short read,
even when it also exceeds a work cap; a fitting structure over the cap remains
a limit. Preserve malformed-input versus incomplete-check tests accordingly.

The October rawz shipment `de0fb306362d9691ebc59b7c7e7f5b12cb1441e3`
passed exact Mechatron Prime CI in 71 seconds. The earlier null project-filtered
current-job field hid another repository's active work. It did not establish
an idle or broken global worker.

## Sony payload report

Owner: rawz. After dependency convergence, use the TIFF provider's
`docs/plan_context/ifd_fault_cases.md` to identify the 16 Sony exemplars:
seven L1, six L2, and three L3. Record hashes, sizes, camera/firmware identities,
12/14-bit variants, strip extents, reach reasons, packets scanned, and any
pristine failures. Do not guess metadata for unsupported bodies.

On November 28, the GUI corpus pointer and the TIFF provider's persisted cache
yielded eleven exact files. Validate supplied the remaining five full L2
identities; the provider's checksum-to-URL manifest located their raw.pixls.us
records. All five were confirmed CC0 in the live catalog, fetched into ignored
project storage, and verified. All 16 files are now available. The inventory
and qualifications are in
[`sony-exemplar-inventory-2026-11-28.md`](../coverage-evidence/sony-exemplar-inventory-2026-11-28.md).
This resolves fixture sourcing only; locator and payload measurements remain.

Measure mutations confined to each raw strip using the canonical sniper,
bolter, shotgun, and nuke profiles with intervals and reproducible identities.
Keep these distinct from historical whole-file rates. The later owner decision
accepts the coverage limit: the report informs the partial-coverage label and
does not block KNOWN_DEFECT admission. Do not tune checks toward this corpus.

Candidate tone-curve, row-count, grid-extent, and extrema-position invariants
need per-file violation counts and review before implementation. Legal samples
above a stored packet maximum already exist; that relation cannot become a
failure rule. Separately assess the Compression-7 lossless-JPEG route through
the existing TIFFZ/JPEGZ provider, without adding a rawz codec dependency.

## Severity proposal

Owner: rawz; approval: consumer/owner review. Draft one row per RAW finding or
rule with current class, plausible damage and mutation evidence, producer
evidence, proposed class, any admitted signature, and real versus synthetic
corpus effects. No severity implementation is authorized by these notes.

The November 6 ruling supersedes the earlier reader-decodes column. WARN is a
specification violation most likely made by a writer. FAIL is most likely
damage; checksum/declared-length mismatches and data with no specified decode
default to FAIL. Reader acceptance or rejection does not assign severity.
KNOWN_DEFECT is a distinct admitted producer pattern and exits 4. Detection and
typed offsets stay strict; coverage must distinguish WARN from FAIL.

## Historical encoder research

Owner: rawz. Priority: after the severity audit. Use Validate's
`docs/plan_context/historic_encoder_flubs.md` for cases A13, A14, A15, A17,
A18, A21, A32, B10, and B12. Verify the cited primary sources, identify current
detection and ownership, record gaps, synthesize documented exemplars with
provenance, and propose exact registry signatures plus near-match controls.
B10 is a specification erratum and must not be flagged. A32 remains low
priority. Report Exif-field traversal ownership explicitly.
