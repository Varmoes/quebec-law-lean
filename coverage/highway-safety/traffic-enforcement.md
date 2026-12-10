# Traffic fines and enforcement

This topic covers *Highway Safety Code* (CQLR, c. C-24.2) positions 833–859, sections 509.1–518 including inserts. Both archived editions agree on the section identifiers. Version dates differ at sections 511.1 and 512.0.1, where the English edition cites an additional amending act. Section 515 is repealed, and section 513.1 has a whole-section placeholder 9999-01-01 in both editions and is not in force. The remaining 25 entries have partial operative models. Fine formulas use legally classified counts and circumstances. Legal review remains pending.

- [Lean model](../../QuebecLaw/HighwaySafety/TrafficEnforcement.lean)
- [Checked examples](../../QuebecLaw/HighwaySafety/TrafficEnforcementExamples.lean)
- [Official French source](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-24.2#se:509_1)
- [Official English source](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-24.2#se:509_1)

| Provision | Status and modeled scope | XML date-eev (FR / EN) | XML full-id (FR / EN) | Remaining work |
| --- | --- | --- | --- | --- |
| C-24.2, s. 509.1 | Partial model. Fine range for contravention of section 474. | `19990401` / `19990401` | `8619` / `7482` | Verify scope and offence proof. |
| C-24.2, s. 509.2 | Partial model. Fine range for contravention of section 417.2. | `20091204` / `20091204` | `9065` / `7928` | Verify toll liability and facts. |
| C-24.2, s. 509.2.1 | Partial model. Fine range for motorcycle or moped owner contravening section 484.1. | `20190703` / `20190703` | `234355` / `234393` | Verify vehicle, owner and underlying violation. |
| C-24.2, s. 509.2.2 | Partial model. Fine range and doubled minimum on repeat driver offence under section 443.1. | `20180630` / `20180630` | `234356` / `234394` | Verify first or subsequent offence classification. |
| C-24.2, s. 509.3 | Partial model. Fine range for section 434.0.1 contravention. | `20110310` / `20110310` | `9088` / `7951` | Verify underlying prohibition. |
| C-24.2, s. 509.4 | Partial model. Fine range for a driver contravening section 359.0.1. | `20240601` / `20240601` | `270485` / `270487` | Verify driver role and underlying prohibition. |
| C-24.2, s. 510 | Partial model. Ordinary range and special school transport, heavy vehicle and under-16 motorcycle or moped passenger branches. | `20240601` / `20240601` | `8620` / `7483` | Classify referenced provisions and paragraphs, cyclist exclusions, repetition and overlap. |
| C-24.2, s. 510.1 | Partial model. Ranges for section 471 paragraphs 1–4 and three regulated severity tiers for paragraph 4. | `19990401` / `19990401` | `8621` / `7484` | Verify assigned regulatory seriousness. |
| C-24.2, s. 511 | Partial model. Different ranges for driver and other occupant. | `19990401` / `19990401` | `8622` / `7485` | Verify actor and section 443 violation. |
| C-24.2, s. 511.0.1 | Partial model. Fine range for motorcycle or moped driver contravening section 484.3. | `20190703` / `20190703` | `241471` / `241475` | Verify applicable class and violation. |
| C-24.2, s. 511.1 | Partial model. Ordinary and repeat range and discretionary confiscation with notice or presence exception. | `20000701` / `20010203` | `8955` / `7818` | Verify seizure, offence repetition and official version-history differences. |
| C-24.2, s. 511.2 | Partial model. Fine range for road vehicle driver contravening section 470.1. | `20010203` / `20010203` | `8958` / `7821` | Verify driver and violation. |
| C-24.2, s. 512 | Partial model. Ordinary range and distinct section 468(2) driver range. | `20180518` / `20180518` | `8623` / `7486` | Classify the contravention and role. |
| C-24.2, s. 512.0.1 | Partial model. Fine ranges by repetition and participation in planning, organization or direction, and confiscation safeguards. | `20000701` / `20010203` | `8956` / `7819` | Verify proven role, seizure, notice and both version histories. |
| C-24.2, s. 512.1 | Partial model. Fine range for section 333 violation. | `19990401` / `19990401` | `8624` / `7487` | Verify underlying clause application. |
| C-24.2, s. 513 | Partial model. Ranges by seriousness and role, ordinary condition ranges and specified dimensional and weight formulas. | `20000401` / `20000401` | `8625` / `7488` | Verify excess units and tariff branches, including cross-reference to section 517.1 and other special-permit conditions. |
| C-24.2, s. 513.1 | Not in force. Fine range has an explicit independently verified commencement guard. | `19990401` / `19990401` | `8626` / `7489` | Confirm commencement of this section and the base obligation before application. |
| C-24.2, s. 514 | Partial model. Fine range for sections 456 and 457. | `19990401` / `19990401` | `8627` / `7490` | Verify offence basis. |
| C-24.2, s. 514.1 | Partial model. Fine range for driving a vehicle impounded under one of three listed provisions. | `20120630` / `20120630` | `9117` / `7980` | Confirm vehicle and qualifying impound order. |
| C-24.2, s. 515 | Repealed. Both archived editions have repeal text. | `20001214` / `20001214` | `8628` / `7491` | Historical operative text not in the archived consolidation. |
| C-24.2, s. 516 | Partial model. Base fine and rate for each speed-excess tier, plus a threshold for section 303.2 doubling. | `20240601` / `20240601` | `8629` / `7492` | Verify covered offence, chargeable increments and rounding and multiplier interactions. |
| C-24.2, s. 516.1 | Partial model. Excess category by posted speed and doubling or tripling given qualifying prior convictions. | `20101210` / `20101210` | `9031` / `7894` | Verify conviction dates; preserve the statutory 100 km/h minimum for the top band. |
| C-24.2, s. 516.2 | Partial model. School-zone period doubling through 39 km/h excess, with section 303.1 sign exception. | `20220725` / `20220725` | `241874` / `241875` | Verify school zone, prescribed period, sign and base fine. |
| C-24.2, s. 517 | Partial model. Fine range for section 464 drivers. | `20080612` / `20080612` | `8630` / `7493` | Verify vehicle and contravention. |
| C-24.2, s. 517.1 | Partial model. Dimensional, axle-only and total loaded mass penalty components, plus signed bridge or viaduct doubling conditions. | `20110109` / `20110109` | `8631` / `7494` | Verify authorized limits, special restrictions, rounded units and application of loaded-mass bands. |
| C-24.2, s. 517.2 | Partial model. Full-load and written-information gates, understatement branch and offset of reduced fine. | `20071001` / `20071001` | `8632` / `7495` | Verify actual offence, proof of knowledge, calculation and rounding of reduced penalty, special permit provisions and documentary evidence. |
| C-24.2, s. 518 | Partial model. Repeat fine for same vehicle within twelve months of first conviction and ten-day weighing certificate response. | `19990401` / `19990401` | `8633` / `7496` | Verify conviction, vehicle identity, register discrepancy and weighing proof. |
