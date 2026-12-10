# Credit assessment agent cost distribution

[Credit Assessment Agents Act](README.md) · [Coverage home](../README.md)

Both numbered sections of the original regulation made by O.C. 1404-2022 on July 6, 2022 have partial Lean models. The regulation was published on July 20, 2022 and came into force on August 4, 2022. This page covers the original Gazette version. Legal review is pending.

- French source, Part 2, vol. 154, no. 29, p. 4698, publication identifier 78066. [Gazette officielle du Québec](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/2229-F.pdf)
- English source, Part 2, vol. 154, no. 29, pp. 2665–2666, publication identifier 105913. The numbered regulation appears on p. 2666. [Gazette officielle du Québec](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/2229-A.pdf)

| Provision | Status | Modeled scope | Gazette locator FR / EN | Remaining work |
|---|---|---|---|---|
| O.C. 1404-2022, s. 1 | Partial | `allocatedCost` multiplies the Government-determined annual costs by the agent’s count divided by the total record count of all agents. `precedingRecordDate` gives the December 31 snapshot date of the preceding year. | p. 4698, 78066 / p. 2666, 105913 | Verify Government amounts under [A-8.2, s. 63](orders-registry-and-administrative-penalties.md), the full agent roster, classification of covered records, and snapshot evidence. Absent agents, duplicate agent keys and zero totals are modeled as unavailable calculations. Monetary rounding is outside the model. |
| O.C. 1404-2022, s. 2 | Partial | `originalCommencementDate` and `originalTextCommenced` encode August 4, 2022, the fifteenth day following the original publication date. | p. 4698, 78066 / p. 2666, 105913 | Verify the applicable regulatory version for the period at issue. Date inputs assume valid Gregorian dates. |

The adjacent O.C. 1405-2022 separately determines the costs for 2022–2023, 2023–2024 and 2024–2025. The original distribution regulation takes the Government-determined amount as an input.

[Lean model](../../QuebecLaw/CreditAssessment/CostDistributionRegulation.lean) · [Checked examples](../../QuebecLaw/CreditAssessment/CostDistributionRegulationExamples.lean)
