# Motorcycle and moped sound emissions

[Highway safety](README.md) · [Coverage home](../README.md)

The archive marks C-24.2, r. 9.001 in force in both editions, with publisher date July 3, 2019. Sections 1–10 have partial models. Both editions omit section 11. The regulation has no separately numbered schedules. Sections 2 and 6 contain inline tables.

| Provision | Status | Modeled scope | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- | --- |
| C-24.2, r. 9.001, s. 1 | Partially modeled | `isMeasurementSeries`. Models shared meter, place, day, officers and measurement conditions. | `20190703` / `20190703` | `217495` / `217483` | Model the remaining definitions and international standards. |
| C-24.2, r. 9.001, s. 2 | Partially modeled | `soundLimit`, `exceedsSoundLimit`. Models all four inline table values and the strict exceedance test. | `20190703` / `20190703` | `217496` / `217484` | Support fractional readings and establish how evidentiary measurements are accepted. |
| C-24.2, r. 9.001, s. 3 | Partially modeled | `selectMethod`. Models the constant-speed, variable-speed and idle fallback order. | `20190703` / `20190703` | `217497` / `217485` | Model stationary vehicle and operating temperature prerequisites. |
| C-24.2, r. 9.001, s. 4 | Partially modeled | `cooperationComplies`. Models the driver's duty to cooperate on an officer's request using independently assessed preparation and method requirements. | `20190703` / `20190703` | `217498` / `217486` | Formalize the statutory subclasses, preparation and the duration criteria. |
| C-24.2, r. 9.001, s. 5 | Partially modeled | `tachometerVerificationComplies`. Models the external tachometer requirement for non-idle methods and the fallback when external verification is impossible. | `20190703` / `20190703` | `217499` / `217487` | Link instrument compliance with section 9. |
| C-24.2, r. 9.001, s. 6 | Partially modeled | `neutralMotorcycleTargetRpm`, `automaticOrMopedTargetRpm`, `withinTargetTolerance`. Models both inline tables and the inclusive tolerance. | `20190703` / `20190703` | `217500` / `217488` | Verify actual transmission and vehicle class. |
| C-24.2, r. 9.001, s. 7 | Partially modeled | `soundMeterUseComplies`. Requires a section 9(1)-compliant meter. | `20190703` / `20190703` | `217501` / `217489` | Compose with specific section 9 criteria. |
| C-24.2, r. 9.001, s. 8 | Partially modeled | `calibrationChecksComply`. Models immediate checks and the maximum interval during a longer series. | `20190703` / `20190703` | `217502` / `217490` | Model the series clock with sub-minute precision and independently verify instrument compliance. |
| C-24.2, r. 9.001, s. 9 | Partially modeled | `instrumentsComply`. Models the classes of instrument requirements and the exclusion of prohibited calibration devices. | `20190703` / `20190703` | `217503` / `217491` | Represent technical standards and external evidence of calibration and measurement capability. |
| C-24.2, r. 9.001, s. 10 | Partially modeled | `verificationIntervalMonths`, `laboratoryVerificationComplies`. Models traceable laboratory checks, manufacturer intervals and fallback intervals by instrument. | `20190703` / `20190703` | `217504` / `217492` | Use actual dates with calendar-month calculations. |
| C-24.2, r. 9.001, s. 11 | Omitted | Both archived editions carry the omission marker. | `20190703` / `20190703` | `217505` / `217493` | Retrieve the original text from the adopting instrument if needed. |

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%209.001) · [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%209.001) · [Lean model](../../QuebecLaw/HighwaySafety/MotorcycleSoundEmissions.lean) · [Checked examples](../../QuebecLaw/HighwaySafety/MotorcycleSoundEmissionsExamples.lean)

Legal review remains open.
