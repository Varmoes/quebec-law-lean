# Tariff for insured hearing aids and related services

Both archived XML editions of A-29, r. 8 are dated `20261027`. The numbered text has one partial Lean model and one publisher omission. Schedule I contains an external reference in each edition and is indexed. The model requires verified applicability of the archived regulation and the episode-specific tariff schedule. Legal review remains pending.

- [Lean model](../../QuebecLaw/HealthInsurance/HearingAidTariff.lean)
- [Checked examples](../../QuebecLaw/HealthInsurance/HearingAidTariffExamples.lean)
- [French regulation](https://www.legisquebec.gouv.qc.ca/fr/document/rc/A-29,%20r.%208)
- [English regulation](https://www.legisquebec.gouv.qc.ca/en/document/cr/A-29,%20r.%208)

| Provision | Status | XML code | XML date-eev (FR / EN) | XML full-id (FR / EN) | Scope | Remaining work |
| --- | --- | --- | --- | --- | --- | --- |
| A-29, r. 8, s. 1 | Partial | `se:1` | `20120901` / `20120901` | `384` / `380` | `tariffApplies` models the application gate for devices and insured services listed in Schedule I. The tariff complements A-29, r. 2, under A-29, s. 69 first paragraph, subparagraph h.2. | Verify service eligibility under A-29, r. 2, listed items and tariff amounts in the applicable edition. |
| A-29, r. 8, s. 2 | Omitted | `se:2` | `20120901` / `20120901` | `385` / `381` | Both publisher editions mark this provision omitted and cite the decision of May 11, 2006. | Consult the original decision if the omitted provision is needed. |
| A-29, r. 8, Schedule I | Indexed | `sc-nb:1` | `20261027` / `20261027` | `383` / `379` | The schedule originated under s. 1. Its XML contains RAMQ links and historical references through Decision 004-2026, s. 1. The Lean function `scheduleIExternalSource` records the paired link targets. The English historical note additionally lists I.N. 2016-03-01. [French RAMQ reference](https://www.ramq.gouv.qc.ca/fr/media/35061) · [English RAMQ reference](https://www.ramq.gouv.qc.ca/en/media/35061) | The XML does not embed the linked tariff or its amounts. Retrieve and verify the corresponding bilingual tariff edition before modeling item codes, amounts, rates or conditions. |
