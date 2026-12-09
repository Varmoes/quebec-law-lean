# quebec-law-lean
A Lean 4 project for modeling Québec law. See the [formalization plan](PLAN.md) and [coverage wiki index](coverage/README.md).

## Legislation inventory

The [provincial legislation inventory](inventory/README.md) catalogs the Québec
statutes and regulations in the December 8, 2026 government export.

## Residential lease notice pilot

With [Elan](https://github.com/leanprover/elan) installed, run `lake build` to
compile the model and check its examples using the pinned Lean toolchain.

`QuebecLaw.ResidentialLease.noticeWindow` takes the lease term category and
whether the lease is for a room. It returns the reference event, unit and
inclusive bounds, or identifies a missing fact. For example, a fixed term of
at least 12 months for a dwelling other than a room gives a window of three to
six calendar months before lease expiry. `NoticeWindow.contains` checks a
lead time supplied in the applicable unit and already measured against the
applicable event. A Lean theorem connects that check to the inclusive bounds.

The provision modeled is Civil Code of Québec article 1942. The windows and
reference events were checked against the Tribunal administratif du logement
notice table on December 9, 2026. The bilingual official XML export confirms
the bounds and the fixed-term expiry reference. Version applicability and
review by a Québec jurist are pending.
[Code provision](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1942)
· [Tribunal notice table](https://www.tal.gouv.qc.ca/en/renewal-of-the-lease-and-fixing-of-rent/changing-a-condition-of-the-lease#table)

The current model assumes the lease has already been classified and article
1942 applies. `noticeDatesWithMonthClipping` computes provisional inclusive
dates from the applicable anchor. It clips calendar-month calculations to the
last day of the target month when needed. The legal treatment of anchor dates,
month-end and holiday adjustments, historical versions, transitional rules,
service, and notice validity remains open.
