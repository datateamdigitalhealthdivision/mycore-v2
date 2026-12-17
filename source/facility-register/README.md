# MOH public facility register snapshot

`facilities_master_2025-12-31.csv` is an unmodified copy of `facilities_master.csv` from
`https://github.com/MoH-Malaysia/data-resources-public` at commit `f79256f` (12 July 2026).
The register states that it lists 5,160 public facilities as registered on 31 December 2025.

It is the source for the 2,100 facility codes added to `facility-my-core` in MY Core 2.2. One register row is not added because its code is malformed (`21-0701360`, KK Relau, which MY Core already carries as `21-07051360`); see `mappings/facility-register-rows-not-added.csv`. Five register codes carry a stray space or line break, which is removed.
See `docs/facility-terminology-provenance.md` and `mappings/facility-additions-2.2.csv`.
