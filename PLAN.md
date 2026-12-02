# PLAN

Completed work is retained in [`docs/PLAN_LOG.md`](docs/PLAN_LOG.md).

## In Progress

- [ ] Adopt TIFFZ `ea33108e`, replacing the superseded `5bf64407` request without moving transitive pins; pass local and exact CI gates and deliver Validate the published revision/hash (context: `docs/plan_context/inbox-reconciliation-2026-12-02.md`).

- [ ] Adopt corruption-reader 0.10.0 `fe464b1c`, verify the actual four-profile CLI and record replay, and preserve historical measurement identities (context: `docs/plan_context/inbox-reconciliation-2026-12-02.md`).

- [x] Inventory all four exact CI target closures at `84394a7`, distinguish private build inputs from runtime exports, and deliver the read-only audit privately without enabling publication (done 2026-12-02 17:51 EST; context: `docs/plan_context/inbox-reconciliation-2026-12-02.md`).

- [x] Adopt TIFFZ `8b6d4727` and private LIBJXLZ `ded591ef`; full local gates and all four exact CI targets passed for published `e1513e6`, and Validate received the revision/hash receipt (done 2026-11-29 11:56 EST; context: `docs/plan_context/dependency-reconciliation-2026-11-29.md`).

- [x] Repin TIFFZ to `f214bbaa` and the private LIBJXLZ seed to `1d3c7b20`; complete local gates and all four exact Mechatron Prime CI targets passed for published `4ef1c2c` (done 2026-11-28 16:16 EST; context: `docs/plan_context/inbox-reconciliation-2026-11-28.md`).

- [ ] Deliver the Sony L1/L2/L3 exemplar and payload-only four-profile coverage report; keep coverage labeling separate from KNOWN_DEFECT admission and propose new rules without implementing them (context: `docs/plan_context/inbox-reconciliation-2026-11-28.md`).
	- [x] Recover all 16 exact exemplar files: verify 11 persisted controls, confirm live CC0 licenses for five missing L2 files, fetch them, and match every size/hash (done 2026-11-28 16:52 EST; evidence: `docs/coverage-evidence/sony-exemplar-inventory-2026-11-28.md`).

- [ ] Draft the per-finding RAW severity table for review using specification and producer/damage evidence, excluding reader tolerance; change no finding classes before approval (context: `docs/plan_context/inbox-reconciliation-2026-11-28.md`).

- [ ] Research historical encoder cases A13/A14/A15/A17/A18/A21/A32/B10/B12 after the severity audit, verify citations and detection, and supply provenance-backed exemplars and near-match controls without flagging errata (context: `docs/plan_context/inbox-reconciliation-2026-11-28.md`).

- [x] Publish TIFFZ `d3b993c7` adoption and the parser work-limit correction; complete local gates and exact Mechatron Prime CI passed for `de0fb306` in 71 seconds on 2026-10-23 (reconciled 2026-11-28 16:09 EST).

- [x] Adopt published TIFFZ `35536193` carrying JPEGZ `85455eb` through one parser instance; complete local gates and exact Mechatron Prime CI passed, and producer/consumer replies were delivered (done 2026-10-17 22:19 EDT; `43d6dd1`; context: `docs/plan_context/provider-hold-raw-replay.md`).

- [x] Add `./corruption-coverage` using corruption-reader's consumer CLI for reproducible `sniper`, `bolter`, `shotgun`, and `nuke` measurements with pristine gates, survivor replay, and 95% Wilson intervals; run 385 cases/profile against the exact Sony ARW2 control (done 2026-10-15 13:09 EDT; `a52be01`; evidence: `docs/coverage-evidence/arw2-full-file-corruption-2026-10-15.md`).


- [ ] Deliver the highest-value JPEG-independent launch-priority RAW checks red-first with exact revision, fixture, profile, false-positive, and residual identities.
	- [x] Publish the exact launch-subset handoff for compressed Nikon version 0x46 and Pentax compression 65535, including consumer reach, current fixtures/profiles, specificity, residuals, and the actual ARW2 locator state (done 2026-10-14 15:34 EDT; evidence: `docs/coverage-evidence/raw-launch-subset-2026-10-14.md`).
	- [ ] After the Sony lane, define and deliver the first independently testable Panasonic residual/precision rule with paired pristine and malformed controls.
	- [x] Reconcile sensor results with Validate's committed typed-finding and reach contract; preserve numeric statuses and prevent parser work limits from becoming corrupt-file verdicts (done 2026-10-23 14:48 EDT; context: `docs/validate_integration.md`).


- [ ] Audit active mutation labels and migrate legacy dense `shotgun` usage to `nuke` without rewriting historical evidence.

- [ ] **Mecha Validate v1 RAW gate** (started 2026-08-05 00:08 EDT).
  - [ ] Deliver sensor-data checks Validate needs for full-depth RAW promotion, reporting each family by exact SHA and measured coverage (context: `docs/plan_context/sensor_data_checks.md`).
    - [ ] Ship DNG/CR2/compressed-NEF sensor syntax validation and independent per-variant coverage.
      - [x] Recover the Canon provider seam without bypassing the provider hold: JPEGZ `6ef766c` validates the EOS 20D two-component 12-bit SOF3 stream through EOI, both components use 1x1 sampling, and TIFFZ `abc2beb2` contains the repin; rawz's exact-range locator was already delivered (reconciled 2026-10-10 13:05 EDT).
        - [ ] Have Validate wire the located EOS 20D range through its existing single JPEGZ instance, preserve host offsets, and record the current real-file scorecard.
      - [ ] Complete Nikon Huffman evidence and result classification by exact compressed-NEF variant; this is proprietary entropy coding, separate from the DNG/CR2 lossless-JPEG seam.
    - [ ] Ship Sony ARW, Fuji RAF, Olympus ORF, and Panasonic RW2 entropy syntax checks with per-variant coverage.
    - [ ] Add the ISO BMFF container before Canon CR3 CRX syntax validation and coverage.

## Next

- [ ] Conform Nix-required build, run, and test commands to the cross-platform architecture with target/profile products, direct host entrypoints, five-platform scope, revision provenance, and failure-safe publication controls; provide no non-Nix fallback (context: `docs/plan_context/cross-platform-build.md`).
	- [x] Bind coverage CLI regressions to their sandbox-built ReleaseSafe probe and include the same check in the complete test runner and exact-commit CI manifest (done 2026-10-23 14:48 EDT).

- [ ] **M5 — corpus.** `raw.pixls.us` (CC0, purpose-built for RAW software testing) is the primary source — **verify license terms at fetch time**. Cover the axes that matter: compression variant, bit depth, CFA vs X-Trans. darktable **cannot generate** RAW, only read it.
- [ ] **M6 — differential oracle.** darktable 5.6.0 is installed (79 makers / 1,389 models via rawspeed). Mutate known-good RAW; compare rawz's verdict to rawspeed's decode. *rawspeed rejects + we pass* = a gap worth closing. Both pass = an unexplained survivor until legal ambiguity is established. **Run it, never read it** — cleanroom.
- [ ] CR3 support (ISO BMFF container, not TIFF).
