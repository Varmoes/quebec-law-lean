# Authorized investments and repeal

The French and English G-1.031 XML archive editions are dated November 29, 2024. Both schedules have partial models with checked examples. The investment model uses externally classified legal, financial and accounting facts and covers each of the 19 paragraphs. Legal review remains pending.

[Lean models](../../QuebecLaw/CreeNationGovernment/Schedules.lean) · [Checked examples](../../QuebecLaw/CreeNationGovernment/SchedulesExamples.lean) · [French Act](https://www.legisquebec.gouv.qc.ca/fr/document/lc/G-1.031) · [English Act](https://www.legisquebec.gouv.qc.ca/en/document/cs/G-1.031)

| Provision | Status | Scope and remaining work | XML code | French ID / date | English ID / date |
| --- | --- | --- | --- | --- | --- |
| G-1.031, Schedule 1 | Partial | Section 68 authorized investments. Separate eligibility, restrictions, exceptions and default tests for paragraphs 1–19. Aggregating portfolio entries, handling transactions and resolving statutory priority in particular cases remain open. | `sc-nb:1` | `136744` / `20200615` | `136596` / `20200615` |
| G-1.031, Schedule 2 | Partial | Repeal under R-3 §17 of S.Q. 1978, c. 89 as in force June 1, 1979, effective when A-6.1 of the Revised Statutes came into force. `repealTriggered` and `repealedChapterVersionDate` preserve trigger and targeted version separately. Calendar date of the trigger and historical consequences remain open. | `sc-nb:2` | `136745` / `19990401` | `136597` / `19990401` |

## Authorized investment clauses

| Paragraph | Lean scope | Remaining work |
| --- | --- | --- |
| 1 | `ListedDebtCounterparty` and `paragraph1Debt` encode all named government and institutional classes for issued or guaranteed debt. | Classification of securities, issuers and guarantees. |
| 2 | `paragraph2PublicServiceDebt` requires public authority issuance, a Canadian public-service object and authority to impose a tariff. | Authority and service verification. |
| 3 | `paragraph3SubsidySecuredDebt` requires transfer to a trustee of a Canadian government undertaking covering principal and interest at maturity. | Sufficiency, assignment and maturity verification. |
| 4 | `paragraph4CollateralEligible` and `paragraph4CorporateSecuredDebt` encode collateral classes, first ranking and full coverage. | Portfolio combinations, collateral values and express non-disqualification for extra collateral. |
| 5 | `paragraph5TransportEquipmentFinancing` models trustee financing, qualification of buyer and use, and both security components. | Legal person jurisdiction and transport class are verified inputs. |
| 6 | `paragraph6CorporateDebt` models both branches. `paragraph6EarningsTest` checks 10 times annual interest in total and at least 1.5 times in at least four of five years. `paragraph6MayConsolidate` models the strict majority and minority-interest allowance gates. | Audited earnings, dates, indirect ownership and actual consolidation. |
| 7 | `paragraph7DepositInstruments` models eligible trust-company GICs and the bank or cooperative instruments. | Institution and product verification. |
| 8 | `paragraph8PreferredShares` models five immediately preceding qualifying dividend years or authorized common shares. | Rates, dates and valuation data. |
| 9 | `paragraph9CommonShares` models paid-up shares, the five-year period and alternative dividend or 4% earnings routes. | Calculating available earnings against annual average book value. |
| 10 | `paragraph10LeasedIncomeProperty` models qualifying lease, reasonable return, 85% repayment within the lease and 30 years, and 2% single-property cap. | Cash-flow analysis and land administration powers. |
| 11 | `paragraph11EstablishedIncomeProperty` models the three-year history, projected reasonable return and required repayment as a verified input, remaining economic life, 40-year cutoff and 2% cap. | Verify each prior year independently, including the 85% repayment forecast and remaining useful life. |
| 12 | `paragraph12HousingLoanDebt` models improved Canadian property and qualifying approved or insured housing loans. | Federal or provincial statutory coverage and security verification. |
| 13 | `paragraph13MortgageDebt` models public payment backing or the first-ranking security with 80% value cap. | Appraisal, title and guarantee verification. |
| 14 | `paragraph14ReorganizationExchange` models acceptance of replacement securities in a bona fide compulsory exchange under stated circumstances. | Securities and restructuring qualification. |
| 15 | `paragraph15CommonShareCeiling` encodes the 50% portfolio ceiling. | Book value aggregation. |
| 16 | `paragraph16IncomePropertyCeiling` encodes the 10% portfolio ceiling. | Book value aggregation and paragraph 18 exclusions. |
| 17 | `paragraph17DefaultedDebtBar` models the prohibition on investment of Board-managed funds in debt where either principal or interest is in default. | Default status and interaction with particular acquisition routes. |
| 18 | `paragraph18SecurityLandException` captures the qualifying land securing payment due to the Cree Nation Government. | Connecting acquisition and disposal authority with the exclusion from paragraphs 10, 11 and 16. |
| 19 | `paragraph19OtherInvestment` checks the 7% aggregate and conditional 1% land undertaking ceilings. | Portfolio composition and classification of land into undertakings. |
