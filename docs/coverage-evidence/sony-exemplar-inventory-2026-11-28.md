# Sony exemplar inventory, 2026-11-28

All 16 requested exemplars are now available locally with matching byte sizes
and SHA-256 hashes. This establishes fixture identity and availability, not
payload validation or a corruption-detection percentage.

The first eleven identities and metadata come from TIFFZ's
`docs/plan_context/ifd_fault_cases.md`. Validate supplied the five additional
L2 identities in `docs/plan_context/known_defect_state.md` at
`59f19fa21076c85f44534dc3db6b97ffe8f38da4`. Model, firmware, version, and
layout labels below are provider-reported, not freshly extracted by rawz.

| Layout | Model / firmware | ARW | Bytes | SHA-256 |
|---|---|---|---:|---|
| L1 | ILCE-7S / v3.20 | 2.3.1 | 6160384 | a35ebb2fbec929daa5beb20d1ce5c15a8aac7b1a7a231455387f3df8a7442e07 |
| L1 | ILCE-7S / v3.20 | 2.3.1 | 13107200 | 7cc338a0abc8fdad32d61006f1f8f412297b93e040c7efba572eb2bd8f8e8be2 |
| L1 | ILCE-7SM2 / v2.10 | 2.3.2 | 13271040 | 46044fb6a9c805f2b4915cd4970316b4d04b0566bcf5287afaad3ef648d7a3db |
| L1 | ILCE-7 / v2.00 | 2.3.1 | 24969216 | c242df04d4a0e246130600e102371d4aea2e7eeac35c1e65c4757191dcb7cd33 |
| L1 | ILCE-6000 / v3.20 | 2.3.1 | 25624576 | ce8b4957281a817d52a07a691e2468567b6c78223bd0b514ffc1c65b002b8d89 |
| L1 | DSC-RX100 / v1.00 | 2.3 | 21155328 | 579a485b5126a25cbd55cbd5dadfa7d09cf021c99cc7d4869f9e56e3f759390b |
| L1 | DSLR-A900 / v2.00 | 2.1 | 37933568 | ac7c1532df77c321e8010aa1be60c1b9f245b1ac0db6f38fe617a73aae81af50 |
| L2 | ILCE-7M3 / v1.00 | 2.3.3 | 25639680 | 250784580ea527442c09004417bb0eead484f2bf3ee8f9121a776ac65bb50d0f |
| L2 | DSC-RX10M4 / v1.00 | 2.3.3 | 21513216 | 1825b615a472962bbef13a6717e754e2aeb53d353de10d3503767932c420070c |
| L2 | DSC-RX100M6 / v1.00 | 2.3.3 | 20710400 | 3015022b00ce219bf2713d9de21608e631566d111c4468402748b794e312d94c |
| L2 | DSC-RX0M2 / v1.00 | 2.3.5 | 16323840 | cff09af33cf0866fcd70741181079b749576bb5ea8b298ea1e5cfb9d5236e98f |
| L2 | ILCE-6400 / v2.00 | 2.3.5 | 24763136 | 8a37c80fc47c6026efa2e55279220e79460e2f470b1aa48b440f8f2d47873aa6 |
| L2 | ILCE-6100 / v1.00 | 2.3.5 | 25033472 | 0205f5086cc20a0e4aaf0f5468da26bdf0adba5c0b3a63d2c1930777d90b85fd |
| L3 | ILCE-1 / v1.00 | 4.0 | 63216896 | ddb72880da333b46a4c13286f78473dacc11377ea874bc3656e64e30a8122a88 |
| L3 | ILCE-7SM3 / v2.01 | 4.0 | 15468544 | 17e35d98d448b44164ecf414f980e9248b5829233e83a1adbee396b6c1a1a0c6 |
| L3 | ILCE-7M4 / v2.00 | 4.0.1 | 19636224 | 639a6d4db881f1359e3ea7e1137b314e59417d24e6d4d862b7202111a2c823b2 |

## Recovery and provenance

An extension-independent size inventory covered 1,191 files in the GUI
ground-truth corpus and 277 files in the TIFF provider's real-corpus and test
stores plus two nearby GUI fixture stores. Matching-size candidates were
hashed. One exemplar came from the GUI corpus and ten from the TIFF provider.
No existing fixture was changed.

The provider's persisted checksum-to-URL manifest identified the remaining
five raw.pixls.us records. Their live catalog rows were checked at fetch time
on November 28 and each declared CC0. Record IDs are 2247 (RX10M4), 3013
(RX100M6), 3355 (RX0M2), 3406 (ILCE-6400), and 3837 (ILCE-6100).
The [live catalog](https://raw.pixls.us/json/getrepository.php?set=all)
contains their exact download URLs, license links, and SHA-256 identities.
Each download was hashed before accepting it into the ignored project fixture
store. The existing eleven files' licenses were not reassessed in this step.

Binary fixtures and private local paths are not committed. Persistent private
inventory, license, download, and hash receipts are retained with the project.
The next step is locator/pristine qualification and payload-only campaigns.
Unsupported variants must report reach; the complete report must keep all
16 identities visible rather than silently dropping unsupported bodies.
