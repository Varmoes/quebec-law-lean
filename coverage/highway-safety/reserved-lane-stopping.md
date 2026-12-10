# Reserved-lane stopping for goods handling

[Highway Safety Code coverage](README.md)

Both archived XML editions mark C-24.2, r. 29.1 in force and give registration on 2025-12-12 and commencement on 2026-01-15. The instrument cites C-24.2, s. 633.2 and Ministerial Order 2025-13. Both editions contain eight numbered sections and no schedules. French section 8 gives a five-year sunset and marks part omitted, while English section 8 is wholly omitted. The modeled period ends at the start of 2031-01-15 under the archived French clause. Section 1 uses loading or unloading in French and “load and unload” in English. The model uses the alternatives stated in French section 1 and in both editions of section 6.

| Provision | Status and modeled scope | Publisher date FR / EN | XML ID FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| C-24.2, r. 29.1, s. 1 | Partial Lean model. Scope of suspension of paragraph 7.1 of C-24.2, s. 386 for goods handling. | `20260115` / `20260115` | `249044` / `249035` | Review bilingual wording and statutory interaction. |
| C-24.2, r. 29.1, s. 2 | Partial Lean model. Applicable outer lane, one-way limit on left side, conforming P-160 signs and listed silhouette. | `20260115` / `20260115` | `249045` / `249036` | Retrieve the sign image. The XML references `C-24.2R29.1_FR_001_001.jpg` and `C-24.2R29.1_EN_001_001.jpg` with matching digest `689CF4DBA8722E39C7B34ECCE4E640AC`. Image members are absent in the source ZIP. |
| C-24.2, r. 29.1, s. 3 | Partial Lean model. Suspension is conditional on compliance with sections 4–7. | `20260115` / `20260115` | `249046` / `249037` | Apply to established facts. |
| C-24.2, r. 29.1, s. 4 | Partial Lean model. Stop within signed zone. | `20260115` / `20260115` | `249047` / `249038` | Determine the zone from signage and facts. |
| C-24.2, r. 29.1, s. 5 | Partial Lean model. Ascertain safety before entry. | `20260115` / `20260115` | `249048` / `249039` | Assess safety on case facts. |
| C-24.2, r. 29.1, s. 6 | Partial Lean model. Up to 30 cm from near edge, traffic direction, applicable outer lane, posted hours, necessary duration and emergency lights throughout. | `20260115` / `20260115` | `249049` / `249040` | Evidence of duration, lane geometry, signage and distance measurement. |
| C-24.2, r. 29.1, s. 7 | Partial Lean model. Re-enter adjacent lane with advance turn signal and safety assessment. | `20260115` / `20260115` | `249050` / `249041` | Verify sequence and safety facts. |
| C-24.2, r. 29.1, s. 8 | Partial Lean model. French sunset only. FR partly omitted, EN wholly omitted. | `20260115` / `20260115` | `249051` / `249042` | Retrieve the order as originally published and check later changes and omitted text. |

## Sources and checks

- [French publisher text](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%2029.1) · [English publisher text](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%2029.1)
- [Lean model](../../QuebecLaw/HighwaySafety/ReservedLaneStopping.lean) · [Checked examples](../../QuebecLaw/HighwaySafety/ReservedLaneStoppingExamples.lean)
- Legal review pending. Examples cover lane position, signage, the 30 cm limit, date boundaries and the contiguous-lane rule.
