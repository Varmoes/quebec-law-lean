namespace QuebecLaw.SupplementalPensions.Provisions576To687

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 288.3.2. Routes that valuation to 2018 versions of §§118, 121, 124 and 146.12. -/
def valuationUses2018Provisions (c : Context)
    (valuationAt2017YearEnd : Prop)
    : Prop :=
  c.sectionApplies "288.3.2" ∧
    (valuationAt2017YearEnd)

/-- Section 288.4. Captures the historical amendment exemption. -/
def removalExemptFromSection20 (c : Context)
    (madeBefore2017 removes60_1OrReplacementBenefit : Prop)
    : Prop :=
  c.sectionApplies "288.4" ∧
    (madeBefore2017 ∧ removes60_1OrReplacementBenefit)

/-- Section 289. Routes contributions with accrued interest to §44 from January 1, 1990. -/
def legacyContributionInterestRule (c : Context)
    (paidBefore1990 memberOrVoluntaryContribution section45_1Allows : Prop)
    : Prop :=
  c.sectionApplies "289" ∧
    (paidBefore1990 ∧ memberOrVoluntaryContribution ∧ section45_1Allows)

/-- Section 289.0.1. Captures statutory net plan investment return from January 1, 2001. -/
def uninsuredContributionNetReturnRule (c : Context)
    (uninsuredNonDefinedContribution priorPlanUsedFiveYearDepositRate relatesToUninsuredBenefitOrRefund : Prop)
    : Prop :=
  c.sectionApplies "289.0.1" ∧
    (uninsuredNonDefinedContribution ∧ priorPlanUsedFiveYearDepositRate ∧ relatesToUninsuredBenefitOrRefund)

/-- Section 289.1. Routes qualifying pension to pre-June 5, 1997 §59. -/
def olderSection59Applies (c : Context)
    (memberOrSpouseEntitledOnJune5_1997 adjustedForOasQppOrSimilarPlan : Prop)
    : Prop :=
  c.sectionApplies "289.1" ∧
    (memberOrSpouseEntitledOnJune5_1997 ∧ adjustedForOasQppOrSimilarPlan)

/-- Section 289.2. Captures exception for a pension already in payment. -/
def section59Paragraph4Excluded (c : Context)
    (memberPensionInPaymentBefore2001 : Prop)
    : Prop :=
  c.sectionApplies "289.2" ∧
    (memberPensionInPaymentBefore2001)

/-- Section 290. Captures default exclusion for pre-1990 employment service. -/
def section60ExcludedForOlderService (c : Context)
    (creditedForEmploymentBefore1990 contraryStipulation : Prop)
    : Prop :=
  c.sectionApplies "290" ∧
    (creditedForEmploymentBefore1990 ∧ ¬ contraryStipulation)

/-- Section 291. Captures minimum value in common monetary units. -/
def legacyBenefitValueFloorMet (c : Context)
    (entitledForPre1990Service section60Excluded : Prop)
    (benefitValue contributionsWithAccruedInterest : Nat)
    : Prop :=
  c.sectionApplies "291" ∧
    (entitledForPre1990Service ∧ section60Excluded ∧ contributionsWithAccruedInterest ≤ benefitValue)

/-- Section 291.1. Captures historical valuation version selection. -/
def pre2001Section61Applies (c : Context)
    (memberOrBeneficiaryValuationBasedOnDateBefore2001 : Prop)
    : Prop :=
  c.sectionApplies "291.1" ∧
    (memberOrBeneficiaryValuationBasedOnDateBefore2001)

/-- Section 292. Routes to Civil Code arts. -/
def civilCodeRevocationRulesApply (c : Context)
    (memberDesignationExistingAtDecember31_1989 : Prop)
    : Prop :=
  c.sectionApplies "292" ∧
    (memberDesignationExistingAtDecember31_1989)

/-- Section 292.1. Captures explicit council resolution for subdivision 0.1 in a municipal plan. -/
def municipalPhasedProvisionApplies (c : Context)
    (municipalityParty memberEmployedByMunicipality councilExplicitResolution : Prop)
    : Prop :=
  c.sectionApplies "292.1" ∧
    (municipalityParty ∧ memberEmployedByMunicipality ∧ councilExplicitResolution)

/-- Section 298. Captures priority of surviving-spouse rights over inconsistent terms. -/
def survivingSpouseRulePrevails (c : Context)
    (deathAfter1989 conflictingPlanProvision : Prop)
    : Prop :=
  c.sectionApplies "298" ∧
    (deathAfter1989 ∧ conflictingPlanProvision)

/-- Section 299. Captures exception to exclusion for older service. -/
def olderServiceIncreaseCountsUnder86 (c : Context)
    (pre1990CreditedService postJanuary1_1990AmendmentIncreasesBenefits amountAttributableToIncrease : Prop)
    : Prop :=
  c.sectionApplies "299" ∧
    (pre1990CreditedService ∧ postJanuary1_1990AmendmentIncreasesBenefits ∧ amountAttributableToIncrease)

/-- Section 299.1. Captures accrual from January 1, 2001 until payment at the benefit-calculation rate. -/
def section86LumpSumInterestRequired (c : Context)
    (lumpSumPayableUnder86 deathBefore2001 : Prop)
    : Prop :=
  c.sectionApplies "299.1" ∧
    (lumpSumPayableUnder86 ∧ deathBefore2001)

/-- Section 300. Captures historical spouse exclusion. -/
def section87SpouseException (c : Context)
    (memberPensionStartedBefore1990 qualifyingAdjustmentOrPension : Prop)
    : Prop :=
  c.sectionApplies "300" ∧
    (memberPensionStartedBefore1990 ∧ qualifyingAdjustmentOrPension)

/-- Section 300.1. Captures exclusion of §299 paragraph 2 as standalone rule and substitution into §88 valuation. -/
def postponedPensionDeathRule (c : Context)
    (diesWhileAllOrPartPensionPostponed : Prop)
    : Prop :=
  c.sectionApplies "300.1" ∧
    (diesWhileAllOrPartPensionPostponed)

/-- Section 300.2. Captures older §89 for the specified event window. -/
def pre2001Section89Applies (c : Context)
    (effectiveJudgmentOrEndOfRelationshipAfterAugust1990Before2001 : Prop)
    : Prop :=
  c.sectionApplies "300.2" ∧
    (effectiveJudgmentOrEndOfRelationshipAfterAugust1990Before2001)

/-- Section 300.3. Captures §85 last-paragraph transition regardless of separation judgment date. -/
def section85SeparationRuleApplies (c : Context)
    (separatedFromBedAndBoard deathOrPaymentStartAfter2000 : Prop)
    : Prop :=
  c.sectionApplies "300.3" ∧
    (separatedFromBedAndBoard ∧ deathOrPaymentStartAfter2000)

/-- Section 300.4. Captures older-event application-date exception. -/
def olderEventPensionRedeterminationUsesApplicationDate (c : Context)
    (listedEarlierEvent qualifyingApplicationUnder89_1 : Prop)
    : Prop :=
  c.sectionApplies "300.4" ∧
    (listedEarlierEvent ∧ qualifyingApplicationUnder89_1)

/-- Section 301. Captures per-year-of-service 1/35 cap in common monetary units. -/
def oldAgeSecurityReductionWithinCap (c : Context)
    (pre1990Service reductionAuthorizedUnderPre1990Plan : Prop)
    (annualReduction oldAgeSecurityAmount : Nat)
    : Prop :=
  c.sectionApplies "301" ∧
    (pre1990Service ∧ reductionAuthorizedUnderPre1990Plan ∧ 35 * annualReduction ≤ oldAgeSecurityAmount)

/-- Section 302. Captures January 1, 1990 determination date. -/
def section95ValuationUses1990Start (c : Context)
    (entitledBefore1990 amountUndeterminedBefore1990 : Prop)
    : Prop :=
  c.sectionApplies "302" ∧
    (entitledBefore1990 ∧ amountUndeterminedBefore1990)

/-- Section 303. Captures plan authorization requirement. -/
def olderEntitlementTransferPermitted (c : Context)
    (entitledBefore1990 planProvidesTransfer : Prop)
    : Prop :=
  c.sectionApplies "303" ∧
    (entitledBefore1990 ∧ planProvidesTransfer)

/-- Section 305. Captures subrogation route. -/
def legacyInsurerSubrogationAvailable (c : Context)
    (guaranteedBeforeJune2_1989 serviceCreditedBeforeThatDate activeOnThatDate section98Transfer : Prop)
    : Prop :=
  c.sectionApplies "305" ∧
    (guaranteedBeforeJune2_1989 ∧ serviceCreditedBeforeThatDate ∧ activeOnThatDate ∧ section98Transfer)

/-- Section 305.1. Captures removal of §146.3.1 paragraph 2 reference before 2010. -/
def section113_1ModifiedBefore2010 (c : Context)
    (section113_1AppliedBefore2010 : Prop)
    : Prop :=
  c.sectionApplies "305.1" ∧
    (section113_1AppliedBefore2010)

/-- Section 305.2. Captures valuation date after December 14, 2009. -/
def section121ValuationDatePermitted (c : Context)
    (dateYYYYMMDD : Nat)
    : Prop :=
  c.sectionApplies "305.2" ∧
    (20091214 < dateYYYYMMDD)

/-- Section 306.7. Routes to pre-2001 §§119, 130, 133, 134, 138. -/
def legacyValuationSectionsApply (c : Context)
    (valuationBeforeDecember15_2000 : Prop)
    : Prop :=
  c.sectionApplies "306.7" ∧
    (valuationBeforeDecember15_2000)

/-- Section 306.7.1. Captures solvency-based special payment trigger. -/
def specialAmortizationPaymentRequired (c : Context)
    (requiredConsentGiven section8AmountsRemain amendmentConcernsAffectedBenefits : Prop)
    : Prop :=
  c.sectionApplies "306.7.1" ∧
    (requiredConsentGiven ∧ section8AmountsRemain ∧ amendmentConcernsAffectedBenefits)

/-- Section 306.8. Captures unanimous early application gate. -/
def earlyChapterX_1ApplicationPermitted (c : Context)
    (coveredMunicipalAwardOrAgreementAllocatesSurplus notExpired municipalBodyAgrees allCertifiedAssociationsAgree : Prop)
    : Prop :=
  c.sectionApplies "306.8" ∧
    (coveredMunicipalAwardOrAgreementAllocatesSurplus ∧ notExpired ∧ municipalBodyAgrees ∧ allCertifiedAssociationsAgree)

/-- Section 306.9. Captures date-dependent priority. -/
def laterPlanSurplusTermPrevails (c : Context)
    (excludedDivisionPlan planAfter2009 amendmentCostAllocation planAfter2000 employerContributionAllocation : Prop)
    : Prop :=
  c.sectionApplies "306.9" ∧
    (¬ excludedDivisionPlan ∧ ((planAfter2009 ∧ amendmentCostAllocation) ∨ (planAfter2000 ∧ employerContributionAllocation)))

/-- Section 306.10. Captures §163.1 timing limitation. -/
def offsetTimingConditionMet (c : Context)
    (refundOrBenefitPayableAfter2000 : Prop)
    : Prop :=
  c.sectionApplies "306.10" ∧
    (refundOrBenefitPayableAfter2000)

/-- Section 306.11. Captures mandatory member cutoff. -/
def pre2001PartialTerminationMemberGate (c : Context)
    (partialTermination activeMembershipEndedBefore2001 : Prop)
    : Prop :=
  c.sectionApplies "306.11" ∧
    (partialTermination ∧ activeMembershipEndedBefore2001)

/-- Section 306.12. Captures transition for unfinished liquidation. -/
def section230_1_1AppliesToOlderLiquidation (c : Context)
    (notEntirelyLiquidatedAtJanuary1_2001 pre2001DraftSentUnderOld230_2 : Prop)
    : Prop :=
  c.sectionApplies "306.12" ∧
    (notEntirelyLiquidatedAtJanuary1_2001 ∧ ¬ pre2001DraftSentUnderOld230_2)

/-- Section 306.13. Captures active-membership cutoff. -/
def section240_2MembershipTimingMet (c : Context)
    (membershipEndedAfter2000 : Prop)
    : Prop :=
  c.sectionApplies "306.13" ∧
    (membershipEndedAfter2000)

/-- Section 306.14. Captures extension and exception. -/
def section240_3AppliesToPriorTermination (c : Context)
    (terminationBefore2001OrPendingAtEntry section306_11PartialTermination : Prop)
    : Prop :=
  c.sectionApplies "306.14" ∧
    (terminationBefore2001OrPendingAtEntry ∧ ¬ section306_11PartialTermination)

/-- Section 307. Captures regularization deadline. -/
def olderInvestmentRegularizationTimely (c : Context)
    (investmentMadeBeforePlanSubject nonconforming : Prop)
    (withinFiveYearsOrGrantedExtension : Prop)
    : Prop :=
  c.sectionApplies "307" ∧
    (investmentMadeBeforePlanSubject ∧ nonconforming ∧ withinFiveYearsOrGrantedExtension)

/-- Section 307.1. Captures transition for previously compliant investments. -/
def legacyInvestmentRegularizationTimely (c : Context)
    (pre2001Investment compliedBefore2001 nonconformingFrom2001 withinFiveYearsOrGrantedExtension : Prop)
    : Prop :=
  c.sectionApplies "307.1" ∧
    (pre2001Investment ∧ compliedBefore2001 ∧ nonconformingFrom2001 ∧ withinFiveYearsOrGrantedExtension)

/-- Section 308. Captures curator continuity and deemed appointment. -/
def curatorContinuesAsProvisionalAdministrator (c : Context)
    (underTrusteeshipJanuary1_1990 curatorAppointedUnderR17Section56 : Prop)
    : Prop :=
  c.sectionApplies "308" ∧
    (underTrusteeshipJanuary1_1990 ∧ curatorAppointedUnderR17Section56)

/-- Section 311.1. Routes surplus apportionment to Chapter XIII subdivision 4.1. -/
def legacySurplusApportionmentSubdivisionApplies (c : Context)
    (planInForceJanuary1_1993 enumeratedException : Prop)
    : Prop :=
  c.sectionApplies "311.1" ∧
    (planInForceJanuary1_1993 ∧ ¬ enumeratedException)

/-- Section 311.5. Captures continuity of pre-2001 §§243.3, 243.6 and 243.7. -/
def olderAdministratorControlsApply (c : Context)
    (section266Applies administratorQualifiesUnder147 : Prop)
    : Prop :=
  c.sectionApplies "311.5" ∧
    (¬ section266Applies ∧ ¬ administratorQualifiesUnder147)

/-- Section 311.6. Captures applicability of enumerated former provisions alongside later §66. -/
def legacyMemberRightsRouting (c : Context)
    (activeMembershipEndedBefore2001 : Prop)
    : Prop :=
  c.sectionApplies "311.6" ∧
    (activeMembershipEndedBefore2001)

/-- Section 311.7. Captures ministerial list deeming under post-2000 law. -/
def arbitratorListDeemedUnderUpdatedLaw (c : Context)
    (listPreparedUnderPre2001Section243_17 : Prop)
    : Prop :=
  c.sectionApplies "311.7" ∧
    (listPreparedUnderPre2001Section243_17)

/-- Section 312. Captures general retroactivity floor. -/
def generalRetroactiveRegulationDateAllowed (c : Context)
    (transitionalForAdministration submittedForGovernmentApproval : Prop)
    (effectiveDate : Nat)
    : Prop :=
  c.sectionApplies "312" ∧
    (transitionalForAdministration ∧ submittedForGovernmentApproval ∧ 19881115 ≤ effectiveDate)

/-- Section 313. Captures general filing transition subject to §314. -/
def conformityAmendmentFilingTimely1990 (c : Context)
    (planEffectiveJanuary1_1990 requiredConformityChange within12MonthsOrExtension : Prop)
    : Prop :=
  c.sectionApplies "313" ∧
    (planEffectiveJanuary1_1990 ∧ requiredConformityChange ∧ within12MonthsOrExtension)

/-- Section 314. Captures filing deadline for qualifying changes. -/
def collectivelyGovernedConformityFilingTimely (c : Context)
    (coveredInstrumentInForceJanuary1_1990 requiredConformityChange withinThreeMonthsOfQualifyingEventOrExtension : Prop)
    : Prop :=
  c.sectionApplies "314" ∧
    (coveredInstrumentInForceJanuary1_1990 ∧ requiredConformityChange ∧ withinThreeMonthsOfQualifyingEventOrExtension)

/-- Section 315. Captures effective date for §313 and specified §314 employees. -/
def registeredAmendmentEffectiveFrom1990 (c : Context)
    (registered requiredUnder313 requiredUnder314 employeeNotUnderListedInstrument : Prop)
    : Prop :=
  c.sectionApplies "315" ∧
    (registered ∧ (requiredUnder313 ∨ (requiredUnder314 ∧ employeeNotUnderListedInstrument)))

/-- Section 316. Captures temporary priority and predecessor R-17 applicability for protected employees. -/
def legacyCollectiveTermsPrevail (c : Context)
    (coveredTermsInForceJanuary1_1990 incompatible stillWithinProtectedInstrumentPeriod : Prop)
    : Prop :=
  c.sectionApplies "316" ∧
    (coveredTermsInForceJanuary1_1990 ∧ incompatible ∧ stillWithinProtectedInstrumentPeriod)

/-- Section 317. Captures improvement liability optional initial classification. -/
def transitionLiabilityMayBeClassedInitial (c : Context)
    (unfundedLiabilityFromQualifyingConformityOrPre1990BenefitsAmendment : Prop)
    : Prop :=
  c.sectionApplies "317" ∧
    (unfundedLiabilityFromQualifyingConformityOrPre1990BenefitsAmendment)

/-- Section 317.1. Captures optional classification. -/
def conformityLiabilityMayBeClassedInitial2001 (c : Context)
    (unfundedLiabilityFrom2001ConformityAmendment : Prop)
    : Prop :=
  c.sectionApplies "317.1" ∧
    (unfundedLiabilityFrom2001ConformityAmendment)

/-- Section 318. Captures continuation and term. -/
def legacyAdministratorMayContinue (c : Context)
    (administeredOnDecember31_1989 stillWithinFilingPeriodOrExtension terminatedUnamendableStillInForce : Prop)
    : Prop :=
  c.sectionApplies "318" ∧
    (administeredOnDecember31_1989 ∧ (stillWithinFilingPeriodOrExtension ∨ terminatedUnamendableStillInForce))

/-- Section 318.1. Captures filing deadline. -/
def conformityAmendmentFilingTimely2001 (c : Context)
    (planInForceDecember31_2000 requiredAmendment within12MonthsOrGrantedExtension : Prop)
    : Prop :=
  c.sectionApplies "318.1" ∧
    (planInForceDecember31_2000 ∧ requiredAmendment ∧ within12MonthsOrGrantedExtension)

/-- Section 318.2. Captures December 31, 2015 full valuation under January 1, 2016 law. -/
def chapterXTransitionValuationRequired (c : Context)
    (chapterXApplies : Prop)
    : Prop :=
  c.sectionApplies "318.2" ∧
    (chapterXApplies)

/-- Section 318.3. Captures initial 15-year bound. -/
def olderDeficiencyAmortizationPeriodComplies (c : Context)
    (technicalOrStabilization preDecember31_2016BeginsAtValuation endsAtFiscalYearEndWithin15Years : Prop)
    : Prop :=
  c.sectionApplies "318.3" ∧
    (technicalOrStabilization ∧ preDecember31_2016BeginsAtValuation ∧ endsAtFiscalYearEndWithin15Years)

/-- Section 318.4. Captures exact one-third step in common monetary units. -/
def historicalDifferenceInstallment (c : Context)
    (qualifyingValuationAfterExclusions : Prop)
    (applicableDateYYYYMMDD previousRuleContributions adjustedContributions oneThirdDifference : Nat)
    : Prop :=
  c.sectionApplies "318.4" ∧
    (20170101 ≤ applicableDateYYYYMMDD ∧ applicableDateYYYYMMDD < 20181231 ∧ qualifyingValuationAfterExclusions ∧ previousRuleContributions < adjustedContributions ∧ 3 * oneThirdDifference = adjustedContributions - previousRuleContributions)

/-- Section 318.5. Captures general regulation-limited rule. -/
def exemptPlan2016VersionApplies (c : Context)
    (section2Exemption applicableRegulationPrescribesApplication : Prop)
    : Prop :=
  c.sectionApplies "318.5" ∧
    (section2Exemption ∧ applicableRegulationPrescribesApplication)

/-- Section 318.6. Captures Division IV continuation despite early regulation cessation. -/
def abitibiBowaterDivisionIVPreserved (c : Context)
    (regulationCeasedBeforeDecember31_2020 : Prop)
    : Prop :=
  c.sectionApplies "318.6" ∧
    (regulationCeasedBeforeDecember31_2020)

/-- Section 318.7. Captures continued 2015 rules for pensions in payment. -/
def olderRqPensionRulesContinue (c : Context)
    (rqPayingPensionOn2015YearEndUnderSubdivision4_0_1 : Prop)
    : Prop :=
  c.sectionApplies "318.7" ∧
    (rqPayingPensionOn2015YearEndUnderSubdivision4_0_1)

/-- Section 318.8. Captures report-based member and beneficiary rights. -/
def olderTerminationReportDeterminesRights (c : Context)
    (coveredPlan reportSentBefore2016 : Prop)
    : Prop :=
  c.sectionApplies "318.8" ∧
    (coveredPlan ∧ reportSentBefore2016)

/-- Section 318.9. Captures earliest establishment date, subject to all plan-specific conditions. -/
def targetBenefitEstablishmentDateAllowed (c : Context)
    (dateYYYYMMDD : Nat)
    : Prop :=
  c.sectionApplies "318.9" ∧
    (20201211 ≤ dateYYYYMMDD)

/-- Section 318.10. Captures conformity deadline. -/
def pulpPaperConformityDeadlineMet (c : Context)
    (coveredByRegulation6_1_01 : Prop)
    (conformityDate : Nat)
    : Prop :=
  c.sectionApplies "318.10" ∧
    (coveredByRegulation6_1_01 ∧ conformityDate ≤ 20231231)

/-- Section 318.11. Captures actuarial valuation date and Chapter X.3 requirement. -/
def pulpPaperConformityValuationComplies (c : Context)
    (coveredBy318_10 fiscalYearEndOfConformity chapterX_3Compliant : Prop)
    (valuationDate : Nat)
    : Prop :=
  c.sectionApplies "318.11" ∧
    (coveredBy318_10 ∧ fiscalYearEndOfConformity ∧ chapterX_3Compliant ∧ valuationDate ≤ 20231231)

/-- Section 318.12. Captures valuation trigger. -/
def nonconformingPlanValuationRequired (c : Context)
    (coveredPlan notConformingAt2023YearEnd : Prop)
    : Prop :=
  c.sectionApplies "318.12" ∧
    (coveredPlan ∧ notConformingAt2023YearEnd)

/-- Section 318.13. Captures simultaneous valuation trigger. -/
def whiteBirchComponentsValuedTogether (c : Context)
    (coveredPlanWithQualifyingComponents valuationRequiredForOne : Prop)
    : Prop :=
  c.sectionApplies "318.13" ∧
    (coveredPlanWithQualifyingComponents ∧ valuationRequiredForOne)

/-- Section 318.14. Captures non-exclusion from §§318.10–318.12. -/
def section146_46PlansWithinTransition (c : Context)
    (planUnderSecondParagraph146_46 : Prop)
    : Prop :=
  c.sectionApplies "318.14" ∧
    (planUnderSecondParagraph146_46)

/-- Section 318.15. Captures restructuring and municipal contribution gate. -/
def restructuredSectorPlanCanEstablishTargetBenefit (c : Context)
    (coveredEmployer restructuredUnderSectorAct municipalPlan residualMemberContribution : Prop)
    : Prop :=
  c.sectionApplies "318.15" ∧
    (coveredEmployer ∧ restructuredUnderSectorAct ∧ (municipalPlan → ¬ residualMemberContribution))

/-- Section 318.16. Captures relevant sector-specific statutory exclusion. -/
def restructuringSectionsExcluded (c : Context)
    (targetBenefitPlanEstablishedUnder318_15 : Prop)
    : Prop :=
  c.sectionApplies "318.16" ∧
    (targetBenefitPlanEstablishedUnder318_15)

/-- Section 318.17. Captures R-15.1 r. -/
def sectorFundingRegulationExcluded (c : Context)
    (planUnder318_15 : Prop)
    : Prop :=
  c.sectionApplies "318.17" ∧
    (planUnder318_15)

/-- Section 318.18. Captures §146.101 exception for a qualifying member class. -/
def grandfatheredEmployerShareExemption (c : Context)
    (coveredPlanInForceOctober7_2020 planUnder318_19 : Prop)
    (employerShare totalContributions : Nat)
    : Prop :=
  c.sectionApplies "318.18" ∧
    (coveredPlanInForceOctober7_2020 ∧ ¬ planUnder318_19 ∧ 55 * totalContributions < 100 * employerShare)

/-- Section 318.19. Captures effective date window. -/
def newPlanEarlierEffectiveDatePermitted (c : Context)
    (covered318_18Plan agreedBeforeOctober7_2020 coveredMemberClass : Prop)
    (effectiveDate : Nat)
    : Prop :=
  c.sectionApplies "318.19" ∧
    (covered318_18Plan ∧ agreedBeforeOctober7_2020 ∧ coveredMemberClass ∧ 20160101 ≤ effectiveDate ∧ effectiveDate < 20201211)

/-- Section 318.20. Captures authority to align effective dates despite §§20–21. -/
def formerPlanAmendmentEffectiveWithNewPlan (c : Context)
    (requiredForNewPlanForCoveredClasses : Prop)
    : Prop :=
  c.sectionApplies "318.20" ∧
    (requiredForNewPlanForCoveredClasses)

/-- Section 318.21. Captures deeming rule. -/
def contributionsDeemedPaidToNewPlan (c : Context)
    (paidIntoFormerPlan serviceSinceNewPlanEffective memberInCoveredClass : Prop)
    : Prop :=
  c.sectionApplies "318.21" ∧
    (paidIntoFormerPlan ∧ serviceSinceNewPlanEffective ∧ memberInCoveredClass)

/-- Section 318.22. Routes adapted §§318.16–318.17. -/
def section318_18PlansReceiveAdaptedRules (c : Context)
    (planUnder318_18 : Prop)
    : Prop :=
  c.sectionApplies "318.22" ∧
    (planUnder318_18)

/-- Section 319. Captures reference construction; verify corresponding provision and adaptations. -/
def priorActReferenceRoutesToCorrespondingProvision (c : Context)
    (referenceToR17 contraryContext : Prop)
    : Prop :=
  c.sectionApplies "319" ∧
    (referenceToR17 ∧ ¬ contraryContext)

/-- Section 319.1. Captures designation as declaratory. -/
def sectionsDeclaratory (c : Context)
    (is14_1or228_1 : Prop)
    : Prop :=
  c.sectionApplies "319.1" ∧
    (is14_1or228_1)

/-- Section 319.2. Captures shifted start from April 30, 2015 for specified deadlines. -/
def chapterX_2DeadlineRunsFromApril30 (c : Context)
    (chapterX_2Plan valuationAt2014YearEnd specifiedReportRecoveryPlanOrAmendment : Prop)
    : Prop :=
  c.sectionApplies "319.2" ∧
    (chapterX_2Plan ∧ valuationAt2014YearEnd ∧ specifiedReportRecoveryPlanOrAmendment)

/-- Section 319.3. Captures finality. -/
def earlierPaymentIsFinal (c : Context)
    (chapterX_2Plan paidBeforeDecember31_2014 compliesWith143And145_1IfApplicable : Prop)
    : Prop :=
  c.sectionApplies "319.3" ∧
    (chapterX_2Plan ∧ paidBeforeDecember31_2014 ∧ compliesWith143And145_1IfApplicable)

/-- Section 319.4. Captures elimination of qualifying excess. -/
def excessUnpaidContributionReceivableEliminated (c : Context)
    (employerUnderChapterX_2 dueAt2014YearEndUnderPriorLaw unpaidAtYearEnd exceedsPlanContributions : Prop)
    : Prop :=
  c.sectionApplies "319.4" ∧
    (employerUnderChapterX_2 ∧ dueAt2014YearEndUnderPriorLaw ∧ unpaidAtYearEnd ∧ exceedsPlanContributions)

/-- Section 319.5. Captures recovery bar for administrator and participating employer. -/
def recoveryBarApplies (c : Context)
    (employerUnderChapterX_2 amountRequired finalJudgmentBeforeFebruary18_2015 proceedingPendingOnThatDate : Prop)
    : Prop :=
  c.sectionApplies "319.5" ∧
    (employerUnderChapterX_2 ∧ amountRequired ∧ (finalJudgmentBeforeFebruary18_2015 ∨ proceedingPendingOnThatDate))

/-- Section 319.6. Captures mandatory withdrawal trigger and special employment condition. -/
def employerWithdrawalAmendmentRequired (c : Context)
    (chapterX_2Plan noActiveMembersAt2014YearEnd allCoveredWorkersAdHocFixedTerm twelveMonthsSinceActiveMembers : Prop)
    : Prop :=
  c.sectionApplies "319.6" ∧
    (chapterX_2Plan ∧ noActiveMembersAt2014YearEnd ∧ (allCoveredWorkersAdHocFixedTerm → twelveMonthsSinceActiveMembers))

/-- Section 319.7. Captures April 2, 2016 deadline trigger. -/
def disconnectedMemberPaymentDeadlineApplies (c : Context)
    (memberOrBeneficiary employedByNoParticipatingEmployerAt2014YearEnd : Prop)
    : Prop :=
  c.sectionApplies "319.7" ∧
    (memberOrBeneficiary ∧ employedByNoParticipatingEmployerAt2014YearEnd)

/-- Section 319.8. Captures authority for plan cap despite §§20–21. -/
def solvencyCapPermitted (c : Context)
    (paymentUnder319_6or7 adapted146_20Circumstances : Prop)
    : Prop :=
  c.sectionApplies "319.8" ∧
    (paymentUnder319_6or7 ∧ adapted146_20Circumstances)

/-- Section 319.9. Captures triggering conditions for benefit and debt restoration. -/
def earlierWithdrawalOrTerminationReversalRulesApply (c : Context)
    (chapterX_2 withdrawalOrTerminationBeforeApril2_2020 statutoryException : Prop)
    : Prop :=
  c.sectionApplies "319.9" ∧
    (chapterX_2 ∧ withdrawalOrTerminationBeforeApril2_2020 ∧ ¬ statutoryException)

/-- Section 319.10. Captures next-day application on consecutive calendar-day scale. -/
def chapterX_2AppliesAfterExemption (c : Context)
    (negotiatedContributionPlan exclusionRegulationCeased : Prop)
    (cessationDay firstApplicationDay : Nat)
    : Prop :=
  c.sectionApplies "319.10" ∧
    (negotiatedContributionPlan ∧ exclusionRegulationCeased ∧ firstApplicationDay = cessationDay + 1)

/-- Section 319.11. Captures solvency treatment limited to covered asset allocation. -/
def olderBenefitsCountForAssetAllocation (c : Context)
    (allocationUnder2011MultiJurisdictionAgreement benefitAccruedBefore2016 : Prop)
    : Prop :=
  c.sectionApplies "319.11" ∧
    (allocationUnder2011MultiJurisdictionAgreement ∧ benefitAccruedBefore2016)

/-- Section 320. Captures transfer to administer new Act. -/
def predecessorAppropriationTransferRequired (c : Context)
    (appropriationForAdministeringR17 : Prop)
    : Prop :=
  c.sectionApplies "320" ∧
    (appropriationForAdministeringR17)

/-- Section 321. Captures editorial notice for O.C. -/
def financeMinisterExercisesAssignedFunctions (c : Context)
    (functionUnderActAssignedToEmploymentAndSocialSolidarity currentOrder1160_2025Applies : Prop)
    : Prop :=
  c.sectionApplies "321" ∧
    (functionUnderActAssignedToEmploymentAndSocialSolidarity ∧ currentOrder1160_2025Applies)

end QuebecLaw.SupplementalPensions.Provisions576To687
