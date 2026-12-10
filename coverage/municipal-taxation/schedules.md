# Municipal legislative repeals and predecessor repeal

[Schedule A municipality index](schedule-a-municipal-index.md)

The January 1, 2026 French and English F-2.1 editions contain two paired schedule records. Both have partial models. The official status files list F-2.1 as updated October 15, 2026, while the inventory titles carry a repeal label. The repeal schedules identify provisions of the predecessor annual Act. Legal review remains pending.

[Lean models](../../QuebecLaw/MunicipalTaxation/Schedules.lean) · [Checked examples](../../QuebecLaw/MunicipalTaxation/SchedulesExamples.lean) · [French statute](https://www.legisquebec.gouv.qc.ca/fr/document/lc/F-2.1) · [English statute](https://www.legisquebec.gouv.qc.ca/en/document/cs/F-2.1)

| Provision | Status | Scope and remaining work | XML code | French ID / date | English ID / date |
| --- | --- | --- | --- | --- | --- |
| F-2.1, Schedule A | Partial | Both editions contain 64 municipality entries. `municipalLegislationRepealedToScheduledExtent` captures §487, and `scheduleASelectedRepeal` encodes the first three entries and the initial 1938 Act line of the fourth. The modeled entries distinguish Arthabaska §24(b)–(d) from full sections 25–41. Remaining municipalities, other Asbestos entries, version-specific replacements and partial-provision descriptions remain open. | `sc-nb:1` | `201433` / `19990401` | `200498` / `19990401` |
| F-2.1, Repeal Schedules | Partial | `initialPredecessorRepealed` and `initialRepealException` preserve the complete exception list to repeal of S.Q. 1979, c. 72 as in force November 1, 1980, including exactly §463 paragraphs 1–3, upon F-2.1 coming into force. `updatePredecessorSectionRepealed` captures the listed sections of the January 1, 1984 predecessor version repealed at commencement of that update. Both clauses operate under R-3 §17. Calendar confirmation of each consolidation trigger and legal application to historical facts remain open. | `sc-nb:2` | `201434` / `19990401` | `200499` / `19990401` |
