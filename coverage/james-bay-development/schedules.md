# Territory description and repeal

Both D-8.0.1 schedules have partial models based on the December 29, 2023 French and English XML editions. The paired official status files report D-8.0.1 as updated October 15, 2026, while the inventory title fields include a repeal label. The schedule’s repeal clause identifies predecessor D-8. Legal review remains pending.

[Lean models](../../QuebecLaw/JamesBayDevelopment/Schedules.lean) · [Checked examples](../../QuebecLaw/JamesBayDevelopment/SchedulesExamples.lean) · [French Act](https://www.legisquebec.gouv.qc.ca/fr/document/lc/D-8.0.1) · [English Act](https://www.legisquebec.gouv.qc.ca/en/document/cs/D-8.0.1)

| Provision | Status | Scope and remaining work | XML code | French ID / date | English ID / date |
| --- | --- | --- | --- | --- | --- |
| D-8.0.1, Schedule | Partial | `withinScheduleTerritory` models the bounds of the territory referenced by §2: 49°00′ and 55°00′ north as a closed interval in whole arc minutes, west by Québec’s west boundary, and east by the electoral districts of Roberval, Dubuc and Saguenay and the northerly extension of Saguenay’s west boundary. The west and east boundary tests use verified inputs. Historical district geometry and finer geographic precision remain open. | `sc-nb:1` | `18053` / `19990401` | `17968` / `19990401` |
| D-8.0.1, Repeal Schedule | Partial | `formerChapterD8VersionDate` identifies D-8 as in force April 1, 2002. `formerChapterD8RepealTriggered` applies the schedule’s trigger under R-3 §9, the coming into force of D-8.2 of the Revised Statutes. The official status files report D-8 repealed April 1, 2002 and D-8.2 repealed January 1, 2014. Historical application and verification of the original D-8.2 commencement instrument remain open. | `sc-nb:2` | `18054` / `20030106` | `17969` / `20030106` |
