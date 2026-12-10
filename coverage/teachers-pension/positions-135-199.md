# Teachers Pension Plan survivors, deferred pensions, refunds and later provisions

[Chapter coverage](README.md) · [Lean model](../../QuebecLaw/TeachersPension/Provisions135To199.lean) · [Checked examples](../../QuebecLaw/TeachersPension/Provisions135To199Examples.lean)

Positions 135–199 cover ss. 48–85 including decimal insertions. Both XML chapter editions have publisher date June 6, 2025. The separate status listings report the instrument updated to October 15, 2026. The models require independent verification of the version applicable to the case, including the service, dates, relevant pension rules and factual inputs. Numerical calculations assume consistent units. A predicate for one section does not determine an individual entitlement by itself.

| Record | Status | Publisher dates FR / EN | XML IDs FR / EN | Modeled scope or disposition |
| --- | --- | --- | --- | --- |
| R-11, s. 48 | Partial model | `19990401` / `19990401` | `109354` / `109152` | Pays a child under 18 through the person on whom the child depends. Starting date tracks the actual or hypothetical spouse's entitlement or month after death of the spouse receiving a pension. |
| R-11, s. 49 | Partial model | `19990401` / `19990401` | `109355` / `109153` | Runs until first day of month following loss of entitlement. Calendar endpoint supplied as fact. |
| R-11, s. 50 | Partial model | `20220608` / `20010621` | `109356` / `109154` | Deferred-only entitlement after ten years, with listed transfers and R-10 transfer agreement exceptions. |
| R-11, s. 51 | Partial model | `20000616` / `20000616` | `109357` / `109155` | Archived age, disability and Assembly routes. Deemed retirement and applicable constitutional override under s. 78.1 require independent verification. |
| R-11, s. 52 | Partial model | `19990401` / `19990401` | `109358` / `109156` | Recognizes untransferred credits and repayment on acquisition of Assembly pension. Separate pre-1992 payment timing follows receipt or qualifying election. |
| R-11, s. 53 | Partial historical model | `19990401` / `19990401` | `109359` / `109157` | Legacy eligibility for 20 years, including three in final five, payable from age 56. |
| R-11, s. 54 | Partial model | `19990401` / `19990401` | `109360` / `109158` | Re-entry cancels deferred pension and adds new service to existing credited service. |
| R-11, s. 55 | Partial model | `19990401` / `19990401` | `109361` / `109159` | Same amount computation as ordinary pension and lifetime payment. |
| R-11, s. 56 | Partial model | `19990401` / `19990401` | `109362` / `109160` | Contribution refund gate. Death routing is spouse before successors, subject to the applicable rules including s. 57. |
| R-11, s. 57 | Partial model | `20020614` / `20020614` | `109363` / `109161` | Successor reimbursement in covered death cases. |
| R-11, s. 57.1 | Partial model | `20020614` / `20020614` | `109428` / `109226` | Difference payable to successors at cessation of last entitled pension, subject to ss. 58–60. |
| R-11, s. 58 | Partial model | `19990401` / `19990401` | `109364` / `109162` | Refund-base inclusions and exclusions, including qualifying interest, excess post-1986 deductions and previously refunded actuarial-transfer surplus. Subject to targeted statutory classification. |
| R-11, s. 59 | Partial model | `20220608` / `19990401` | `109365` / `109163` | No ordinary refund interest except transfer under qualifying s. 158 agreement. Distinct from accrued interest categories in contribution base. |
| R-11, s. 60 | Partial model | `19990401` / `19990401` | `109366` / `109164` | Subtracts benefits already paid under this plan and eligible other plans without actuarially equivalent service transfer, using nonnegative amounts. |
| R-11, s. 60.1 | Partial model | `20160101` / `20160101` | `109367` / `109165` | Refund application on prescribed form filed with Retraite Québec. |
| R-11, s. 60.2 | Partial model | `20160101` / `20160101` | `109433` / `109231` | All-benefits written waiver/revocation notice before death. Separate cancellation upon no qualifying refund to successors, with hypothetical no-child/known-data computation and Civil Code art. 415 rule requiring review. |
| R-11, s. 61 | Partial model | `20220608` / `19990401` | `109368` / `109166` | Concurrent holding of covered position and pension from age 65 before year-end transition at 69. R-10 ss. 61–72 with adaptations and separate latest payment date. |
| R-11, s. 62 | Partial model | `19990401` / `19990401` | `109369` / `109167` | Up to 90 qualifying unpaid contributory days, subject to opt-out and actuarial transfer exclusion. |
| R-11, s. 62.1 | Partial model | `20220608` / `19990401` | `109370` / `109168` | Adds specified former-plan and transferable service for entitlement only, preserving anti-duplication conditions. |
| R-11, s. 63 | Partial model | `20220608` / `20111102` | `109371` / `109169` | Three statutory service periods and applicable rates, encoded in twice-basis-points to preserve exact half rates. Deferred commencement and most advantageous allocation across unused credited years remain external. |
| R-11, s. 64 | Partial model | `19990401` / `19990401` | `109372` / `109170` | First index increment proportional to paid or payable days in relevant cessation, death or deferred retirement year. Exact whole-unit equality, with rounding external. |
| R-11, s. 65 | Partial model | `20100101` / `20100101` | `109373` / `109171` | Legacy minimum floor gate and s. 33.2 restriction. The indexed $2,740 base and QPP offsets and pre-1992 credited-service fraction require separate arithmetic and appropriate legal dates. |
| R-11, s. 66 | Partial model | `20160101` / `20160101` | `109374` / `109172` | Discretionary actuarial cash-out gate under annually indexed $811 base, excluding children, s. 61(1) beneficiaries and specified disability pensions under 65. |
| R-11, s. 66.1 | Partial historical model | `19990401` / `19990401` | `109375` / `109173` | 1997 application and retirement window plus earlier employer agreement or qualifying waiver condition. |
| R-11, s. 66.2 | Partial historical model | `19990401` / `19990401` | `109376` / `109174` | Later of July 2 and 30 days after receiving estimate if requested within 30 days of receiving benefit statement. Later regulatory cases remain facts. |
| R-11, s. 66.3 | Partial historical model | `19990401` / `19990401` | `109377` / `109175` | General July 2 sunset with accrued-use and subdivision exceptions, all subject to independently verified scope. |
| R-11, s. 66.4 | Partial historical model | `19990401` / `19990401` | `109378` / `109176` | Temporary factor-80 eligibility and minimum age 55. |
| R-11, s. 66.5 | Partial historical model | `19990401` / `19990401` | `109379` / `109177` | Lifetime reduction 0.25% per relevant month. Applicable month count ends at earliest otherwise unreduced retirement date. |
| R-11, s. 66.6 | Partial historical model | `19990401` / `19990401` | `109380` / `109178` | Spousal pension computed as if retired on death. |
| R-11, s. 66.7 | Partial historical model | `20220608` / `20070601` | `109381` / `109179` | Historical valuation mandate by Oct. 31, 1998 for added commitments and waived actuarial reductions. |
| R-11, s. 67 | Partial model | `20220608` / `20080101` | `109382` / `109180` | Continued payment while eligible employment falls under civil service, government employees or management plan. |
| R-11, s. 68 | Partial model | `20220608` / `20010621` | `109383` / `109181` | Ceases first day of month after disability basis ends. Subsequent participation in other named plans requires separate classification. |
| R-11, s. 69 | Repealed | `20080101` / `20080101` | `109384` / `109182` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 109. |
| R-11, s. 70 | Repealed | `20080101` / `20080101` | `109385` / `109183` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 109. |
| R-11, s. 71 | Repealed | `20080101` / `20080101` | `109386` / `109184` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 109. |
| R-11, s. 72 | Repealed | `20080101` / `20080101` | `109387` / `109185` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 109. |
| R-11, s. 72.1 | Partial model | `20160101` / `20160101` | `109388` / `109186` | Pension valuation statement for qualifying proceedings, mediation or notarial dissolution. Requires Retraite Québec application under prescribed terms. |
| R-11, s. 72.1.1 | Partial model | `20190101` / `20190101` | `237706` / `237707` | Voluntary partition in 12 months, relationship or child conditions, and cap of half accrued value. Separate statement at cessation date remains available on qualifying application. |
| R-11, s. 72.2 | Partial model | `20220608` / `20020624` | `109389` / `109187` | Prescribed rules/methods and appropriate cessation, institution of proceedings or notarized date. |
| R-11, s. 72.3 | Partial model | `20160101` / `20160101` | `109390` / `109188` | Payment on prescribed application. Payment conditions and interest may be set by regulation. |
| R-11, s. 72.4 | Partial model | `19990401` / `19990401` | `109391` / `109189` | Partition payments, interest and constituted benefits inalienable and unseizable. |
| R-11, s. 72.5 | Partial model | `19990401` / `19990401` | `109392` / `109190` | Applicable sums reduced after payment to spouse, including s. 65 sums. Prescribed actuarial reduction supplied externally. |
| R-11, s. 72.6 | Partial model | `19990401` / `19990401` | `109393` / `109191` | Spouse obtaining covered partition loses other spousal benefits, except on resumption of cohabitation. |
| R-11, s. 72.7 | Partial model | `20220608` / `20160101` | `109394` / `109192` | R-10 appeal chapter excludes valuation and establishment decisions. Other chapter decisions may be challenged by statutorily eligible persons under plan procedure. |
| R-11, s. 73 | Partial model | `20220608` / `20190101` | `109395` / `109193` | Delegated power after consultation. The s. 73(4.2) suspension power has paired July 1, 1990 nested commencement and separate guarded predicate. Other listed heads and commencement remain independent facts. Paired metadata dates: para. 3 January 1, 1987, paras. 3.1–3.2 January 1, 1992, para. 4.2 July 1, 1990, and para. 7 repeal July 1, 1987. Paras. 4.1, 5, 7 and 10 are marked repealed in both editions. |
| R-11, s. 74 | Repealed | `19990401` / `19990401` | `109396` / `109194` | Both editions mark repeal. Last cited authority: S.Q. 1987, c. 47, s. 114. |
| R-11, s. 75 | Partial model | `19990401` / `19990401` | `109397` / `109195` | Schedule amendment by order with up to twelve months' retroactivity. |
| R-11, s. 75.1 | Partial model | `20190101` / `20190101` | `109423` / `109221` | Supplementary plan authority. Civil Union/marriage patrimony, extension to other spouses, unseizability, and 12-month retroactivity subject to the provision's detailed conditions. |
| R-11, s. 76 | Repealed | `20020614` / `20020614` | `109398` / `109196` | Both editions mark repeal. Last cited authority: S.Q. 2002, c. 30, s. 88. Subject to the s. 80.1 continuation of the May 31, 2001 version for specified redemptions. |
| R-11, s. 76.1 | Repealed | `20020614` / `20020614` | `109399` / `109197` | Both editions mark repeal. Last cited authority: S.Q. 2002, c. 30, s. 88. Subject to the s. 80.1 continuation of the May 31, 2001 version for specified redemptions. |
| R-11, s. 76.2 | Partial historical model | `20020614` / `20020614` | `109400` / `109198` | Legacy leave credit 90 or 130 contributory days with distinct date and first-branch contribution history. Refund of prior first-branch purchase contributions without interest and fractional days remain open. |
| R-11, s. 77 | Partial model | `19990401` / `19990401` | `109401` / `109199` | Plan sums inalienable and unseizable under this provision. |
| R-11, s. 78 | Partial model | `20070601` / `20070601` | `109402` / `109200` | Contributions to and statutory expenditure from Consolidated Revenue Fund. |
| R-11, s. 78.1 | Partial model | `20250101` / `20250101` | `109403` / `109201` | Textual override limited to ss. 28, 32 and 51 against Quebec Charter s. 10 or Constitution Act, 1982 s. 15. Special s. 28 start dates and verified legal effect required. |
| R-11, s. 79 | Repealed | `19990401` / `19990401` | `109404` / `109202` | Both editions mark repeal. Last cited authority: S.Q. 1990, c. 32, s. 35. |
| R-11, s. 80 | Repealed | `20020614` / `20020614` | `109405` / `109203` | Both editions mark repeal. Last cited authority: S.Q. 2002, c. 30, s. 88. Subject to the s. 80.1 continuation of the May 31, 2001 version for specified redemptions. |
| R-11, s. 80.1 | Partial historical model | `20220608` / `20020614` | `109429` / `109227` | Continues historical May 31, 2001 versions of ss. 10.1, 21, 22, 76, 76.1 and 80 for qualifying redemption, with Schedule VII interest exception and s. 22.0.1 exclusion. |
| R-11, s. 81 | Partial historical model | `19990401` / `19990401` | `109406` / `109204` | Specified s. 37 wording effective July 1, 1970. |
| R-11, s. 82 | Partial historical model | `20100101` / `20100101` | `109407` / `109205` | Applies pre-2010 ss. 35 and 38 in historical windows. Teacher vs survivor date branches are supplied facts. Other pensions use pre-July 1983 s. 8. |
| R-11, s. 83 | Partial historical model | `19990401` / `19990401` | `109408` / `109206` | Sections 47–48 apply only to pensions payable after June 30, 1983. |
| R-11, s. 83.1 | Partial historical model | `19990401` / `19990401` | `109409` / `109207` | Deems qualifying cessation of participation on the day teacher status ends, despite s. 2.2. |
| R-11, s. 83.2 | Repealed | `20080101` / `20080101` | `109410` / `109208` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 111. |
| R-11, s. 83.3 | Repealed | `20080101` / `20080101` | `109411` / `109209` | Both editions mark repeal. Last cited authority: S.Q. 2007, c. 43, s. 111. |
| R-11, s. 84 | Partial model | `19990401` / `19990401` | `109412` / `109210` | Government designates minister. Editorial note cites O.C. 626-2026 of April 29, 2026, after chapter publisher date. |
| R-11, s. 85 | Ceased to have effect | `19990401` / `19990401` | `109413` / `109211` | Both editions record cessation on July 1, 1988. |

[French chapter](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-11#se:48) · [English chapter](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-11#se:48) · [Schedule coverage](schedules.md)
