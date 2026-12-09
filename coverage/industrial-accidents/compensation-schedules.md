# Compensation and repeal schedules

[Act respecting industrial accidents and occupational diseases](README.md) · [Coverage home](../README.md)

Seven schedules have mechanically checked partial Lean models. Three are repealed. The age-based tables were checked against both official XML editions. The modeled figures are the published base values.

| Schedule | Source identifier | Modeled scope or status | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| I | `sc-nb:1` | Repealed. Inventory only. | `20211006` / `20211006` | Historical occupational disease schedule and replacement regulations. |
| II | `sc-nb:2` | Base dollars for bodily injury compensation, by age. | `19991022` / `19991022` | Apply annual revalorization and determine age and applicable version at manifestation or recurrence. |
| III | `sc-nb:3` | Lump sum death benefit factors by age, in hundredths. | `20090618` / `20090618` | Use spouse age under section 98 and worker age under section 101.1. |
| IV | `sc-nb:4` | Temporary spouse benefit duration in years by age at death. | `19990401` / `19990401` | Calculate payment dates under section 101. |
| V | `sc-nb:5` | Base nursery, hourly home and daily home child-care amounts. Nursery assistance is deducted. | `19990401` / `19990401` | Apply annual revalorization and verify incurred expenses and assistance under section 164. |
| VI | `sc-nb:6` | Repealed. Inventory only. | `19990401` / `19990401` | Historical text and applicability. |
| VII | `sc-nb:7` | Repealed. Inventory only. | `19990401` / `19990401` | Historical text and applicability. |
| VIII | `sc-nb:8` | Redistribution factors by age and beneficiary category, in thousandths. | `19990401` / `19990401` | Apply historical age and pension amounts under section 563. |
| IX | `sc-nb:9` | Smoothing factors by age and beneficiary category, in thousandths. | `19990401` / `19990401` | Apply historical age and pension amounts under section 564. |
| Repeal Schedules | `sc-nb:10` | Two repeal stages and their exact whole-section or paragraph targets. | `20030106` / `20030106` | Determine actual commencement under sections 17 and 9 of chapter R-3 and use the specified historical consolidations. |

- [Lean models](../../QuebecLaw/IndustrialAccidents/CompensationSchedules.lean)
- [Checked examples](../../QuebecLaw/IndustrialAccidents/CompensationSchedulesExamples.lean)

Version applicability and legal review remain open.
