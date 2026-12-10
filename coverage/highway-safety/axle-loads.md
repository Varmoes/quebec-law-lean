# Axle loads and vehicle dimensions

[Highway Safety Code coverage](README.md)

Both editions identify the regulation as in force and give a publisher date of 2026-01-01 for all 20 numbered entries, at archive positions 21–40. Each has a partial Lean model. Section 26(3) gives opposite tractor wheelbase thresholds. French specifies 6.2 m or less and English 6.2 m or more. Section 40 French covers a vehicle towed or carried on a platform, while English expressly describes platform hauling. Lean retains both readings. Section 39 uses “not to” before E.14 in English and “ni” in French. The model treats both E.13 and E.14 thresholds as exemptions to the 10 kg/mm cap. Schedules are tracked separately.

| Provision | Status and modeled scope | Publisher date FR / EN | XML ID FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| C-24.2, r. 31.1, s. 21 | Partial Lean model. 23.5 m tridem/type 1 limit and listed dimensions. | `20260101` / `20260101` | `248839` / `248773` | Validate configuration and actual measurement methods. |
| C-24.2, r. 31.1, s. 22 | Partial Lean model. 25 m dolly combination and dimensional limits including Schedule I input. | `20260101` / `20260101` | `248840` / `248774` | Resolve the Schedule I value from tractor wheelbase. |
| C-24.2, r. 31.1, s. 23 | Partial Lean model. 25 m limit conditional on Type A specifications. | `20260101` / `20260101` | `248841` / `248775` | Check all section 23 specifications, including axle-spacing exception. |
| C-24.2, r. 31.1, s. 24 | Partial Lean model. 27.5 m Type B limit and wheelbase limits including Schedule II input. | `20260101` / `20260101` | `248842` / `248776` | Resolve Schedule II and evaluate axle spacing and spread. |
| C-24.2, r. 31.1, s. 25 | Partial Lean model. 25 m Type C limit and federal condition for converter dolly. | `20260101` / `20260101` | `248843` / `248777` | Check shared geometry and referenced federal rule. |
| C-24.2, r. 31.1, s. 26 | Partial Lean model. 25 m vehicle transporter and bilingual tractor wheelbase thresholds. | `20260101` / `20260101` | `248844` / `248778` | Resolve bilingual discrepancy and remaining cargo, extension and geometry conditions. |
| C-24.2, r. 31.1, s. 27 | Partial Lean model. 25 m Type 2 transporter and towing-vehicle dimensions. | `20260101` / `20260101` | `248845` / `248779` | Evaluate cargo, extension and trailer specifications. |
| C-24.2, r. 31.1, s. 28 | Partial Lean model. Fallback limits for combinations and component categories. | `20260101` / `20260101` | `248846` / `248780` | Classify under all qualifying statutory dimensions and measurement exclusions. |
| C-24.2, r. 31.1, s. 29 | Partial Lean model. Enumerated exclusions with factual conditions and numeric protrusion limits. | `20260101` / `20260101` | `248847` / `248781` | Determine attachment, equipment use and affected road class. |
| C-24.2, r. 31.1, s. 30 | Partial Lean model. 2.6 m width and three statutory eligibility routes. | `20260101` / `20260101` | `248848` / `248782` | Evaluate individual axle loads and widths and step-deck conditions. |
| C-24.2, r. 31.1, s. 31 | Partial Lean model. 3.75 m for qualifying unloaded grain trailers off autoroutes, 2.6 m otherwise. | `20260101` / `20260101` | `248849` / `248783` | Establish grain use, no load and road type for the wider limit. |
| C-24.2, r. 31.1, s. 32 | Partial Lean model. 7.5 m width for qualifying farm machines off autoroutes. | `20260101` / `20260101` | `248850` / `248784` | Determine ownership, machine type and use. |
| C-24.2, r. 31.1, s. 33 | Partial Lean model. Default 2.5 m trailer or 2.6 m other width. | `20260101` / `20260101` | `248851` / `248785` | Establish that no specific width rule governs. |
| C-24.2, r. 31.1, s. 34 | Partial Lean model. 4.15 m base height, 4.3 m for eligible transporters with unloaded-height limit. | `20260101` / `20260101` | `248852` / `248786` | Resolve section 26 or 27 applicability. |
| C-24.2, r. 31.1, s. 35 | Partial Lean model. Single steering/non-steering classifications, common axis and full-trailer treatment. | `20260101` / `20260101` | `248853` / `248787` | Resolve factual categories and Schedule III classes. |
| C-24.2, r. 31.1, s. 36 | Partial Lean model. Tandem or tridem class preserved under conditions for raised or unloaded axles. | `20260101` / `20260101` | `248854` / `248788` | Verify group type, weather, geometry and scale data. |
| C-24.2, r. 31.1, s. 37 | Partial Lean model. Cab display, separate unloadable axle readings and 5% maximum error. | `20260101` / `20260101` | `248855` / `248789` | Assess system accuracy and applicability. |
| C-24.2, r. 31.1, s. 38 | Partial Lean model. Classification and mass omit the dolly if it has no attached semi-trailer. | `20260101` / `20260101` | `248856` / `248790` | Determine Schedule IV classification from axle configuration. |
| C-24.2, r. 31.1, s. 39 | Partial Lean model. Minimum of adjusted schedule and tire limits with E.1–E.3 rated cap, plus tire exceptions. | `20260101` / `20260101` | `248857` / `248791` | Obtain actual schedule values, adjust under sections 40–44, evaluate tire markings and any contrary proof. |
| C-24.2, r. 31.1, s. 40 | Partial Lean model. Normal-period cap during thaw, rain, erosion or flooding, with FR/EN towing distinction. | `20260101` / `20260101` | `248858` / `248792` | Confirm delivery mode and reason for towing or platform transport, and resolve bilingual reading. |

## Sources and checks

- [French publisher text](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%2031.1#se:21) · [English publisher text](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%2031.1#se:21)
- [Lean model](../../QuebecLaw/HighwaySafety/AxleLoads.lean) · [Checked examples](../../QuebecLaw/HighwaySafety/AxleLoadsExamples.lean)
- Legal review pending. Examples check bilingual differences, shared endpoints, the strict speed limit, the minimum-of-limits calculation and the self-steering tire exception.
