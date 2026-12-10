# Tariff for insured hearing aids and related services

Both archived XML editions of A-29, r. 8 are dated `20261027`. The numbered text has one partial Lean model and one publisher omission. Schedule I has a partial Lean model based on both linked RAMQ PDFs. The model requires verified applicability of the archived regulation and the episode-specific tariff schedule. Legal review remains pending.

- [Lean model](../../QuebecLaw/HealthInsurance/HearingAidTariff.lean)
- [Checked examples](../../QuebecLaw/HealthInsurance/HearingAidTariffExamples.lean)
- [Schedule I tariff model](../../QuebecLaw/HealthInsurance/HearingAidTariffSchedule.lean)
- [Schedule I checked examples](../../QuebecLaw/HealthInsurance/HearingAidTariffScheduleExamples.lean)
- [French regulation](https://www.legisquebec.gouv.qc.ca/fr/document/rc/A-29,%20r.%208)
- [English regulation](https://www.legisquebec.gouv.qc.ca/en/document/cr/A-29,%20r.%208)

| Provision | Status | XML code | XML date-eev (FR / EN) | XML full-id (FR / EN) | Scope | Remaining work |
| --- | --- | --- | --- | --- | --- | --- |
| A-29, r. 8, s. 1 | Partial | `se:1` | `20120901` / `20120901` | `384` / `380` | `tariffApplies` models the application gate for devices and insured services listed in Schedule I. The tariff complements A-29, r. 2, under A-29, s. 69 first paragraph, subparagraph h.2. | Verify service eligibility under A-29, r. 2, and the tariff schedule in force at the relevant time. |
| A-29, r. 8, s. 2 | Omitted | `se:2` | `20120901` / `20120901` | `385` / `381` | Both publisher editions mark this provision omitted and cite the decision of May 11, 2006. | Consult the original decision if the omitted provision is needed. |
| A-29, r. 8, Schedule I | Partial | `sc-nb:1` | `20261027` / `20261027` | `383` / `379` | The schedule originated under s. 1. Its XML contains RAMQ links and historical references through Decision 004-2026, s. 1. The Lean function `scheduleIExternalSource` records the paired link targets. The English historical note additionally lists I.N. 2016-03-01. [French RAMQ reference](https://www.ramq.gouv.qc.ca/fr/media/35061) · [English RAMQ reference](https://www.ramq.gouv.qc.ca/en/media/35061) | The paired linked PDFs support 119 unique equipment codes and 20 service codes. Model eligibility, product specifications, supplier and accessory compatibility, and special-consideration review separately. |


## Schedule I source and verification

Both linked RAMQ PDFs are dated October 27, 2026 and identify the tariff as the authentic version. The hashes identify the exact files used.

| Edition | PDF SHA-256 |
| --- | --- |
| French | `b073ccdb2ab0760bc21b3137a7beda182673f775a0f92736b3a27af3a1439d2d` |
| English | `ee47b15f3a593600676c866f1044381b64e5522dda9991d113f150a398eee87d` |

| Printed pages | Lean coverage | Remaining work |
| --- | --- | --- |
| Part I, pp. 1–18 | `equipmentEntry` represents 42 unique hearing-aid and related-equipment codes from 76 printed occurrences. The 39 numeric prices are stored as cents, and three codes retain the no-charge designation. | Model product and option requirements, accessory compatibility, supplier and included-item descriptions. |
| Part II, pp. 19–56 | `equipmentEntry` represents 77 unique assistive-device and related-equipment codes from 109 printed occurrences. The 71 numeric prices are stored as cents, and six codes retain the special-consideration designation. | Model special-consideration assessment, device characteristics, provider terms and accessory compatibility. |
| Part III, Division I, p. 57 | `hearingAidServiceRate` records six service rates as fixed charges or rates per quarter hour or fraction. It preserves the $370.12 combined maximum for code 6500029, including the earmold or shell impression. | Determine eligibility and any included supplies under A-29, r. 2, ss. 19–21, 24 and 26. |
| Part III, Division II, p. 58 | `assistiveDeviceServiceRate` records both provider columns for 14 codes. It preserves the per-quarter-hour basis for post-warranty repair and the zero rates shown for rehabilitation centres in this edition. | Verify provider classification, eligibility, warranty and payment conditions under A-29, r. 2, ss. 1, 30 and 31. |

The equipment tables contain 185 code occurrences in each edition, which reconcile to 119 unique codes without intra-code price conflicts. Decimal and grouping conventions differ by language. After normalization, paired prices, no-charge indicators and special-consideration indicators match. The English PDF prints a plus prefix where the French PDF leaves it absent for codes 6860284, 6860211–6860217, 6860258 and 6860259. The tables use the common seven-digit code and leave the prefix semantics open. The repeated item 6850059 crosses a page boundary between editions. The Lean source records the respective page locators. Part III was cross-checked by code, price column, units and maximum. Lookups report the published amounts and units for the October 27, 2026 edition. Claim adjudication still requires independently verified schedule applicability.
