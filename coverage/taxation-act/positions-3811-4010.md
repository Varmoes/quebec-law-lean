# Corporate credits, minimum tax, bankruptcy and residence changes

[Taxation Act coverage](README.md)

Archive positions 3811–4010 cover sections 776.1.19–785.4, including inserted sections, in both January 1, 2026 XML editions. This range records 122 partial models and 78 repeals.

The models require verification of the applicable edition, tax classification, historical facts, regulations and statutory exceptions. Date comparisons assume valid YYYYMMDD calendar dates. Monetary thresholds in dollars use whole-dollar inputs. Formula models require verified classifications and common units, and exact ratios leave rounding to applicable law. Independent legal review remains pending.

The publisher section dates agree across the two editions.

[Lean models](../../QuebecLaw/TaxationAct/Provisions3811To4010.lean) · [Checked examples](../../QuebecLaw/TaxationAct/Provisions3811To4010Examples.lean)

| Provision | Status and modeled scope | Publisher date FR / EN | XML ID FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| I-3, s. 776.1.19 | Partial Lean model. Positive excess of maximum annual credit over statutory pre-credit tax payable. `unusedCorporateCreditPortion`. | `20151204` / `20151204` | `223317` / `223229` | Compute maximum under section 776.1.20 and statutory exclusions. |
| I-3, s. 776.1.20 | Partial Lean model. Qualified-wage credit rate by starting year and certified proportions, in basis points. `corporateQualifiedWageCreditRate`. | `20260101` / `20260101` | `223318` / `223230` | Qualification certificate, wages and tax payable. |
| I-3, s. 776.1.21 | Partial Lean model. Twenty preceding and conditionally three following taxation years. `corporateWageCreditCarryWindows`. | `20151204` / `20151204` | `223319` / `223231` | Tax payable limit and sequence. |
| I-3, s. 776.1.22 | Partial Lean model. Earlier unused portions applied first. `corporateWageCreditOrdering`. | `20151204` / `20151204` | `223320` / `223232` | Allocation and remaining amount. |
| I-3, s. 776.1.23 | Partial Lean model. Reduces unused wage credits from preceding years by prescribed adjustment. `priorWageCreditRefundReduction`. | `20251028` / `20251028` | `223321` / `223233` | Refunds, payment allocation and formula. |
| I-3, s. 776.1.24 | Partial Lean model. Reduces claim based on following years’ unused wage credits by applicable adjustment. `followingWageCreditRefundReduction`. | `20251028` / `20251028` | `223322` / `223234` | Timing, qualified wages and statutory components. |
| I-3, s. 776.1.25 | Partial Lean model. Limits relevant wage-linked amounts for following-year reduction. `qualifiedWageAttributionThreshold`. | `20151204` / `20151204` | `223323` / `223235` | Attribution and excluded amount rules. |
| I-3, s. 776.1.26 | Partial Lean model. Special deemed year of use for carryover deductions. `wageCreditDeemedOriginYear`. | `20251028` / `20251028` | `223324` / `223236` | Origin-year allocation and aggregate. |
| I-3, s. 776.1.27 | Partial Lean model. Certification threshold for eligible employee of centre. `financialCentreEligibleEmployeeGate`. | `20251028` / `20251028` | `232061` / `232478` | Definitions of qualified wages and certification. |
| I-3, s. 776.1.28 | Partial Lean model. Exact 24% credit on certified qualified centre wages. `financialCentreQualifiedWageCredit`. | `20170208` / `20170208` | `232062` / `232479` | Corporation certificate and return attachments. |
| I-3, s. 776.1.29 | Partial Lean model. Carryover gateway for financial centre unused credits. `financialCentreCreditCarryGate`. | `20170208` / `20170208` | `232063` / `232480` | Prior/following windows and payable tax. |
| I-3, s. 776.1.30 | Partial Lean model. Earlier center credit portions deducted first. `financialCentreCreditOrdering`. | `20170208` / `20170208` | `232064` / `232481` | Year history. |
| I-3, s. 776.1.31 | Partial Lean model. Prior financial center unused credits reduced by statutory adjustment. `financialCentrePriorCreditReduction`. | `20251028` / `20251028` | `232065` / `232482` | Refund connection and computation. |
| I-3, s. 776.1.32 | Partial Lean model. Following-year financial center unused credits reduced by statutory adjustment. `financialCentreLaterCreditReduction`. | `20251028` / `20251028` | `232066` / `232483` | Refund connection and computation. |
| I-3, s. 776.1.33 | Partial Lean model. Qualified wage amount attribution for section 776.1.32. `financialCentreWageRefundAttributionGate`. | `20170208` / `20170208` | `232067` / `232484` | Actual linkage and exclusions. |
| I-3, s. 776.1.34 | Partial Lean model. Carryover tax credit treated according to its source year. `financialCentreCreditDeemedOriginYear`. | `20251028` / `20251028` | `232068` / `232485` | Statutory source matching. |
| I-3, s. 776.1.35 | Partial Lean model. Later of twelve months after filing due date and three months after certificate issue. `financialCentreCreditDocumentDeadline`. | `20170208` / `20170208` | `232069` / `232486` | Required documents, calendar calculation and reassessment obligation. |
| I-3, s. 776.1.36 | Partial Lean model. Authorized investment certificate classification threshold. `authorizedInvestmentCertificateGate`. | `20210604` / `20210604` | `255552` / `255587` | Qualified investor and investment definitions. |
| I-3, s. 776.1.37 | Partial Lean model. Threshold for attributing eligible investments under Title and Part III.6.7. `eligibleInvestmentOwnershipAttribution`. | `20210604` / `20210604` | `255553` / `255588` | Reduction and transfer calculations. |
| I-3, s. 776.1.38 | Partial Lean model. 30% of qualifying investment amount capped at $750,000. `eligibleInvestmentCreditRatio`. | `20210604` / `20210604` | `255554` / `255589` | Filing within twelve months after return due date and documentation. |
| I-3, s. 776.1.39 | Partial Lean model. Prior twenty-year and conditionally three following-year carry windows. `eligibleInvestmentCreditCarryWindows`. | `20210604` / `20210604` | `255555` / `255590` | Eligibility and actual year ordering. |
| I-3, s. 776.1.40 | Partial Lean model. Apply oldest unused investment credits first. `investmentCreditEarliestFirst`. | `20210604` / `20210604` | `255556` / `255591` | Balances and applicable years. |
| I-3, s. 776.1.41 | Partial Lean model. Threshold for statutory adjustment to later-year investment credit carry. `laterYearInvestmentCreditAdjustmentGate`. | `20210604` / `20210604` | `255557` / `255592` | Compute adjustment and operative recovery conditions. |
| I-3, s. 776.1.42 | Partial Lean model. Carryover investment credit treated according to source year. `eligibleInvestmentDeemedCreditYear`. | `20251028` / `20251028` | `273645` / `273683` | Source determination. |
| I-3, s. 776.2 | Repealed under S.Q. 1989, c. 5, s. 129. | `20060301` / `20060301` | `217001` / `210710` | Verify prior wording and applicable savings. |
| I-3, s. 776.3 | Repealed under S.Q. 1989, c. 5, s. 129. | `20060301` / `20060301` | `217002` / `210711` | Verify prior wording and applicable savings. |
| I-3, s. 776.4 | Repealed under S.Q. 1989, c. 5, s. 129. | `20060301` / `20060301` | `217003` / `210712` | Verify prior wording and applicable savings. |
| I-3, s. 776.5 | Repealed under S.Q. 1989, c. 5, s. 129. | `20060301` / `20060301` | `217004` / `210713` | Verify prior wording and applicable savings. |
| I-3, s. 776.5.1 | Repealed under S.Q. 1997, c. 85, s. 172. | `20060301` / `20060301` | `217005` / `210714` | Verify prior wording and applicable savings. |
| I-3, s. 776.6 | Partial Lean model. Individual research credit definition scope. `individualResearchCreditDefinitionGate`. | `20060301` / `20060301` | `217006` / `210715` | Full federal sources and computation. |
| I-3, s. 776.7 | Partial Lean model. Selected security classes used in research-financing Titles V and V.1. `researchFinancingQualifyingSecurityTypes`. | `20060301` / `20060301` | `217007` / `210716` | Full conditions and item definitions. |
| I-3, s. 776.8 | Partial Lean model. Partnership deemed person and fiscal period its taxation year. `partnershipResearchTaxYearDeeming`. | `20060301` / `20060301` | `217008` / `210717` | Application scope. |
| I-3, s. 776.9 | Partial Lean model. Written research financing contract classification threshold. `researchFinancingWrittenContractGate`. | `20060301` / `20060301` | `217009` / `210718` | Eligible conditions and parties. |
| I-3, s. 776.9.1 | Partial Lean model. Qualifying security transition threshold under Titles V and V.1. `replacementResearchSecurityThreshold`. | `20060301` / `20060301` | `217010` / `210719` | Exact exchanges and deemed continuity. |
| I-3, s. 776.9.2 | Partial Lean model. Adds section 776.10 or 776.18 designation consideration to security issue consideration. `designationIncludedInSecurityConsideration`. | `20060301` / `20060301` | `217011` / `210720` | Separate issuer income exclusion includes section 776.19. |
| I-3, s. 776.10 | Partial Lean model. Issuer and qualifying security gate for research designation. `researchSecurityDesignationThreshold`. | `20060301` / `20060301` | `217012` / `210721` | Amount formula and timing. |
| I-3, s. 776.11 | Partial Lean model. No further designation after designation for security. `researchSecurityNoRepeatDesignation`. | `20060301` / `20060301` | `217013` / `210722` | Security identity. |
| I-3, s. 776.12 | Partial Lean model. Trust beneficiary threshold for security/designation allocation. `trustBeneficiaryResearchSecurityThreshold`. | `20060301` / `20060301` | `217014` / `210723` | Trust elections and allocable amount. |
| I-3, s. 776.13 | Partial Lean model. Partnership member threshold for qualifying security allocation. `partnershipMemberResearchSecurityThreshold`. | `20060301` / `20060301` | `217015` / `210724` | Tax year, membership and proportion. |
| I-3, s. 776.14 | Partial Lean model. First holder treatment for qualifying designated securities. `designatedResearchSecurityFirstHolderGate`. | `20060301` / `20060301` | `217016` / `210725` | Income, credit and statutory designation. |
| I-3, s. 776.15 | Partial Lean model. Reduces initial qualifying security cost by designated amount. `designatedResearchSecurityNetCost`. | `20060301` / `20060301` | `217017` / `210726` | Compute statutory reduction. |
| I-3, s. 776.16 | Partial Lean model. Positive excess when statutory reduction exceeds cost. `designatedSecurityExcessInclusionMagnitude`. | `20060301` / `20060301` | `217018` / `210727` | Capital versus income character. |
| I-3, s. 776.17 | Partial Lean model. Individual research credit deduction threshold and aggregate cap. `individualResearchDeductionThreshold`. | `20060301` / `20060301` | `217019` / `210728` | Actual credit amount and carryovers. |
| I-3, s. 776.18 | Partial Lean model. Qualifying corporation first-holder cost adjustment threshold. `corporateFirstHolderResearchThreshold`. | `20060301` / `20060301` | `217020` / `210729` | Amount and designation conditions. |
| I-3, s. 776.19 | Partial Lean model. First holder of share with specified designation receives special cost treatment. `shareFirstHolderDesignationThreshold`. | `20171207` / `20171207` | `217021` / `210730` | Required issuer and formula. |
| I-3, s. 776.20 | Partial Lean model. Positive excess classified as capital gain or ordinary inclusion by property type. `corporateResearchBasisExcessCharacter`. | `20060301` / `20060301` | `217022` / `210731` | Qualifying acquisition and nil cost deeming. |
| I-3, s. 776.21 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217023` / `210732` | Verify prior wording and applicable savings. |
| I-3, s. 776.21.1 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217024` / `210733` | Verify prior wording and applicable savings. |
| I-3, s. 776.22 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217025` / `210734` | Verify prior wording and applicable savings. |
| I-3, s. 776.23 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217026` / `210735` | Verify prior wording and applicable savings. |
| I-3, s. 776.24 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217027` / `210736` | Verify prior wording and applicable savings. |
| I-3, s. 776.24.1 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217028` / `210737` | Verify prior wording and applicable savings. |
| I-3, s. 776.25 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217029` / `210738` | Verify prior wording and applicable savings. |
| I-3, s. 776.26 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217030` / `210739` | Verify prior wording and applicable savings. |
| I-3, s. 776.27 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217031` / `210740` | Verify prior wording and applicable savings. |
| I-3, s. 776.28 | Repealed under S.Q. 1989, c. 5, s. 132. | `20060301` / `20060301` | `217032` / `210741` | Verify prior wording and applicable savings. |
| I-3, s. 776.29 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217033` / `210742` | Verify prior wording and applicable savings. |
| I-3, s. 776.29.1 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217034` / `210743` | Verify prior wording and applicable savings. |
| I-3, s. 776.29.2 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217035` / `210744` | Verify prior wording and applicable savings. |
| I-3, s. 776.30 | Repealed under S.Q. 2003, c. 9, s. 109. | `20060301` / `20060301` | `217036` / `210745` | Verify prior wording and applicable savings. |
| I-3, s. 776.30.1 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217037` / `210746` | Verify prior wording and applicable savings. |
| I-3, s. 776.31 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217038` / `210747` | Verify prior wording and applicable savings. |
| I-3, s. 776.32 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217039` / `210748` | Verify prior wording and applicable savings. |
| I-3, s. 776.32.1 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217040` / `210749` | Verify prior wording and applicable savings. |
| I-3, s. 776.32.2 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217041` / `210750` | Verify prior wording and applicable savings. |
| I-3, s. 776.33 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217042` / `210751` | Verify prior wording and applicable savings. |
| I-3, s. 776.34 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217043` / `210752` | Verify prior wording and applicable savings. |
| I-3, s. 776.35 | Repealed under S.Q. 1997, c. 85, s. 180. | `20060301` / `20060301` | `217044` / `210753` | Verify prior wording and applicable savings. |
| I-3, s. 776.36 | Repealed under S.Q. 1997, c. 85, s. 180. | `20060301` / `20060301` | `217045` / `210754` | Verify prior wording and applicable savings. |
| I-3, s. 776.37 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217046` / `210755` | Verify prior wording and applicable savings. |
| I-3, s. 776.38 | Repealed under S.Q. 2005, c. 1, s. 186. | `20060301` / `20060301` | `217047` / `210756` | Verify prior wording and applicable savings. |
| I-3, s. 776.39 | Repealed under S.Q. 1999, c. 83, s. 114. | `20060301` / `20060301` | `217048` / `210757` | Verify prior wording and applicable savings. |
| I-3, s. 776.40 | Repealed under S.Q. 1999, c. 83, s. 114. | `20060301` / `20060301` | `217049` / `210758` | Verify prior wording and applicable savings. |
| I-3, s. 776.41 | Repealed under S.Q. 1995, c. 63, s. 89. | `20060301` / `20060301` | `217050` / `210759` | Verify prior wording and applicable savings. |
| I-3, s. 776.41.1 | Partial Lean model. Ordinary eligibility depends on relevant spouse status and separation rule. `eligibleSpouseOrdinaryThreshold`. | `20060301` / `20060301` | `217051` / `210760` | Year, deaths, residency and other branches. |
| I-3, s. 776.41.2 | Partial Lean model. Separation must result from breakdown for at least 90 days including relevant date. `separationBreakdownMinimumDays`. | `20060301` / `20060301` | `217052` / `210761` | Exact period evidence. |
| I-3, s. 776.41.3 | Partial Lean model. Special rule where more than one spouse would qualify. `multipleEligibleSpouseCoordinationTrigger`. | `20060301` / `20060301` | `217053` / `210762` | Determine sole eligible individual. |
| I-3, s. 776.41.4 | Partial Lean model. Special definition of taxation year for spouse eligibility. `eligibleSpouseYearReading`. | `20060301` / `20060301` | `217054` / `210763` | Ignored statutory paragraph and effect. |
| I-3, s. 776.41.5 | Partial Lean model. Transfer formula A minus B. `spouseUnusedCreditTransferAmount`. | `20260101` / `20260101` | `217055` / `210764` | Excluded credits, limitations and eligibility. |
| I-3, s. 776.41.6 | Partial Lean model. Special prorating rule for taxpayer under sections 22 or 25. `spousalTransferProrationThreshold`. | `20060301` / `20060301` | `217056` / `210765` | Compute exact proportion. |
| I-3, s. 776.41.7 | Partial Lean model. Adjusted spouse-credit rules for part-year residents. `spousalTransferPartYearResidenceRules`. | `20060301` / `20060301` | `217057` / `210766` | Deductions, comparison and residence periods. |
| I-3, s. 776.41.8 | Partial Lean model. Excludes ordinary spousal deduction in specified nonresident computation. `spousalTransferNonresidentExclusion`. | `20151204` / `20151204` | `217058` / `210767` | Check section 26 status. |
| I-3, s. 776.41.9 | Partial Lean model. Death-year transfer deduction restricted to ordinary return. `spousalTransferDeathReturnGate`. | `20060301` / `20060301` | `217059` / `210768` | Separate election returns. |
| I-3, s. 776.41.10 | Partial Lean model. Special period restriction for bankruptcy-year spousal credit. `spousalTransferBankruptcyPeriodGate`. | `20060301` / `20060301` | `217060` / `210769` | Eligible reporting year and return. |
| I-3, s. 776.41.11 | Partial Lean model. Deemed use in spouse’s own future-year credit calculations. `spouseDeemedUseOfTransferredCredits`. | `20151021` / `20151021` | `217061` / `210770` | Iterate statutory credits in order. |
| I-3, s. 776.41.12 | Partial Lean model. Designation underpinning student transfer. `designatedEducationInstitutionGate`. | `20140105` / `20140105` | `221179` / `221021` | Define eligible student and recognized term. |
| I-3, s. 776.41.13 | Partial Lean model. Special study recognition threshold for major functional deficiency. `majorFunctionalDeficiencyStudyRecognitionGate`. | `20100201` / `20100201` | `221180` / `221022` | Course load and term requirements. |
| I-3, s. 776.41.14 | Partial Lean model. Parent/student credit transfer ceiling A minus B minus C. `parentStudentCreditCeiling`. | `20230926` / `20230926` | `221181` / `221023` | Term-dependent amounts, tax factor and prescribed transfer. |
| I-3, s. 776.41.15 | Partial Lean model. Combined parent deductions constrained by transfer ceiling for same student. `sharedStudentTransferLimit`. | `20090515` / `20090515` | `221182` / `221024` | Multiple recipients and allocation. |
| I-3, s. 776.41.16 | Partial Lean model. Special tax allocation for parent credit. `studentParentCreditProrationThreshold`. | `20090515` / `20090515` | `221183` / `221025` | Fraction and taxable income. |
| I-3, s. 776.41.17 | Partial Lean model. Part-year residence adjustment for parent credit. `studentParentCreditPartYearResidenceGate`. | `20090515` / `20090515` | `221184` / `221026` | Underlying proportion and limitation. |
| I-3, s. 776.41.18 | Partial Lean model. Ordinary parent transfer deduction inapplicable for specified section 26 computation. `studentParentCreditNonresidentExclusion`. | `20151204` / `20151204` | `221185` / `221027` | Nonresident status. |
| I-3, s. 776.41.19 | Partial Lean model. Bankruptcy-year limitation for section 776.41.14 deduction. `studentParentBankruptcyCreditGate`. | `20090515` / `20090515` | `221186` / `221028` | Permitted fiscal return and cap. |
| I-3, s. 776.41.20 | Partial Lean model. Death-year parent credit on ordinary return only. `studentParentDeathCreditGate`. | `20090515` / `20090515` | `221187` / `221029` | Excluded election returns. |
| I-3, s. 776.41.21 | Partial Lean model. Tuition credit transfer to parent or grandparent threshold. `tuitionTransferRecipientGate`. | `20260101` / `20260101` | `221188` / `221030` | Eligible transfer, forms and amounts. |
| I-3, s. 776.41.22 | Partial Lean model. Special taxation proportion for section 776.41.21. `tuitionTransferProrationGate`. | `20090515` / `20090515` | `221189` / `221031` | Compute fraction under referenced sections. |
| I-3, s. 776.41.23 | Partial Lean model. Part-year adjustment for transferred tuition credit. `tuitionTransferPartYearResidenceGate`. | `20090515` / `20090515` | `221190` / `221032` | Residence adjustments and computation. |
| I-3, s. 776.41.24 | Partial Lean model. Excludes section 776.41.21 for specified nonresident computation. `tuitionTransferNonresidentExclusion`. | `20151204` / `20151204` | `221191` / `221033` | Residence and income classification. |
| I-3, s. 776.41.25 | Partial Lean model. Bankruptcy-year limitation for tuition transfer. `tuitionTransferBankruptcyGate`. | `20090515` / `20090515` | `221192` / `221034` | Return and amount cap. |
| I-3, s. 776.41.26 | Partial Lean model. Death-year tuition transfer restricted to ordinary return. `tuitionTransferDeathGate`. | `20090515` / `20090515` | `221193` / `221035` | Separate election return exclusions. |
| I-3, s. 776.42 | Partial Lean model. Minimum tax rule when otherwise payable tax is below minimum. `minimumTaxOtherwiseShortfallGate`. | `20151021` / `20151021` | `217062` / `210771` | Section 766.3.7 and exact liability. |
| I-3, s. 776.43 | Partial Lean model. Extends minimum tax to specified residence classes. `minimumTaxSpecialResidenceScope`. | `20151021` / `20151021` | `217063` / `210772` | Tax allocation and adapted formula. |
| I-3, s. 776.44 | Repealed under S.Q. 2005, c. 23, s. 112. | `20060301` / `20060301` | `217064` / `210773` | Verify prior wording and applicable savings. |
| I-3, s. 776.45 | Partial Lean model. Excludes specified separate returns from minimum tax. `minimumTaxExcludedSeparateReturn`. | `20251212` / `20251212` | `217065` / `210774` | Full exclusions. |
| I-3, s. 776.46 | Partial Lean model. Minimum tax formula multiplied by 10,000 for exact calculation. `minimumTaxFormulaScaled`. Includes the specified year-by-year rate table. | `20251212` / `20251212` | `217066` / `210775` | Rates by year and statutory exemption inputs. |
| I-3, s. 776.46.1 | Partial Lean model. Annual indexation of $175,000 base exemption after 2024. `minimumTaxExemptionIndexationScope`. | `20251212` / `20251212` | `273764` / `273777` | Québec CPI inputs and statutory rounding. |
| I-3, s. 776.47 | Repealed under S.Q. 2017, c. 1, s. 236. | `20170208` / `20170208` | `217067` / `210776` | Verify prior wording and applicable savings. |
| I-3, s. 776.48 | Repealed under S.Q. 2017, c. 1, s. 236. | `20170208` / `20170208` | `217068` / `210777` | Verify prior wording and applicable savings. |
| I-3, s. 776.49 | Repealed under S.Q. 2017, c. 1, s. 236. | `20170208` / `20170208` | `217069` / `210778` | Verify prior wording and applicable savings. |
| I-3, s. 776.50 | Partial Lean model. Rental/lease property categories use prescribed classifications. `minimumTaxRentalPropertyClassification`. | `20090604` / `20090604` | `217070` / `210779` | Other definitions. |
| I-3, s. 776.51 | Partial Lean model. Counterfactual taxable income under minimum tax adjustments. `minimumTaxAdjustedIncomeScope`. | `20060301` / `20060301` | `217071` / `210780` | Complete adjustments and nonresident bases. |
| I-3, s. 776.52 | Repealed under S.Q. 2001, c. 53, s. 153. | `20060301` / `20060301` | `217072` / `210781` | Verify prior wording and applicable savings. |
| I-3, s. 776.53 | Partial Lean model. Initial qualification for minimum-tax rental deductions adjustment. `minimumTaxRentalDeductionThreshold`. | `20060301` / `20060301` | `217073` / `210782` | Income and expense netting. |
| I-3, s. 776.54 | Partial Lean model. Scope of second property deduction adjustment. `minimumTaxLeasingDeductionThreshold`. | `20090604` / `20090604` | `217074` / `210783` | Precise property, inputs and limits. |
| I-3, s. 776.54.1 | Partial Lean model. Positive excess for section 726.3 qualified investment component. `minimumTaxInvestmentDeductionExcess`. | `20171207` / `20171207` | `217075` / `210784` | Alternate 726.4 and 726.4.0.1 branches. |
| I-3, s. 776.55 | Partial Lean model. Scope of specified resource deductions in adjusted taxable income. `minimumTaxResourceDeductionThreshold`. | `20060301` / `20060301` | `217076` / `210785` | Exact net limits. |
| I-3, s. 776.55.1 | Partial Lean model. Fiscal-period gate for first partnership deduction adjustment. `minimumTaxPartnershipAdjustmentThreshold`. | `20151026` / `20151026` | `217077` / `210786` | Amount and special membership. |
| I-3, s. 776.55.2 | Partial Lean model. Partnership resource adjustment gate within qualifying fiscal period. `minimumTaxPartnershipResourceAdjustmentThreshold`. | `20090515` / `20090515` | `217078` / `210787` | Exceptions, amounts and at-risk rules. |
| I-3, s. 776.55.3 | Partial Lean model. Aggregates deductions within special minimum-tax restriction rule. `minimumTaxSpecialDeductionAggregate`. | `20060301` / `20060301` | `217079` / `210788` | Actual source-specific caps. |
| I-3, s. 776.56 | Partial Lean model. Threshold for applying minimum-tax disposition computation changes. `minimumTaxDispositionAdjustmentThreshold`. | `20251212` / `20251212` | `217080` / `210789` | Subdivision adjustments, precise cutoff and other exceptions. |
| I-3, s. 776.56.1 | Partial Lean model. For qualifying dispositions replaces zero by 30% of gain under section 231.2. `minimumTaxQualifiedDispositionCapitalGainRatio`. | `20251212` / `20251212` | `273765` / `273778` | Statutory eligible disposition classes. |
| I-3, s. 776.57 | Partial Lean model. Threshold for limiting enumerated resource deductions against resource income. `minimumTaxResourceIncomeLimitationGate`. | `20151021` / `20151021` | `217081` / `210790` | Formula and detailed categories. |
| I-3, s. 776.57.1 | Partial Lean model. Borrowing deduction limited to positive resource income excess and ordinary deduction. `minTaxBorrowingResourceDeductionCap`. | `20060301` / `20060301` | `217082` / `210791` | Applicable property and category. |
| I-3, s. 776.58 | Partial Lean model. Section 497 read without second paragraph in minimum-tax calculation. `minimumTaxSection497Reading`. | `20060301` / `20060301` | `217083` / `210792` | Apply governing version. |
| I-3, s. 776.59 | Partial Lean model. Threshold for trust income deduction adjustments in minimum-tax calculation. `minTaxTrustDeductionScope`. | `20251212` / `20251212` | `217084` / `210793` | Exact sections, amount and limitations. |
| I-3, s. 776.60 | Partial Lean model. Threshold for minimum-tax adjustments to otherwise deductible amount. `minTaxTaxableIncomeDeductionAdjustmentGate`. | `20251212` / `20251212` | `217085` / `210794` | Which amount and explicit exceptions. |
| I-3, s. 776.60.1 | Partial Lean model. Substitutes whole amount for three-quarters in minimum tax calculation. `minTaxCapitalGainsLossUsesWholeAmount`. | `20060301` / `20060301` | `217086` / `210795` | Underlying calculation. |
| I-3, s. 776.61 | Partial Lean model. Limits deductions for minimum-tax taxable income to enumerated items. `minTaxRestrictedDeductionCategories`. | `20251212` / `20251212` | `217087` / `210796` | Applicable deduction list. |
| I-3, s. 776.61.0.1 | Partial Lean model. Half of ordinary deduction for enumerated sections. `minTaxSpecifiedDeductionHalf`. | `20251212` / `20251212` | `273766` / `273779` | Scope and rounding. |
| I-3, s. 776.61.0.2 | Partial Lean model. Half deduction for qualified property-income borrowing subject to overlap exclusions. `minTaxPropertyBorrowingDeductionHalf`. | `20251212` / `20251212` | `273767` / `273780` | Categorize interest and exclusions. |
| I-3, s. 776.61.1 | Partial Lean model. Lesser of ordinary section 336.6 deduction and amount recalculated using AMT rules. `minTaxUnusedInvestmentExpenseCap`. | `20251212` / `20251212` | `217088` / `210797` | Unused investment expense computations. |
| I-3, s. 776.62 | Repealed under S.Q. 2025, c. 35, s. 79. | `20251212` / `20251212` | `217089` / `210798` | Verify prior wording and applicable savings. |
| I-3, s. 776.63 | Repealed under S.Q. 1989, c. 5, s. 152. | `20060301` / `20060301` | `217090` / `210799` | Verify prior wording and applicable savings. |
| I-3, s. 776.64 | Partial Lean model. Partnership deduction adjustment threshold in minimum tax. `minTaxPartnershipDeductionAttributionGate`. | `20060301` / `20060301` | `217091` / `210800` | Person allocation and period conditions. |
| I-3, s. 776.64.1 | Partial Lean model. Purpose-based deeming of specified member for minimum tax. `minTaxSpecifiedMemberDeemingPurposeGate`. | `20060301` / `20060301` | `217092` / `210801` | Main reason and partnership facts. |
| I-3, s. 776.65 | Partial Lean model. Uses one-half of specified ordinary credits within aggregate deduction. `minTaxBasicDeductionHalfLimb`. | `20251212` / `20251212` | `217093` / `210802` | Full list, differing percentages and aggregation. |
| I-3, s. 776.66 | Repealed under S.Q. 1997, c. 85, s. 187. | `20060301` / `20060301` | `217094` / `210803` | Verify prior wording and applicable savings. |
| I-3, s. 776.67 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217095` / `210804` | Verify prior wording and applicable savings. |
| I-3, s. 776.68 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217096` / `210805` | Verify prior wording and applicable savings. |
| I-3, s. 776.68.1 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217097` / `210806` | Verify prior wording and applicable savings. |
| I-3, s. 776.69 | Repealed under S.Q. 2003, c. 9, s. 114. | `20060301` / `20060301` | `217098` / `210807` | Verify prior wording and applicable savings. |
| I-3, s. 776.70 | Repealed under S.Q. 2003, c. 9, s. 114. | `20060301` / `20060301` | `217099` / `210808` | Verify prior wording and applicable savings. |
| I-3, s. 776.71 | Repealed under S.Q. 2003, c. 9, s. 114. | `20060301` / `20060301` | `217100` / `210809` | Verify prior wording and applicable savings. |
| I-3, s. 776.72 | Repealed under S.Q. 2003, c. 9, s. 114. | `20060301` / `20060301` | `217101` / `210810` | Verify prior wording and applicable savings. |
| I-3, s. 776.73 | Repealed under S.Q. 2003, c. 9, s. 114. | `20060301` / `20060301` | `217102` / `210811` | Verify prior wording and applicable savings. |
| I-3, s. 776.74 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217103` / `210812` | Verify prior wording and applicable savings. |
| I-3, s. 776.75 | Repealed under S.Q. 1999, c. 83, s. 116. | `20060301` / `20060301` | `217104` / `210813` | Verify prior wording and applicable savings. |
| I-3, s. 776.76 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217105` / `210814` | Verify prior wording and applicable savings. |
| I-3, s. 776.77 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217106` / `210815` | Verify prior wording and applicable savings. |
| I-3, s. 776.77.1 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217107` / `210816` | Verify prior wording and applicable savings. |
| I-3, s. 776.77.1.1 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217108` / `210817` | Verify prior wording and applicable savings. |
| I-3, s. 776.77.2 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217109` / `210818` | Verify prior wording and applicable savings. |
| I-3, s. 776.78 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217110` / `210819` | Verify prior wording and applicable savings. |
| I-3, s. 776.78.1 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217111` / `210820` | Verify prior wording and applicable savings. |
| I-3, s. 776.79 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217112` / `210821` | Verify prior wording and applicable savings. |
| I-3, s. 776.80 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217113` / `210822` | Verify prior wording and applicable savings. |
| I-3, s. 776.81 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217114` / `210823` | Verify prior wording and applicable savings. |
| I-3, s. 776.82 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217115` / `210824` | Verify prior wording and applicable savings. |
| I-3, s. 776.83 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217116` / `210825` | Verify prior wording and applicable savings. |
| I-3, s. 776.84 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217117` / `210826` | Verify prior wording and applicable savings. |
| I-3, s. 776.85 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217118` / `210827` | Verify prior wording and applicable savings. |
| I-3, s. 776.86 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217119` / `210828` | Verify prior wording and applicable savings. |
| I-3, s. 776.87 | Repealed under S.Q. 1999, c. 83, s. 117. | `20060301` / `20060301` | `217120` / `210829` | Verify prior wording and applicable savings. |
| I-3, s. 776.88 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217121` / `210830` | Verify prior wording and applicable savings. |
| I-3, s. 776.89 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217122` / `210831` | Verify prior wording and applicable savings. |
| I-3, s. 776.90 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217123` / `210832` | Verify prior wording and applicable savings. |
| I-3, s. 776.91 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217124` / `210833` | Verify prior wording and applicable savings. |
| I-3, s. 776.92 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217125` / `210834` | Verify prior wording and applicable savings. |
| I-3, s. 776.93 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217126` / `210835` | Verify prior wording and applicable savings. |
| I-3, s. 776.94 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217127` / `210836` | Verify prior wording and applicable savings. |
| I-3, s. 776.95 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217128` / `210837` | Verify prior wording and applicable savings. |
| I-3, s. 776.96 | Repealed under S.Q. 2003, c. 9, s. 120. | `20060301` / `20060301` | `217129` / `210838` | Verify prior wording and applicable savings. |
| I-3, s. 776.97 | Repealed under S.Q. 2005, c. 1, s. 189. | `20060301` / `20060301` | `217130` / `210839` | Verify prior wording and applicable savings. |
| I-3, s. 777 | Repealed under S.Q. 1996, c. 39, s. 215. | `20060301` / `20060301` | `217131` / `210840` | Verify prior wording and applicable savings. |
| I-3, s. 778 | Partial Lean model. Trustee deemed agent and estate not a trust or succession. `trusteeAgencyAndEstateClassGate`. | `20060301` / `20060301` | `217132` / `210841` | Bankruptcy and governing part. |
| I-3, s. 779 | Partial Lean model. Special taxation year boundaries on bankruptcy. `bankruptcyTaxYearBoundaryThreshold`. | `20210602` / `20210602` | `217133` / `210842` | Important credit exceptions and dates. |
| I-3, s. 780 | Partial Lean model. Special treatment on absolute discharge despite specified return rules. `absoluteDischargeRuleThreshold`. | `20060301` / `20060301` | `217134` / `210843` | Tax year and estate circumstances. |
| I-3, s. 781 | Partial Lean model. Trustee and corporation solidarity limited by property held. `corporateBankruptcyTaxLiabilityGate`. | `20060301` / `20060301` | `217135` / `210844` | Compute actual statutory extent. |
| I-3, s. 781.1 | Partial Lean model. Corporation deemed not associated for covered tax year. `bankruptCorporationAssociationDisapplied`. | `20060301` / `20060301` | `217136` / `210845` | Statutory exception and timing. |
| I-3, s. 782 | Partial Lean model. Trustee must file within 90 days from relevant calendar year end. `trusteeReturnDeadlineDays`. | `20260101` / `20260101` | `217137` / `210846` | Bankruptcy periods and excluded income. |
| I-3, s. 782.1 | Partial Lean model. Special computation threshold for cumulative gains after bankruptcy. `bankruptcyCumulativeGainsScope`. | `20060301` / `20060301` | `217138` / `210847` | Underlying gains and losses. |
| I-3, s. 783 | Partial Lean model. Trustee pays exigible tax on bankruptcy income. `trusteeTaxPaymentDuty`. | `20060301` / `20060301` | `217139` / `210848` | Amount and characterization. |
| I-3, s. 784 | Partial Lean model. Individual separate return obligation for bankruptcy tax year. `bankruptIndividualSeparateReturnGate`. | `20060301` / `20060301` | `217140` / `210849` | Personal income and special adjustments. |
| I-3, s. 785 | Partial Lean model. Continued deemed bankruptcy treatment for estate actions after discharge. `postDischargeEstateContinuedTreatment`. | `20060301` / `20060301` | `217141` / `210850` | Covered acts and effect. |
| I-3, s. 785.0.1 | Partial Lean model. Excluded rights or interests from migration rules. `excludedEmigrationInterestThreshold`. | `20241205` / `20241205` | `217142` / `210851` | Complete arrangement list. |
| I-3, s. 785.1 | Partial Lean model. Immigration event triggers applicable year and property deeming rules. `arrivalResidencyEventGate`. | `20190619` / `20190619` | `217143` / `210852` | Corporate/trust conditions and affected property. |
| I-3, s. 785.1.1 | Partial Lean model. Disapplies paragraph 785.1(b) if trust is resident for computing its income that year. `immigrantTrustDispositionExceptionThreshold`. | `20151204` / `20151204` | `223325` / `223237` | Trust residence and applicable year. |
| I-3, s. 785.2 | Partial Lean model. Emigration triggers special tax year and property disposition rules. `departureResidencyEventGate`. | `20190619` / `20190619` | `217144` / `210853` | Property exclusions, value and elections. |
| I-3, s. 785.2.1 | Partial Lean model. Special nonresident departure rule for listed payment and instalment provisions. `departingTaxpayerInstalmentScope`. | `20151204` / `20151204` | `217145` / `210854` | Exact deemed amount and procedure. |
| I-3, s. 785.2.2 | Partial Lean model. Returning resident election threshold. `returningResidentPropertyElectionThreshold`. | `20090515` / `20090515` | `217146` / `210855` | Emigration timeframe, property and election amounts. |
| I-3, s. 785.2.2.1 | Partial Lean model. Deems continuous taxable Canadian property through return for qualifying pre-March 5 departures. `returningResidentHistoricalPropertyDeeming`. | `20110606` / `20110606` | `222103` / `222072` | Exact dates and statutory scope. |
| I-3, s. 785.2.3 | Partial Lean model. Threshold for special treatment of retained property on return. `returningResidentRetainedPropertyThreshold`. | `20090515` / `20090515` | `217147` / `210856` | Prior emigration basis and election. |
| I-3, s. 785.2.4 | Partial Lean model. Coordination threshold after specified immigration/emigration deemed disposition. `emigrationDeemedDispositionCoordination`. | `20090515` / `20090515` | `217148` / `210857` | Exception for section 785.2(c) and computation. |
| I-3, s. 785.2.5 | Partial Lean model. Departure property reporting threshold for FMV above $25,000. `departingPropertyReportingThreshold`. | `20060301` / `20060301` | `217149` / `210858` | Filing due date and reportable property. |
| I-3, s. 785.2.6 | Partial Lean model. Prior prescribed notice required for proposed sale of qualifying specified immovable. `immigratedTrustProposedSaleNoticeGate`. | `20130605` / `20130605` | `222488` / `222358` | Form and delivery. |
| I-3, s. 785.2.7 | Partial Lean model. Minister’s certificate requirement after notice and verification. `trustNoticeMinisterCertificateGate`. | `20130605` / `20130605` | `222489` / `222359` | Payment or security and certificate timing. |
| I-3, s. 785.2.8 | Partial Lean model. Purchaser threshold for notice-based liability rules. `specifiedImmovablePurchaserThreshold`. | `20151021` / `20151021` | `222490` / `222360` | Certificate, withholding and exceptions. |
| I-3, s. 785.3 | Partial Lean model. Historical continuity on qualifying corporate reorganization. `corporateReorganizationContinuityThreshold`. | `20060301` / `20060301` | `217150` / `210859` | Corporation location and statutory deeming. |
| I-3, s. 785.3.1 | Partial Lean model. Deems no disposition and replacement share same security for enumerated purposes. `qualifyingReplacementSecurityContinuity`. | `20151026` / `20151026` | `217151` / `210860` | Cross-reference scope and valid transaction facts. |
| I-3, s. 785.4 | Partial Lean model. First post-exchange taxation year definition. `firstPostExchangeFundYearGate`. | `20200924` / `20200924` | `217152` / `210861` | Other fund exchange definitions and eligibility. |

[French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/I-3) · [English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/I-3)
