import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions1091To1230

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 209.1. Captures contribution and beneficiary scope. -/
def employeeBenefitContributionDeductionGate (c : Context) (contributedToEmployeeBenefitPlan forEmployeesOrFormerEmployees : Prop) : Prop :=
  c.sectionApplies "209.1" ∧
    (contributedToEmployeeBenefitPlan ∧ forEmployeesOrFormerEmployees)

/-- Section 209.2. Captures completed-obligation trigger for additional deduction. -/
def completedPlanObligationsGate (c : Context) (taxpayerWithin2091 allRelevantPlanObligationsSatisfiedAtYearEnd : Prop) : Prop :=
  c.sectionApplies "209.2" ∧
    (taxpayerWithin2091 ∧ allRelevantPlanObligationsSatisfiedAtYearEnd)

/-- Section 209.3. Captures annual allocation to relevant contributors. -/
def planCustodianAnnualAllocation (c : Context) (employeeBenefitPlanCustodian annualAllocationToEmployerContributors : Prop) : Prop :=
  c.sectionApplies "209.3" ∧
    (employeeBenefitPlanCustodian ∧ annualAllocationToEmployerContributors)

/-- Section 209.4. Captures one positive non-trust payment component used in income calculation. -/
def nonTrustPlanIncomePaymentExcess (c : Context) (planIsTrust : Prop) (payment capitalPart excess : Rat) : Prop :=
  c.sectionApplies "209.4" ∧
    (¬ planIsTrust ∧ capitalPart < payment ∧ excess = payment - capitalPart)

/-- Section 217.2. Captures individual business scope and graduated-estate exclusion. -/
def businessFiscalPeriodInclusionGate (c : Context) (individualCarriesOnBusiness successionGraduatedRateEstate verifiedEligibleFiscalPeriod : Prop) : Prop :=
  c.sectionApplies "217.2" ∧
    (individualCarriesOnBusiness ∧ ¬ successionGraduatedRateEstate ∧ verifiedEligibleFiscalPeriod)

/-- Section 217.3. Captures start-year subject and exception. -/
def newBusinessInclusionGate (c : Context) (individualBeginsBusiness qualifyingStartTime successionGraduatedRateEstate : Prop) : Prop :=
  c.sectionApplies "217.3" ∧
    (individualBeginsBusiness ∧ qualifyingStartTime ∧ ¬ successionGraduatedRateEstate)

/-- Section 217.4. Captures deduction reversing a preceding business income inclusion. -/
def previousInclusionDeduction (c : Context) (previousYearSection2172Or2173Amount currentDeduction : Rat) : Prop :=
  c.sectionApplies "217.4" ∧
    (currentDeduction = previousYearSection2172Or2173Amount)

/-- Section 217.9. Captures both exclusions from sections 217.2 and 217.3. -/
def individualCessationOrBankruptcyException (c : Context) (diedOrCeasedBusinessInTaxationYear bankruptInCalendarYearOfTaxYearEnd : Prop) : Prop :=
  c.sectionApplies "217.9" ∧
    (diedOrCeasedBusinessInTaxationYear ∨ bankruptInCalendarYearOfTaxYearEnd)

/-- Section 217.9.1. Captures death after fiscal period end in covered year. -/
def deathAfterBusinessFiscalPeriodGate (c : Context) (individualCarriedOnBusiness diedInYear deathAfterQualifyingFiscalPeriodEnd : Prop) : Prop :=
  c.sectionApplies "217.9.1" ∧
    (individualCarriedOnBusiness ∧ diedInYear ∧ deathAfterQualifyingFiscalPeriodEnd)

/-- Section 217.18. Captures significant interest prerequisite for adjusted stub accrual. -/
def adjustedStubPeriodSignificantInterestGate (c : Context) (corporationSignificantPartnershipInterestAtYearEnd : Prop) : Prop :=
  c.sectionApplies "217.18" ∧
    (corporationSignificantPartnershipInterestAtYearEnd)

/-- Section 217.19. Captures inclusion of verified accrual for nonprofessional corporation. -/
def partnershipStubPeriodInclusion (c : Context) (corporation professionalCorporation exceptionsUnder21722Or21725 significantInterestAtLastFiscalPeriodEnd stubFiscalPeriodStraddlesYearEnd entitledToPartnerShareAtYearEnd : Prop) (verifiedAccrual includedAmount : Rat) : Prop :=
  c.sectionApplies "217.19" ∧
    (corporation ∧ ¬ professionalCorporation ∧ ¬ exceptionsUnder21722Or21725 ∧ significantInterestAtLastFiscalPeriodEnd ∧ stubFiscalPeriodStraddlesYearEnd ∧ entitledToPartnerShareAtYearEnd ∧ includedAmount = verifiedAccrual)

/-- Section 217.20. Captures new corporate member and exception gate. -/
def newPartnershipMemberStubGate (c : Context) (corporationBecomesMemberDuringPartnershipFiscalPeriod professionalCorporation section21722Override : Prop) : Prop :=
  c.sectionApplies "217.20" ∧
    (corporationBecomesMemberDuringPartnershipFiscalPeriod ∧ ¬ professionalCorporation ∧ ¬ section21722Override)

/-- Section 217.21. Captures prior partnership inclusion trigger. -/
def earlierPartnershipIncludedAmountGate (c : Context) (earlierInclusionInCorporateIncomeInRespectOfPartnership : Prop) : Prop :=
  c.sectionApplies "217.21" ∧
    (earlierInclusionInCorporateIncomeInRespectOfPartnership)

/-- Section 217.22. Captures corporate income scope for characterization. -/
def adjustedAccrualCharacterizationGate (c : Context) (adjustedStubPeriodAccrual corporateIncomeComputation : Prop) : Prop :=
  c.sectionApplies "217.22" ∧
    (adjustedStubPeriodAccrual ∧ corporateIncomeComputation)

/-- Section 217.23. Captures timing and written partnership expense evidence for designation. -/
def writtenResourceExpenseRequirement (c : Context) (corporationReceivedQualifyingWrittenPartnershipInformation : Prop) (receiptDay filingDueDay : Nat) : Prop :=
  c.sectionApplies "217.23" ∧
    (corporationReceivedQualifyingWrittenPartnershipInformation ∧ receiptDay < filingDueDay)

/-- Section 217.24. Captures nonapplication of sections 217.19 and 217.20 for bankruptcy year. -/
def bankruptCorporationStubAccrualExclusion (c : Context) (corporationBecameBankruptInYear : Prop) : Prop :=
  c.sectionApplies "217.24" ∧
    (corporationBecameBankruptInYear)

/-- Section 217.25. Captures section 217.19 exclusion before first aligned fiscal period end year. -/
def multiTierAlignmentExclusion (c : Context) (corporateMember partnershipSubjectToMultiTierAlignment yearBeforeFirstAlignedPeriodEndYear : Prop) : Prop :=
  c.sectionApplies "217.25" ∧
    (corporateMember ∧ partnershipSubjectToMultiTierAlignment ∧ yearBeforeFirstAlignedPeriodEndYear)

/-- Section 217.26. Captures bar on amending or revoking designated amounts. -/
def irrevocableStubAccrualDesignation (c : Context) (designationUnder21718SecondParagraphEOrF amendmentOrRevocation : Prop) : Prop :=
  c.sectionApplies "217.26" ∧
    (designationUnder21718SecondParagraphEOrF ∧ ¬ amendmentOrRevocation)

/-- Section 217.27. Captures basic transitional income prerequisite. -/
def qualifyingTransitionalIncomeGate (c : Context) (corporationHasQualifyingTransitionalIncomeInPartnership : Prop) : Prop :=
  c.sectionApplies "217.27" ∧
    (corporationHasQualifyingTransitionalIncomeInPartnership)

/-- Section 217.28. Captures prior reserve and priority rule. -/
def priorReserveSpecialTreatmentGate (c : Context) (priorReserveClaimUnder21727 section21722Override : Prop) : Prop :=
  c.sectionApplies "217.28" ∧
    (priorReserveClaimUnder21727 ∧ ¬ section21722Override)

/-- Section 217.29. Captures one aligned-partnership prerequisite for reserve claim. -/
def alignedContinuousMembershipGate (c : Context) (multiTierAlignment continuouslyMemberSinceBefore20110322ToYearEnd : Prop) : Prop :=
  c.sectionApplies "217.29" ∧
    (multiTierAlignment ∧ continuouslyMemberSinceBefore20110322ToYearEnd)

/-- Section 217.30. Captures sole disqualification cause for special reserve treatment. -/
def disposedInterestSuccessorReserveGate (c : Context) (cannotClaimSolelyBecauseDisposedPartnershipInterest : Prop) : Prop :=
  c.sectionApplies "217.30" ∧
    (cannotClaimSolelyBecauseDisposedPartnershipInterest)

/-- Section 217.31. Captures dependency on special partnership income computation. -/
def qualifyingTransitionalIncomeComputationGate (c : Context) (computingQualifyingTransitionalIncome computesPartnershipFiscalIncomeUnderStatutoryHypothesis : Prop) : Prop :=
  c.sectionApplies "217.31" ∧
    (computingQualifyingTransitionalIncome ∧ computesPartnershipFiscalIncomeUnderStatutoryHypothesis)

/-- Section 217.32. Captures scope of section 217.33 application. -/
def transitionalAccrualRuleYearGate (c : Context) (corporationEligibleForReserveInRelevantYear verified21732Test : Prop) : Prop :=
  c.sectionApplies "217.32" ∧
    (corporationEligibleForReserveInRelevantYear ∧ verified21732Test)

/-- Section 217.33. Captures adjustment trigger for included accrual. -/
def recomputedAccrualGate (c : Context) (section21732Applies adjustedStubAccrualInIncludedYear : Prop) : Prop :=
  c.sectionApplies "217.33" ∧
    (section21732Applies ∧ adjustedStubAccrualInIncludedYear)

/-- Section 217.34. Captures principal-purpose trigger. -/
def avoidancePurposePartnershipMembership (c : Context) (corporateMember reasonableToConcludeAvoidanceWasMainReason : Prop) : Prop :=
  c.sectionApplies "217.34" ∧
    (corporateMember ∧ reasonableToConcludeAvoidanceWasMainReason)

/-- Section 217.35. Captures signed actual stub period accrual formula (A−B) × C/D − E. -/
def signedActualStubAccrual (c : Context) (qualifyingPartnership : Prop) (a b periodNumerator d e actual : Rat) : Prop :=
  c.sectionApplies "217.35" ∧
    (qualifyingPartnership ∧ d ≠ 0 ∧ actual = (a - b) * periodNumerator / d - e)

/-- Section 217.36. Captures designation route to additional income rule. -/
def designationTriggersFurtherRuleGate (c : Context) (corporationDesignatedAmountUnder21718SecondParagraphF otherStatutoryConditions : Prop) : Prop :=
  c.sectionApplies "217.36" ∧
    (corporationDesignatedAmountUnder21718SecondParagraphF ∧ otherStatutoryConditions)

/-- Section 217.37. Captures income inclusion when triggering provision applies. -/
def additionalAccrualInclusionGate (c : Context) (section21736Applies : Prop) (verifiedRequiredAmount incomeInclusion : Rat) : Prop :=
  c.sectionApplies "217.37" ∧
    (section21736Applies ∧ incomeInclusion = verifiedRequiredAmount)

/-- Section 218. Captures stock-for-mining-property route. -/
def prospectorStockDispositionGate (c : Context) (prospector disposedMiningPropertyOrRightToCorporation receivedShareConsideration : Prop) : Prop :=
  c.sectionApplies "218" ∧
    (prospector ∧ disposedMiningPropertyOrRightToCorporation ∧ receivedShareConsideration)

/-- Section 219. Captures basic occupational description. -/
def prospectorOccupationCategory (c : Context) (individual prospectsExploresOrDevelopsForMinerals : Prop) : Prop :=
  c.sectionApplies "219" ∧
    (individual ∧ prospectsExploresOrDevelopsForMinerals)

/-- Section 220. Captures extension to qualifying advance arrangement participants. -/
def nonProspectorExtensionGate (c : Context) (personOtherThanProspector verifiedPriorArrangementWithProspector : Prop) : Prop :=
  c.sectionApplies "220" ∧
    (personOtherThanProspector ∧ verifiedPriorArrangementWithProspector)

/-- Section 222. Captures business and eligible expenditure scope. -/
def canadianBusinessResearchDeductionGate (c : Context) (businessInCanada qualifyingResearchOrDevelopmentExpenditure : Prop) : Prop :=
  c.sectionApplies "222" ∧
    (businessInCanada ∧ qualifyingResearchOrDevelopmentExpenditure)

/-- Section 223.0.1. Captures explicitly historical cross-reference to former operation. -/
def formerResearchProvisionScope (c : Context) (applyingFormer223ToProperty taxpayerMadeExpenditureRespectingProperty : Prop) : Prop :=
  c.sectionApplies "223.0.1" ∧
    (applyingFormer223ToProperty ∧ taxpayerMadeExpenditureRespectingProperty)

/-- Section 223.1. Captures business derivation from identified transaction setting. -/
def canadianBusinessSeriesRuleGate (c : Context) (businessInCanada byArrangementTransactionEventOrSeries : Prop) : Prop :=
  c.sectionApplies "223.1" ∧
    (businessInCanada ∧ byArrangementTransactionEventOrSeries)

/-- Section 224. Captures taxpayer and repayment scope for additional deduction. -/
def repaymentDeductionScope (c : Context) (taxpayerUnder222Subsection1 qualifyingRepaidAmount : Prop) : Prop :=
  c.sectionApplies "224" ∧
    (taxpayerUnder222Subsection1 ∧ qualifyingRepaidAmount)

/-- Section 224.1. Captures statutory repayment expenditure deeming. -/
def repaymentDeemingGate (c : Context) (applying224 amountMeetsDeemedRepaymentConditions : Prop) : Prop :=
  c.sectionApplies "224.1" ∧
    (applying224 ∧ amountMeetsDeemedRepaymentConditions)

/-- Section 225. Captures reduction structure for aggregate deductions. -/
def researchDeductionsReduction (c : Context) (verifiedAggregate222Through224 statutoryReduction rawResult : Rat) : Prop :=
  c.sectionApplies "225" ∧
    (rawResult = verifiedAggregate222Through224 - statutoryReduction)

/-- Section 225.1. Captures loss restriction event before year end. -/
def lossRestrictionEventAdjustmentGate (c : Context) (lastSubjectToLossRestrictionEventBeforeYearEnd : Prop) : Prop :=
  c.sectionApplies "225.1" ∧
    (lastSubjectToLossRestrictionEventBeforeYearEnd)

/-- Section 225.2. Captures corporate context overriding section 230.0.0.1. -/
def corporateResearchDeemingContext (c : Context) (corporateTaxpayer applyingSections222Through225 : Prop) : Prop :=
  c.sectionApplies "225.2" ∧
    (corporateTaxpayer ∧ applyingSections222Through225)

/-- Section 225.3. Captures the context of expenditure deemed made in Canada. -/
def researchExpenseDeemedMadeInCanadaGate (c : Context) (verifiedQualifyingExpenditureCondition : Prop) : Prop :=
  c.sectionApplies "225.3" ∧
    (verifiedQualifyingExpenditureCondition)

/-- Section 226. Captures type and timing for allowable deduction. -/
def ordinaryCurrentResearchExpenseEligibility (c : Context) (currentExpenditure madeInTaxYear verifiedEligibleResearchGate : Prop) : Prop :=
  c.sectionApplies "226" ∧
    (currentExpenditure ∧ madeInTaxYear ∧ verifiedEligibleResearchGate)

/-- Section 226.1. Captures project branch for supplementary statutory rule. -/
def relatedResearchProjectGate (c : Context) (section226Project qualifyingProjectActivity : Prop) : Prop :=
  c.sectionApplies "226.1" ∧
    (section226Project ∧ qualifyingProjectActivity)

/-- Section 228. Captures bar for acquisition expenditures. -/
def researchRightsAcquisitionDeductionBar (c : Context) (expenditureToAcquireRightsInOrArisingOutOfResearchDevelopment : Prop) : Prop :=
  c.sectionApplies "228" ∧
    (expenditureToAcquireRightsInOrArisingOutOfResearchDevelopment)

/-- Section 229. Captures former deduction link to a property for depreciable class sections. -/
def formerResearchDeductionCapitalCostContext (c : Context) (deductionMadeUnderFormer223 reasonableToAttributeToCoveredProperty : Prop) : Prop :=
  c.sectionApplies "229" ∧
    (deductionMadeUnderFormer223 ∧ reasonableToAttributeToCoveredProperty)

/-- Section 230. Captures the common section 226 branch of SR&ED expenditure limits. -/
def currentResearchSection226Branch (c : Context) (applyingSection226 expenseIncurredForAndSubstantiallyAllAttributableToResearch currentExpenseDirectlyAttributableUnderRegulation : Prop) : Prop :=
  c.sectionApplies "230" ∧
    (applyingSection226 ∧ (expenseIncurredForAndSubstantiallyAllAttributableToResearch ∨ currentExpenseDirectlyAttributableUnderRegulation))

/-- Section 230.0.0.1. Captures statutory exception based on substantially all revenue. -/
def substantiallyResearchRevenueExceptionGate (c : Context) (allOrSubstantiallyAllRevenueFromProsecutionOfResearchDevelopment : Prop) : Prop :=
  c.sectionApplies "230.0.0.1" ∧
    (allOrSubstantiallyAllRevenueFromProsecutionOfResearchDevelopment)

/-- Section 230.0.0.1.1. Captures general current expenditure scope subject to exceptions. -/
def currentExpenditureDefinitionGate (c : Context) (expenditureMadeByTaxpayer fallsUnderEnumeratedException : Prop) : Prop :=
  c.sectionApplies "230.0.0.1.1" ∧
    (expenditureMadeByTaxpayer ∧ ¬ fallsUnderEnumeratedException)

/-- Section 230.0.0.2. Captures exclusion overriding first paragraph of section 230. -/
def researchExpenditureOverrideGate (c : Context) (qualifyingEnumeratedExcludedExpenditure : Prop) : Prop :=
  c.sectionApplies "230.0.0.2" ∧
    (qualifyingEnumeratedExcludedExpenditure)

/-- Section 230.0.0.3. Captures exclusion for specified employee profit-based pay or bonus. -/
def profitBasedRemunerationExclusionGate (c : Context) (applyingParagraphBOrCOf230 profitBasedPayOrBonus relatesToSpecifiedEmployee : Prop) : Prop :=
  c.sectionApplies "230.0.0.3" ∧
    (applyingParagraphBOrCOf230 ∧ profitBasedPayOrBonus ∧ relatesToSpecifiedEmployee)

/-- Section 230.0.0.3.1. Captures scope of specific tax year expenditure exclusions. -/
def particularYearExpenditureExclusionGate (c : Context) (applyingParagraphBOrCOf230 specifiedExpenditureInTaxationYear : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.1" ∧
    (applyingParagraphBOrCOf230 ∧ specifiedExpenditureInTaxationYear)

/-- Section 230.0.0.3.2. Captures group tax-year scope for allocation rule. -/
def associatedGroupYearScope (c : Context) (corporateTaxationYearEndsInReferenceCalendarYear verifiedGroupConditions : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.2" ∧
    (corporateTaxationYearEndsInReferenceCalendarYear ∧ verifiedGroupConditions)

/-- Section 230.0.0.3.3. Captures group agreement trigger. -/
def groupAgreementScope (c : Context) (associatedGroupInRelevantCalendarYear noGroupMemberDisqualifier : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.3" ∧
    (associatedGroupInRelevantCalendarYear ∧ noGroupMemberDisqualifier)

/-- Section 230.0.0.3.4. Captures prescribed form and additional certified corporate authorization requirement. -/
def groupAgreementFiledGate (c : Context) (agreementUnder23000033 inPrescribedForm taxpayerIsCorporation certifiedCopyOfLegallyAuthorizedApproval : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.4" ∧
    (agreementUnder23000033 ∧ inPrescribedForm ∧ (taxpayerIsCorporation → certifiedCopyOfLegallyAuthorizedApproval))

/-- Section 230.0.0.3.5. Captures group member deficiency context. -/
def associatedGroupMissingAgreementGate (c : Context) (associatedGroupInRelevantCalendarYear specifiedMemberDeficiency : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.5" ∧
    (associatedGroupInRelevantCalendarYear ∧ specifiedMemberDeficiency)

/-- Section 230.0.0.3.6. Captures deemed associated entity mechanism. -/
def deemedAssociatedCorporationScope (c : Context) (applyingNamedAssociatedGroupRules verifiedDeemedCorporationCategory : Prop) : Prop :=
  c.sectionApplies "230.0.0.3.6" ∧
    (applyingNamedAssociatedGroupRules ∧ verifiedDeemedCorporationCategory)

/-- Section 230.0.0.4. Captures same-day filing of election with first section 230.0.0.4.1 form. -/
def firstPrescribedFormElectionTiming (c : Context) (electionUnder230FirstParagraphC filedInPrescribedForm : Prop) (firstOtherFormDay electionFilingDay : Nat) : Prop :=
  c.sectionApplies "230.0.0.4" ∧
    (electionUnder230FirstParagraphC ∧ filedInPrescribedForm ∧ electionFilingDay = firstOtherFormDay)

/-- Section 230.0.0.4.1. Captures prescribed information filing scope after 1995. -/
def expenditureInformationFilingGate (c : Context) (qualifyingExpenditure : Prop) (taxYearStart : Nat) : Prop :=
  c.sectionApplies "230.0.0.4.1" ∧
    (qualifyingExpenditure ∧ 19951231 < taxYearStart)

/-- Section 230.0.0.4.2. Captures scope and priority rule. -/
def researchInformationOverrideGate (c : Context) (prescribedInformationForNamedExpenditure section2300005Override : Prop) : Prop :=
  c.sectionApplies "230.0.0.4.2" ∧
    (prescribedInformationForNamedExpenditure ∧ ¬ section2300005Override)

/-- Section 230.0.0.5. Captures required form missing trigger. -/
def missingPrescribedFormContext (c : Context) (formRequiredUnder23000041 filed : Prop) : Prop :=
  c.sectionApplies "230.0.0.5" ∧
    (formRequiredUnder23000041 ∧ ¬ filed)

/-- Section 230.0.0.5.1. Captures context for expenditure reduction. -/
def expenditureReductionScope (c : Context) (applying222Subsection1ParagraphBThroughE verifiedReductionTrigger : Prop) : Prop :=
  c.sectionApplies "230.0.0.5.1" ∧
    (applying222Subsection1ParagraphBThroughE ∧ verifiedReductionTrigger)

/-- Section 230.0.0.5.2. Captures reduction trigger for another party’s obligation. -/
def requiredReductionReportingGate (c : Context) (expenditureReducedUnder23000051 : Prop) : Prop :=
  c.sectionApplies "230.0.0.5.2" ∧
    (expenditureReducedUnder23000051)

/-- Section 230.0.0.6. Captures prepaid expense rule context. -/
def prepaidResearchExpenditureContext (c : Context) (expenditureMadeInYear otherwiseDeductibleButFor1751Subsection1 : Prop) : Prop :=
  c.sectionApplies "230.0.0.6" ∧
    (expenditureMadeInYear ∧ otherwiseDeductibleButFor1751Subsection1)

/-- Section 230.0.0.7. Captures scope for listed asset-related expenditure branches. -/
def qualifyingResearchAssetContext (c : Context) (applyingPortionsOf222And23000011 verifiedRelevantPropertyCondition : Prop) : Prop :=
  c.sectionApplies "230.0.0.7" ∧
    (applyingPortionsOf222And23000011 ∧ verifiedRelevantPropertyCondition)

/-- Section 231. Captures ordinary 1/2 inclusion and loss rates. -/
def ordinaryHalfInclusionRate (c : Context) (coveredCapitalGainOrLoss noSpecialRule : Prop) (base includedOrAllowable : Rat) : Prop :=
  c.sectionApplies "231" ∧
    (coveredCapitalGainOrLoss ∧ noSpecialRule ∧ includedOrAllowable = base / 2)

/-- Section 231.0.1. Captures historical special rate substitution context. -/
def historicInclusionFractionSubstitution (c : Context) (verifiedTaxYearAndHistoricSubstitution : Prop) : Prop :=
  c.sectionApplies "231.0.1" ∧
    (verifiedTaxYearAndHistoricSubstitution)

/-- Section 231.0.2. Captures weighted fraction using rates 3 / 4 and 2 / 3. -/
def weightedInclusionFractionBv (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.2" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (3 / 4) + secondStatutoryAmount * (2 / 3)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.3. Captures weighted fraction using rates 2 / 3 and 1 / 2. -/
def weightedInclusionFractionCv (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.3" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (2 / 3) + secondStatutoryAmount * (1 / 2)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.4. Captures weighted fraction using rates 3 / 4 and 2 / 3. -/
def weightedInclusionFractionDv (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.4" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (3 / 4) + secondStatutoryAmount * (2 / 3)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.5. Captures weighted fraction using rates 3 / 4 and 2 / 3. -/
def weightedInclusionFractionDvi (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.5" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (3 / 4) + secondStatutoryAmount * (2 / 3)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.6. Captures three-component weighted fraction. -/
def weightedInclusionFractionDvii (c : Context) (firstPeriodAmount secondPeriodAmount thirdPeriodAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.6" ∧
    (firstPeriodAmount + secondPeriodAmount + thirdPeriodAmount ≠ 0 ∧ result = (firstPeriodAmount * (3 / 4) + secondPeriodAmount * (2 / 3) + thirdPeriodAmount * (1 / 2)) / (firstPeriodAmount + secondPeriodAmount + thirdPeriodAmount))

/-- Section 231.0.7. Captures weighted fraction using rates 3 / 4 and 1 / 2. -/
def weightedInclusionFractionDviii (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.7" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (3 / 4) + secondStatutoryAmount * (1 / 2)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.8. Captures weighted fraction using rates 3 / 4 and 1 / 2. -/
def weightedInclusionFractionDix (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.8" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (3 / 4) + secondStatutoryAmount * (1 / 2)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.9. Captures weighted fraction using rates 2 / 3 and 1 / 2. -/
def weightedInclusionFractionDx (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.9" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (2 / 3) + secondStatutoryAmount * (1 / 2)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.10. Captures weighted fraction using rates 2 / 3 and 1 / 2. -/
def weightedInclusionFractionDxi (c : Context) (firstStatutoryAmount secondStatutoryAmount result : Rat) : Prop :=
  c.sectionApplies "231.0.10" ∧
    (firstStatutoryAmount + secondStatutoryAmount ≠ 0 ∧ result = (firstStatutoryAmount * (2 / 3) + secondStatutoryAmount * (1 / 2)) / (firstStatutoryAmount + secondStatutoryAmount))

/-- Section 231.0.11. Captures period net capital gain component. -/
def netCapitalGainForHistoricalFraction (c : Context) (capitalGains capitalLosses netCapitalGains : Rat) : Prop :=
  c.sectionApplies "231.0.11" ∧
    (capitalLosses < capitalGains ∧ netCapitalGains = capitalGains - capitalLosses)

/-- Section 231.2. Captures zero treatment for verified qualifying gifts. -/
def zeroTaxableCapitalGainOnQualifyingGift (c : Context) (giftToQualifiedDonee verifiedQualifyingPropertyAndGift : Prop) (taxableCapitalGain : Rat) : Prop :=
  c.sectionApplies "231.2" ∧
    (giftToQualifiedDonee ∧ verifiedQualifyingPropertyAndGift ∧ taxableCapitalGain = 0)

/-- Section 231.2.1. Captures ordinary scope and prescribed-interest exclusion. -/
def partnershipInterestDispositionGate (c : Context) (partnershipInterestDisposed prescribedInterest otherStatutoryConditions : Prop) : Prop :=
  c.sectionApplies "231.2.1" ∧
    (partnershipInterestDisposed ∧ ¬ prescribedInterest ∧ otherStatutoryConditions)

/-- Section 231.3. Captures specified historical-year context. -/
def historicDonorYearScope (c : Context) (applyingFormer2311Or2312 donorTaxYearIncludesOneOfSpecifiedDates : Prop) : Prop :=
  c.sectionApplies "231.3" ∧
    (applyingFormer2311Or2312 ∧ donorTaxYearIncludesOneOfSpecifiedDates)

/-- Section 231.4. Captures gift advantage trigger. -/
def giftWithAdvantageSpecialRuleGate (c : Context) (propertyDescribedIn2312 taxpayerEntitledToAdvantage : Prop) : Prop :=
  c.sectionApplies "231.4" ∧
    (propertyDescribedIn2312 ∧ taxpayerEntitledToAdvantage)

/-- Section 232. Captures general disposition rule subject to exclusions. -/
def generalCapitalGainOrLossDisposition (c : Context) (propertyDisposed fallsInStatutoryExcludedClass : Prop) : Prop :=
  c.sectionApplies "232" ∧
    (propertyDisposed ∧ ¬ fallsInStatutoryExcludedClass)

/-- Section 232.1. Captures share branch, date and further qualification dependency. -/
def post1977InvestmentLossShareGate (c : Context) (smallBusinessCorporationShare otherStatutoryConditions : Prop) (dispositionDate : Nat) : Prop :=
  c.sectionApplies "232.1" ∧
    (smallBusinessCorporationShare ∧ otherStatutoryConditions ∧ 19771231 < dispositionDate)

/-- Section 232.1.1. Captures applicable historical extension of small business corporation definition. -/
def historicSmallBusinessStatusScope (c : Context) (applying2321Or2361 satisfiesHistoricalSmallBusinessCondition : Prop) : Prop :=
  c.sectionApplies "232.1.1" ∧
    (applying2321Or2361 ∧ satisfiesHistoricalSmallBusinessCondition)

/-- Section 232.1.2. Captures corporate debt payment context. -/
def paidDebtInvestmentLossContext (c : Context) (taxpayerPaidAmountOfCorporateDebt creditorRelationshipCondition : Prop) : Prop :=
  c.sectionApplies "232.1.2" ∧
    (taxpayerPaidAmountOfCorporateDebt ∧ creditorRelationshipCondition)

/-- Section 233. Captures exclusion to extent otherwise accounted for. -/
def exclusionOfOtherwiseAccountedAmount (c : Context) (amountOtherwiseIncludedOrDeductible : Prop) : Prop :=
  c.sectionApplies "233" ∧
    (amountOtherwiseIncludedOrDeductible)

/-- Section 234. Captures gain subtraction with all three verified amounts. -/
def propertyDispositionGainWithReserve (c : Context) (proceeds adjustedCostBase dispositionExpense verifiedAllowedReserve rawGain : Rat) : Prop :=
  c.sectionApplies "234" ∧
    (rawGain = proceeds - (adjustedCostBase + dispositionExpense + verifiedAllowedReserve))

/-- Section 234.0.1. Captures nonqualifying security gift and excepted gift exclusion. -/
def nonqualifyingSecurityGiftGainGate (c : Context) (nonqualifyingSecurity giftedToQualifiedDonee exceptedGift : Prop) : Prop :=
  c.sectionApplies "234.0.1" ∧
    (nonqualifyingSecurity ∧ giftedToQualifiedDonee ∧ ¬ exceptedGift)

end QuebecLaw.TaxationAct.Provisions1091To1230
