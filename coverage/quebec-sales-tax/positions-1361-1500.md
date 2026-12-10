# Québec sales tax net tax, elections and adjustments

[Chapter coverage](README.md) · [Lean models](../../QuebecLaw/QuebecSalesTax/Provisions1361To1500.lean) · [Checked examples](../../QuebecLaw/QuebecSalesTax/Provisions1361To1500Examples.lean)

Positions 1361–1500 cover sections 430.3–457.1. The paired January 1, 2026 archives agree on ordering and whole-section dispositions. Section 433.9 has different publisher dates and its French edition cites an additional amendment. This batch has 132 partial models and eight repeals. Every model requires verified applicability of the underlying legal edition and section. Tax amounts and rates use compatible units. Independent legal review remains open.

| Provision | Status | Modeled scope, disposition and remaining work | Publisher date FR / EN | XML identifiers FR / EN |
|---|---|---|---|---|
| T-0.1, s. 430.3 | Partial | `generalNetTaxDuplicateRecoveryExcluded`. Captures exclusion from component B of §428. | `20151204` / `20151204` | `175181` / `173232` |
| T-0.1, s. 431 | Partial | `inputTaxRefundClaimReturnTimely`. Captures filing gate. Determine deadline by specified-person, late-charged tax and other branches. | `20151021` / `20151021` | `175182` / `173233` |
| T-0.1, s. 431.1 | Partial | `specifiedPersonRevenueThresholdMet`. Captures both fiscal-year thresholds in dollars and financial-institution route. Verify §462 and supply mix. | `20151204` / `20151204` | `175183` / `173234` |
| T-0.1, s. 432 | Partial | `exemptComplexRefundClaimBlocked`. Captures transfer-date filing bar. | `19990401` / `19990401` | `175184` / `173235` |
| T-0.1, s. 433 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `19990401` / `19990401` | `175185` / `173236` |
| T-0.1, s. 433.1 | Partial | `specifiedCharitySupplyDefined`. Captures statutory exclusions. Validate each deemed-supply route. | `20011220` / `20011220` | `175186` / `173237` |
| T-0.1, s. 433.2 | Partial | `charityNetTaxFromComponents`. Captures signed net-tax formula. Statutory components and reporting rules remain inputs. Component B item b.1 is repealed. | `20200924` / `20200924` | `175187` / `173238` |
| T-0.1, s. 433.3 | Partial | `charityComponentADuplicateExcluded`. Captures duplicate addition bar. | `19990401` / `19990401` | `175188` / `173239` |
| T-0.1, s. 433.4 | Partial | `charityComponentBDuplicateExcluded`. Captures exclusion and documentation exception. | `19990401` / `19990401` | `175189` / `173240` |
| T-0.1, s. 433.5 | Partial | `charityPriorClaimErrorNoticeTimely`. Captures primary notice rule. Separate late-assessment effects remain open. | `20110401` / `20110401` | `175190` / `173241` |
| T-0.1, s. 433.6 | Partial | `charityComponentBRecoveryExcluded`. Captures duplicate recovery exclusion for charities. | `20151204` / `20151204` | `175191` / `173242` |
| T-0.1, s. 433.7 | Partial | `ordinaryAdjustmentsExcludedForCharityMethod`. Captures general exclusion of §§444–457.1. | `20011220` / `20011220` | `175192` / `173243` |
| T-0.1, s. 433.8 | Partial | `charityEligibleToOptOut`. Captures both eligibility alternatives. Verify valid election for effect. | `20151021` / `20151021` | `175193` / `173244` |
| T-0.1, s. 433.9 | Partial | `charityOptOutElectionFilingComplies`. Captures filing and effective-date gate. Verify annual vs other deadline and any Minister-approved date. The French edition also cites 2004, c. 8, s. 215. | `20040607` / `19990401` | `175194` / `173245` |
| T-0.1, s. 433.10 | Partial | `charityOptOutRevocationComplies`. Captures revocation timing and instrument. | `19990401` / `19990401` | `175195` / `173246` |
| T-0.1, s. 433.11 | Partial | `charityPreElectionAmountClaimLimited`. Captures carry-over limit. | `19990401` / `19990401` | `175196` / `173247` |
| T-0.1, s. 433.12 | Partial | `prescribedCharityMethodPermitted`. Captures prescribed method with hypothetical §434 election. | `19990401` / `19990401` | `175197` / `173248` |
| T-0.1, s. 433.13 | Partial | `federalCharityElectionDeemedQuebecElection`. Captures automatic provincial election. Verify effective and revoked dates. | `19990401` / `19990401` | `175198` / `173249` |
| T-0.1, s. 433.14 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20151021` / `20151021` | `175199` / `173250` |
| T-0.1, s. 433.15 | Partial | `designatedCharityExcluded`. Captures exclusion of §§433.1–433.13. | `20151021` / `20151021` | `175695` / `173746` |
| T-0.1, s. 433.15.1 | Partial | `exchangeTradedFundDefined`. Captures exchange-traded fund definition. Other definitions remain open, including the remaining permanent-establishment clauses. Item 4 of that definition is repealed. | `20220608` / `20220608` | `176151` / `174202` |
| T-0.1, s. 433.15.2 | Partial | `continuingSmallInvestmentPlanNotSelectedListed`. Captures one small-plan route. Verify other exclusions and period conditions. | `20151021` / `20151021` | `176152` / `174203` |
| T-0.1, s. 433.15.3 | Partial | `bankDepositDeemsProvincialEstablishment`. Captures deposit route. Verify taxation year, outstanding loans and other institution classes. | `20220608` / `20220608` | `176153` / `174204` |
| T-0.1, s. 433.15.4 | Partial | `qualifyingPartnershipMultiProvinceGate`. Captures establishment gate. Verify member taxation years and paragraph 2 details. | `20220608` / `20220608` | `176154` / `174205` |
| T-0.1, s. 433.15.5 | Partial | `smallPlanSelectedListingElectionPermitted`. Captures eligibility. Filing conditions separately apply. | `20151021` / `20151021` | `176155` / `174206` |
| T-0.1, s. 433.15.6 | Partial | `smallPlanElectionBeginsAtYearStart`. Captures commencement. Earliest terminating triggers remain open. | `20151021` / `20151021` | `176156` / `174207` |
| T-0.1, s. 433.15.7 | Partial | `smallPlanElectionRevocationEffectiveDatePermitted`. Captures revocation date options. Verify prescribed notice, deadline and consequences. | `20151021` / `20151021` | `176157` / `174208` |
| T-0.1, s. 433.15.8 | Partial | `smallPlanOptOutApplicationTimely`. Captures application gateway. Eligibility review and years of exclusion remain open. | `20151021` / `20151021` | `176158` / `174209` |
| T-0.1, s. 433.15.9 | Partial | `federalFormulaReferenceAccountsForFederalAuthorizations`. Captures incorporation of applicable federal elections and authorizations. Verify full determination. | `20151021` / `20151021` | `176159` / `174210` |
| T-0.1, s. 433.15.10 | Partial | `planQuebecAttributionReferenceApplies`. Captures gate for statutory federal attribution calculation, with federal listing status affecting route. | `20151021` / `20151021` | `176160` / `174211` |
| T-0.1, s. 433.15.11 | Partial | `agreedAttributionPercentageAvailable`. Captures agreed determination. Verify operation types and computation. | `20151021` / `20151021` | `176161` / `174212` |
| T-0.1, s. 433.15.12 | Partial | `firstPlanFiscalYearHasDeemedPriorYears`. Captures preceding fiscal and taxation years as deemed by statute. | `20151021` / `20151021` | `176162` / `174213` |
| T-0.1, s. 433.15.13 | Partial | `mergedPlanFiscalYearsEndInDifferentTaxYears`. Captures separation and order of merger-year and prior-year taxation years. | `20151021` / `20151021` | `176163` / `174214` |
| T-0.1, s. 433.16 | Partial | `selectedListedNetTaxAdjustment`. Captures signed adjustment formula before rounding. Supply statutory C as a rational fraction, such as 1/2 for 50%, in compatible units. | `20200924` / `20200924` | `176097` / `174148` |
| T-0.1, s. 433.16.1 | Partial | `nonstratifiedNewUnitAttributionElectionGate`. Captures election to apply federal-formula C method. Verify new-unit and competing election conditions. | `20151021` / `20151021` | `176164` / `174215` |
| T-0.1, s. 433.16.2 | Partial | `stratifiedNetTaxAdjustment`. Captures signed net-tax adjustment before rounding; verify formula elements and plan type. | `20220608` / `20220608` | `176165` / `174216` |
| T-0.1, s. 433.16.3 | Partial | `stratifiedNewSeriesAttributionElectionGate`. Captures series-specific election gateway. Verify issuance, form and conflicting elections. | `20151021` / `20151021` | `176166` / `174217` |
| T-0.1, s. 433.17 | Partial | `adjustmentBaseInterEntityElectionGate`. Captures election gateway approximating federal §225.2(4). Verify prescribed form and valuation. | `20220608` / `20220608` | `176098` / `174149` |
| T-0.1, s. 433.18 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20200924` / `20200924` | `176099` / `174150` |
| T-0.1, s. 433.19 | Partial | `adjustmentBaseElectionStartsOnSpecifiedDay`. Captures commencement. Verify earliest cessation. | `20200924` / `20200924` | `176100` / `174151` |
| T-0.1, s. 433.19.0.1 | Partial | `adjustmentBaseElectionRevocationComplies`. Captures notice and minimum duration on serial days. | `20220608` / `20220608` | `244363` / `244382` |
| T-0.1, s. 433.19.0.2 | Partial | `otherFinancialInstitutionElectionNoticeTimely`. Captures notification of commencement and cessation. Verify manner and authorized extension. | `20200924` / `20200924` | `244364` / `244383` |
| T-0.1, s. 433.19.1 | Partial | `seriesAttributionElectionGate`. Captures stratified route; non-stratified route and full qualifications remain open. | `20151021` / `20151021` | `176167` / `174218` |
| T-0.1, s. 433.19.2 | Partial | `seriesPercentageElectionFormComplies`. Captures form, period and allowed basis. Verify later election waiting period. | `20151021` / `20151021` | `176168` / `174219` |
| T-0.1, s. 433.19.3 | Partial | `electionHighOutsideInvestorShareTrigger`. Captures strict 10% trigger. Verify cessation day and other causes. | `20151021` / `20151021` | `176169` / `174220` |
| T-0.1, s. 433.19.4 | Partial | `stratifiedFederalSection50MethodElectionGate`. Captures stratified route for A. Non-stratified formula application remains open. | `20151021` / `20151021` | `176170` / `174221` |
| T-0.1, s. 433.19.5 | Partial | `section433_19_4ElectionFormComplies`. Captures form and three-year subsequent election gate. | `20151021` / `20151021` | `176171` / `174222` |
| T-0.1, s. 433.19.6 | Partial | `section433_19_4ElectionStartsAtYearBeginning`. Captures commencement. Verify earliest cessation and revocation conditions. | `20151021` / `20151021` | `176172` / `174223` |
| T-0.1, s. 433.19.7 | Partial | `stratifiedAttributionPointElectionGate`. Captures stratified route for federal §18 method. Non-stratified route remains open. | `20151021` / `20151021` | `176173` / `174224` |
| T-0.1, s. 433.19.8 | Partial | `attributionPointElectionFormComplies`. Captures form and cadence. Verify subsequent elections. | `20151021` / `20151021` | `176174` / `174225` |
| T-0.1, s. 433.19.9 | Partial | `section433_19_7ElectionStartsAtYearBeginning`. Captures commencement. Verify earliest cessation and revocation. | `20151021` / `20151021` | `176175` / `174226` |
| T-0.1, s. 433.19.10 | Partial | `nonstratifiedYearSpecificAttributionElectionGate`. Captures fiscal-year election for §433.16.2 A. Verify complete statutory conditions. | `20151021` / `20151021` | `176176` / `174227` |
| T-0.1, s. 433.19.11 | Partial | `stratifiedYearSpecificAttributionElectionGate`. Captures series/fiscal-year election for A. Verify remaining conditions. | `20151021` / `20151021` | `176177` / `174228` |
| T-0.1, s. 433.19.12 | Partial | `exchangeTradedFundMethodsApplicationPermitted`. Captures application gateway. Verify prescribed methods and series classification. | `20151021` / `20151021` | `176178` / `174229` |
| T-0.1, s. 433.19.13 | Partial | `exchangeTradedFundMethodsApplicationComplies`. Captures filing deadline and contents. Ministerial approval separately applies. | `20151021` / `20151021` | `176179` / `174230` |
| T-0.1, s. 433.19.14 | Partial | `authorizedSeriesMethodUsedForA`. Captures use of authorized percentage method for A. Verify corresponding taxation year and non-stratified route. | `20151021` / `20151021` | `176180` / `174231` |
| T-0.1, s. 433.19.15 | Partial | `stratifiedSeriesFederalParagraphDisapplicationElectionGate`. Captures first-paragraph election to disregard federal §225.4(3)(a). Other routes remain external. | `20151021` / `20151021` | `176181` / `174232` |
| T-0.1, s. 433.19.16 | Partial | `seriesDisapplicationElectionFiledCompliantly`. Captures filing and prescribed year. Verify later elections after revocation. | `20151021` / `20151021` | `176182` / `174233` |
| T-0.1, s. 433.19.17 | Partial | `section433_19_15ElectionStartsAtYearBeginning`. Captures commencement; verify terminating facts and revocation. | `20151021` / `20151021` | `176183` / `174234` |
| T-0.1, s. 433.19.18 | Partial | `historicalAttributionPointIn2012`. Captures 2012 attribution date. Verify fiscal year, excluded elections and plan status. | `20151021` / `20151021` | `176184` / `174235` |
| T-0.1, s. 433.19.19 | Partial | `historical2013SeriesElectionGate`. Captures historical election gateway. Verify precise return period and methods. | `20151021` / `20151021` | `176185` / `174236` |
| T-0.1, s. 433.19.20 | Partial | `nonListedLimitedPartnershipDeemedDistributedPlan`. Captures limited-purpose investment plan status. Verify purpose. | `20220608` / `20220608` | `258768` / `258773` |
| T-0.1, s. 433.19.21 | Partial | `limitedPartnershipDeemedListedFor2018Percentage`. Captures paragraph 1. Other 2018 deeming rules remain open. | `20220608` / `20220608` | `258769` / `258774` |
| T-0.1, s. 433.20 | Partial | `deemedTaxExcludedFromAdjustmentDeduction`. Captures first exclusion. Verify ordinary acquisition and other restrictions. | `20151021` / `20151021` | `176101` / `174152` |
| T-0.1, s. 433.21 | Partial | `adjustmentDeductionTreatedAsInputTaxRefund`. Captures application of §§201, 202 and 426 as though an input tax refund. | `20151021` / `20151021` | `176102` / `174153` |
| T-0.1, s. 433.22 | Partial | `managerPlanElectionPermitted`. Captures first-paragraph joint election gateway. Federal election recognition and operative effects remain open. | `20170208` / `20170208` | `176186` / `174237` |
| T-0.1, s. 433.23 | Partial | `managerPlanElectionEndsAtEarliest`. Captures earliest-of rule if all event times supplied. Verify revocation and absent events. | `20151021` / `20151021` | `176187` / `174238` |
| T-0.1, s. 433.24 | Partial | `managerAndPlanSolidaryLiability`. Captures solidary liability scope. | `20151021` / `20151021` | `176188` / `174239` |
| T-0.1, s. 433.25 | Partial | `affiliatedInvestmentPlanGroup`. Captures named definition; investor classifications remain open. | `20220608` / `20220608` | `176189` / `174240` |
| T-0.1, s. 433.26 | Partial | `nonSpecifiedInvestorResponseTimely`. Captures later deadline and Sept 30 data. Verify stratification and excluded series. | `20151021` / `20151021` | `176190` / `174241` |
| T-0.1, s. 433.27 | Partial | `selectedInvestorResponseTimely`. Captures selected investor deadline. Verify recipient and series. | `20151021` / `20151021` | `176191` / `174242` |
| T-0.1, s. 433.28 | Partial | `unitDistributorMustAnswerRequest`. Captures distributor duty to report required units. Verify residence categories, deadlines and scope. | `20151021` / `20151021` | `176192` / `174243` |
| T-0.1, s. 433.29 | Partial | `qualifyingInvestorDisclosureTimely`. Captures November 15 deadline and contents. | `20151021` / `20151021` | `176193` / `174244` |
| T-0.1, s. 433.30 | Partial | `historicalAttributionDataResponseTimely`. Captures historical reporting deadline. Verify eligible plan, actual request and attribution point. | `20151021` / `20151021` | `176194` / `174245` |
| T-0.1, s. 433.31 | Partial | `requestedInvestorDataPenaltyAmount`. Captures lesser of $10,000 and 0.01% of unit value before rounding in dollars. Verify Sept 30 valuation and §433.29 route. | `20151021` / `20151021` | `176195` / `174246` |
| T-0.1, s. 433.32 | Partial | `investorInformationUnauthorizedUseBarred`. Captures confidentiality scope and written consent exception. | `20151021` / `20151021` | `176196` / `174247` |
| T-0.1, s. 434 | Partial | `prescribedNetTaxElectionGate`. Captures election eligibility. Verify method, timing and form. | `20151021` / `20151021` | `175200` / `173251` |
| T-0.1, s. 435 | Partial | `prescribedNetTaxElectionEarliestEnd`. Captures earliest-of rule when both dates exist. | `19990401` / `19990401` | `175201` / `173252` |
| T-0.1, s. 435.1 | Partial | `prescribedNetTaxElectionRevocable`. Captures authorization to revoke subject to §435.2. | `19990401` / `19990401` | `175202` / `173253` |
| T-0.1, s. 435.2 | Partial | `ordinaryPrescribedNetTaxRevocationComplies`. Captures ordinary route. Special prescribed-registrant cases and §435.3 remain open. | `20011220` / `20011220` | `175203` / `173254` |
| T-0.1, s. 435.3 | Partial | `regulatedMethodElectionMadeBeforeReturn`. Captures timing exception. Other form and revocation exceptions remain open. | `20100301` / `20100301` | `175204` / `173255` |
| T-0.1, s. 436 | Partial | `olderInputRefundExcludedAfterNetTaxElection`. Captures post-election carry-over bar. | `19990401` / `19990401` | `175205` / `173256` |
| T-0.1, s. 436.1 | Partial | `ordinaryAdjustmentsExcludedDuringPrescribedNetTaxElection`. Captures §§444–457.1 exclusion. | `19990401` / `19990401` | `175206` / `173257` |
| T-0.1, s. 437 | Partial | `ordinaryPositiveNetTaxDue`. Captures positive remittance gate. Verify ordinary deadlines and refund routes. | `20130101` / `20130101` | `175207` / `173258` |
| T-0.1, s. 437.1 | Partial | `interimPercentageIsLesser`. Captures lesser-of input. Verify federal values and specialized exceptions. | `20151021` / `20151021` | `176053` / `174104` |
| T-0.1, s. 437.1.1 | Partial | `firstNewUnitInterimCalculationGate`. Captures initial units gateway. Formula adaptations remain external. | `20151021` / `20151021` | `176197` / `174248` |
| T-0.1, s. 437.2 | Partial | `positiveInterimNetTaxDueTimely`. Captures positive interim remittance against final tax. | `20151021` / `20151021` | `176054` / `174105` |
| T-0.1, s. 437.3 | Partial | `finalReturnNetTaxCalculationRequired`. Captures final-return duty. Verify payment and reconciliation with interim amounts. | `20130605` / `20130605` | `176055` / `174106` |
| T-0.1, s. 437.4 | Partial | `interimRefundClaimPermitted`. Captures strict final-return-day cutoff. | `20151021` / `20151021` | `176056` / `174107` |
| T-0.1, s. 438 | Partial | `recipientDirectPaymentGate`. Captures self-remittance gate. Verify return due date or following-month route. | `20210602` / `20210602` | `175208` / `173259` |
| T-0.1, s. 438.1 | Partial | `section287_1TaxReturnAndPaymentTimely`. Captures return/payment deadline. | `20011220` / `20011220` | `175696` / `173747` |
| T-0.1, s. 439 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `19990401` / `19990401` | `175209` / `173260` |
| T-0.1, s. 440 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `19990401` / `19990401` | `175210` / `173261` |
| T-0.1, s. 441 | Partial | `contemporaneousRebateOffset`. Captures simultaneous deemed offset and payment. | `20220608` / `20220608` | `175211` / `173262` |
| T-0.1, s. 442 | Partial | `otherPersonRebateOffsetPermitted`. Captures prescribed third-party offset gate. | `20210604` / `20210604` | `175212` / `173263` |
| T-0.1, s. 443 | Partial | `claimedRefundPaymentRequired`. Captures prompt refund and registrant information condition. | `20151021` / `20151021` | `175213` / `173264` |
| T-0.1, s. 443.1 | Partial | `electedReportingEntityDefined`. Captures alternative reporting entity. | `20090515` / `20090515` | `175831` / `173882` |
| T-0.1, s. 444 | Partial | `badDebtDeductionFromProportion`. Captures credit formula before rounding. Verify amounts, eligibility and §§444.1, 446.1. | `20090515` / `20090515` | `175214` / `173265` |
| T-0.1, s. 444.1 | Partial | `badDebtDeductionAccountingGate`. Captures prior reporting and remittance. | `20090515` / `20090515` | `175832` / `173883` |
| T-0.1, s. 445 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20011220` / `20011220` | `175215` / `173266` |
| T-0.1, s. 446 | Partial | `badDebtRecoveryAddition`. Captures proportional addition in recovery period before rounding. | `20090515` / `20090515` | `175216` / `173267` |
| T-0.1, s. 446.1 | Partial | `badDebtDeductionFiledTimely`. Captures statutory filing window. | `20090515` / `20090515` | `175217` / `173268` |
| T-0.1, s. 447 | Partial | `ordinaryOverchargedTaxCorrectable`. Captures timing and exclusion. Adjust uncollected or refund/credit collected excess. | `20041103` / `20041103` | `175218` / `173269` |
| T-0.1, s. 447.1 | Partial | `registrantMotorVehicleExcessTaxCorrectable`. Captures purpose and tax treatment. Verify statutory period, actual remedy and offset. | `20011220` / `20011220` | `175697` / `173748` |
| T-0.1, s. 448 | Partial | `reducedConsiderationTaxCorrectable`. Captures consideration-based adjustment window and gate. | `19990401` / `19990401` | `175219` / `173270` |
| T-0.1, s. 449 | Partial | `taxAdjustmentNoteDuty`. Captures credit-note duty within reasonable time. Net tax adjustments remain open. | `20151204` / `20151204` | `175220` / `173271` |
| T-0.1, s. 450 | Partial | `standardAdjustmentSectionsExcluded`. Captures displacement of §§447–449. | `20170208` / `20170208` | `175221` / `173272` |
| T-0.1, s. 450.0.1 | Partial | `pensionResourceDefinitionsApply`. Captures incorporation of §402.13 and §289.2 definitions. Verify each corresponding term. | `20200924` / `20200924` | `175996` / `174047` |
| T-0.1, s. 450.0.2 | Partial | `specifiedResourcePensionNotePermitted`. Captures note issuance gate. Verify taxable supplies and remaining statutory conditions. | `20241205` / `20241205` | `175997` / `174048` |
| T-0.1, s. 450.0.3 | Partial | `specifiedResourcePensionNoteWithinCap`. Captures A minus B maximum. Verify elements and aggregation. | `20200924` / `20200924` | `175998` / `174049` |
| T-0.1, s. 450.0.4 | Partial | `specifiedResourceDeemedSuppliedToPensionEntity`. Captures deemed receipt of covered resource or part. Tax and adjustments depend on status and dates. | `20241205` / `20241205` | `175999` / `174050` |
| T-0.1, s. 450.0.5 | Partial | `employerResourcePensionNotePermitted`. Captures note gateway for covered actual supply. Verify master pension entity and base tax facts. | `20241205` / `20241205` | `176000` / `174051` |
| T-0.1, s. 450.0.6 | Partial | `employerResourcePensionNoteWithinCap`. Captures upper bound; verify all statutory elements. | `20200924` / `20200924` | `176001` / `174052` |
| T-0.1, s. 450.0.7 | Partial | `employerResourcesDeemedSuppliedToPensionEntity`. Captures deemed receipt of each resource supply. Verify deemed tax and employer addition rules. | `20241205` / `20241205` | `176002` / `174053` |
| T-0.1, s. 450.0.8 | Partial | `pensionAdjustmentNoteFormComplies`. Captures prescribed presentation rules. | `20130605` / `20130605` | `176003` / `174054` |
| T-0.1, s. 450.0.9 | Partial | `pensionEntityEmployerNoticeRequired`. Captures prompt employer notification gate. Verify prescribed form, contents and manner. | `20130605` / `20130605` | `176004` / `174055` |
| T-0.1, s. 450.0.10 | Partial | `pensionEntityEmployerSolidaryLiability`. Captures joint liability to pay the Minister. | `20111209` / `20111209` | `176005` / `174056` |
| T-0.1, s. 450.0.11 | Partial | `pensionEntityPaysForCeasedEmployer`. Captures entity payment deadline. Use the claim period immediately following the one that includes notice issuance. | `20111209` / `20111209` | `176006` / `174057` |
| T-0.1, s. 450.0.12 | Partial | `pensionNoteEvidenceRetentionComplies`. Captures retention period and evidence. | `20111209` / `20111209` | `176007` / `174058` |
| T-0.1, s. 450.1 | Partial | `resaleAllowanceAdjustmentGateway`. Captures commercial resale and seller discount scope. Verify relation to pricing and prescribed treatment. | `20011220` / `20011220` | `175698` / `173749` |
| T-0.1, s. 451 | Partial | `patronageSpecifiedAmountFormula`. Captures exact formula before rounding. Verify prior-year consideration and inventory-related inputs. | `19990401` / `19990401` | `175222` / `173273` |
| T-0.1, s. 452 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20151021` / `20151021` | `175223` / `173274` |
| T-0.1, s. 453 | Partial | `patronageReductionFromStatutoryBase`. Captures exact fraction before rounding. Base depends on election and taxable supplies. | `20130101` / `20130101` | `175224` / `173275` |
| T-0.1, s. 453.1 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `19990401` / `19990401` | `175225` / `173276` |
| T-0.1, s. 454 | Partial | `patronageDividendNotReductionUnderElection`. Captures exclusion from §453 and deeming. | `19990401` / `19990401` | `175226` / `173277` |
| T-0.1, s. 454.1 | Partial | `patronageElectionTimely`. Captures election timing, with deemed declaration date under §454.3. | `19990401` / `19990401` | `175227` / `173278` |
| T-0.1, s. 454.2 | Partial | `patronageRevocationTimely`. Captures revocation limit and declaration-day deeming. | `19990401` / `19990401` | `175228` / `173279` |
| T-0.1, s. 454.3 | Partial | `patronageDividendDeemedPaidDay`. Captures deeming for subdivision. | `19990401` / `19990401` | `175229` / `173280` |
| T-0.1, s. 455 | Partial | `rebatePaidOrCreditedDeductible`. Captures deduction for relevant reporting period. Verify time and application rules. | `20011220` / `20011220` | `175230` / `173281` |
| T-0.1, s. 455.0.1 | Partial | `insurerSegregatedFundRebateDeductible`. Captures deduction in period of payment or credit. | `20121207` / `20121207` | `176057` / `174108` |
| T-0.1, s. 455.1 | Partial | `rebateDeductionInitialPeriodUsesLaterDate`. Captures initial reporting-period anchor. Verify later available periods and §455.2. | `20090515` / `20090515` | `175231` / `173282` |
| T-0.1, s. 455.2 | Partial | `rebateReportingLateFilingBranch`. Captures late-filing branch. Reversal, reassessment and other time conditions remain open. | `20110401` / `20110401` | `175833` / `173884` |
| T-0.1, s. 456 | Partial | `leasedVehicleNetTaxAdditionGate`. Captures recapture trigger. Verify adjustment base and appropriate period under §457. | `20210604` / `20210604` | `175232` / `173283` |
| T-0.1, s. 457 | Partial | `ceasedRegistrantsVehiclePeriodUsesLast`. Captures one of three reporting-period routes. | `19990401` / `19990401` | `175233` / `173284` |
| T-0.1, s. 457.0.1 | Partial | `firstNetworkSellerVariantYear`. Captures first variant classification. Verify full preceding approval-year history and second variant. | `20110606` / `20110606` | `175977` / `174028` |
| T-0.1, s. 457.0.2 | Partial | `networkSellerAdditionRequired`. Captures recapture trigger and exceptions. Verify applicable commission, actor and net addition. | `20110606` / `20110606` | `175978` / `174029` |
| T-0.1, s. 457.0.3 | Partial | `firstVariantRecaptureException`. Captures exception gateway. Apply prescribed counterfactual and percentages. | `20110606` / `20110606` | `175979` / `174030` |
| T-0.1, s. 457.0.4 | Partial | `secondVariantRecaptureException`. Captures exception gateway. Verify prescribed counterfactual, later years and earlier elections. | `20110606` / `20110606` | `175980` / `174031` |
| T-0.1, s. 457.0.5 | Partial | `postRevocationCommissionRecaptureGate`. Captures post-revocation tax trigger. Verify collection and amount. | `20110606` / `20110606` | `175981` / `174032` |
| T-0.1, s. 457.1 | Partial | `compositeAmountAdjustmentGate`. Captures adjustment gateway. Verify exclusions, formula and appropriate period. | `20151021` / `20151021` | `175234` / `173285` |

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/T-0.1) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/T-0.1)
