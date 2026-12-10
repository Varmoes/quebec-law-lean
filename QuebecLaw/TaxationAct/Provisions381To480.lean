import Std

namespace QuebecLaw.TaxationAct.Provisions381To480

/-- I-3, s. 43.3. Models positive excess of the verified coverage amount over section 43.2 amount. -/
def multiEmployerInsuranceIncomeExcess (verifiedApplicableVersion : Prop)
    (establishedCoverageAmount section43point2Amount included : Nat) : Prop :=
  verifiedApplicableVersion ∧ (included = establishedCoverageAmount - section43point2Amount)

/-- I-3, s. 43.4. Models employment-income treatment for verified statutory benefits received in year. -/
def specifiedVeteransAmountsEmploymentIncome (verifiedApplicableVersion : Prop)
    (coveredAmountsReceived includedInEmploymentIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAmountsReceived → includedInEmploymentIncome)

/-- I-3, s. 47. Models the inclusion rule for nonexcluded profit-sharing allocations. -/
def profitSharingAllocatedIncome (verifiedApplicableVersion : Prop)
    (qualifyingAllocation excludedAllocation includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAllocation ∧ ¬ excludedAllocation → includedInIncome)

/-- I-3, s. 47.1. Models both inclusion routes subject to statutory exceptions. -/
def employeeTrustAndPlanReceiptsIncluded (verifiedApplicableVersion : Prop)
    (allocatedByEmployeeTrustInYear orReceivedFromEmployeeBenefitPlan exclusionApplies includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((allocatedByEmployeeTrustInYear ∨ orReceivedFromEmployeeBenefitPlan) ∧ ¬ exclusionApplies → includedInIncome)

/-- I-3, s. 47.1.1. Models the non-arm’s-length, employment and lifetime conditions for deemed receipt. -/
def benefitPlanReceiptDeeming (verifiedApplicableVersion : Prop)
    (receivedUnderBenefitPlan nonArmLength receivedInRespectOfIndividualsWork individualLiving deemedReceivedByIndividual : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnderBenefitPlan ∧ nonArmLength ∧ receivedInRespectOfIndividualsWork ∧ individualLiving → deemedReceivedByIndividual)

/-- I-3, s. 47.2. Models exclusion to the extent of qualifying returned contributions. -/
def excludeReturnedEmployeeContributions (verifiedApplicableVersion : Prop)
    (verifiedReturnOfEmployeeContribution includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedReturnOfEmployeeContribution → ¬ includedInIncome)

/-- I-3, s. 47.3. Models previously taxed amounts as contributions for section 47.2. -/
def previouslyIncludedAmountDeemedContribution (verifiedApplicableVersion : Prop)
    (includedInPrecedingYear paidFromEmployeeBenefitPlan deemedEmployeeContribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includedInPrecedingYear ∧ paidFromEmployeeBenefitPlan → deemedEmployeeContribution)

/-- I-3, s. 47.4. Models the scope of the deemed return. -/
def formerEmployeeTrustReturnGate (verifiedApplicableVersion : Prop)
    (receivedFromEmployeeBenefitPlan formerlyEmployeeTrust qualifiesToExtentOfSection475Amounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedFromEmployeeBenefitPlan ∧ formerlyEmployeeTrust → qualifiesToExtentOfSection475Amounts)

/-- I-3, s. 47.5. Models net allocations in paragraph (a). -/
def formerEmployeeTrustNetAllocations (verifiedApplicableVersion : Prop)
    (allocations priorPaid netAllocations : Nat) : Prop :=
  verifiedApplicableVersion ∧ (netAllocations = allocations - priorPaid)

/-- I-3, s. 47.6. Models the contribution-source requirement for verification. -/
def employeeBenefitPlanFundingGate (verifiedApplicableVersion : Prop)
    (employerOrNonArmLengthPersonContributesToAnother eligibleBenefitsArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerOrNonArmLengthPersonContributesToAnother ∧ eligibleBenefitsArrangement)

/-- I-3, s. 47.7. Models the qualifying federal election requirement. -/
def employeeTrustFederalElectionGate (verifiedApplicableVersion : Prop)
    (trusteeMadeValidSpecifiedElection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (trusteeMadeValidSpecifiedElection)

/-- I-3, s. 47.8. Models the ordinary excess using verified components. -/
def employeeTrustExcessComputation (verifiedApplicableVersion : Prop)
    (eligibleReceiptGainAndIncomeTotal qualifyingLossTotal excess : Nat) : Prop :=
  verifiedApplicableVersion ∧ (excess = eligibleReceiptGainAndIncomeTotal - qualifyingLossTotal)

/-- I-3, s. 47.9. Models two express exclusions. -/
def excludeProfitSharingFromEmployeeTrust (verifiedApplicableVersion : Prop)
    (profitSharingPlan deferredProfitSharingPlan treatedAsEmployeeTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (profitSharingPlan ∨ deferredProfitSharingPlan → ¬ treatedAsEmployeeTrust)

/-- I-3, s. 47.10. Models excess of covered benefits over verified previously included net amounts. -/
def salaryDeferralCurrentInclusion (verifiedApplicableVersion : Prop)
    (benefitsReceived previousInclusions previousReceiptsAndDeductions included : Nat) : Prop :=
  verifiedApplicableVersion ∧ (included = benefitsReceived - (previousInclusions - previousReceiptsAndDeductions))

/-- I-3, s. 47.11. Models deeming when a qualifying deferred right exists at year-end. -/
def salaryDeferralYearEndRightDeeming (verifiedApplicableVersion : Prop)
    (coveredYearEndRight amountDeemedReceivedAsBenefit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredYearEndRight → amountDeemedReceivedAsBenefit)

/-- I-3, s. 47.12. Models entry conditions for the nontrust rule. -/
def salaryDeferralNonTrustScope (verifiedApplicableVersion : Prop)
    (rightAtYearEnd arrangementNotGovernedTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rightAtYearEnd ∧ arrangementNotGovernedTrust)

/-- I-3, s. 47.13. Models threshold for evaluating the exception to section 47.11. -/
def nonresidentSalaryDeferralExceptionGate (verifiedApplicableVersion : Prop)
    (primarilyForBenefitOfNonresidentEmployees : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primarilyForBenefitOfNonresidentEmployees)

/-- I-3, s. 47.14. Models the separate-arrangement deeming for other purposes of Part I. -/
def salaryDeferralArrangementDeemedSeparate (verifiedApplicableVersion : Prop)
    (requiredSection37Inclusion otherUnrelatedBenefitsUnderSamePlan otherPartPurpose deemedSeparateArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredSection37Inclusion ∧ otherUnrelatedBenefitsUnderSamePlan ∧ otherPartPurpose → deemedSeparateArrangement)

/-- I-3, s. 47.15. Models the existence of a qualifying right during the year. -/
def rightToDeferredAmountDefinitionGate (verifiedApplicableVersion : Prop)
    (rightUnderPlanInTaxationYear coveredDeferredPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rightUnderPlanInTaxationYear ∧ coveredDeferredPayment)

/-- I-3, s. 47.16. Models two express exclusions. -/
def registeredPlansExcludedFromSalaryDeferral (verifiedApplicableVersion : Prop)
    (registeredPensionOrPooledRegisteredPension classifiedSalaryDeferral : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredPensionOrPooledRegisteredPension → ¬ classifiedSalaryDeferral)

/-- I-3, s. 47.17. Models scope of the trust branch of the definition. -/
def deferredAmountTrustBranchScope (verifiedApplicableVersion : Prop)
    (atTaxYearEnd trustGovernedByArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (atTaxYearEnd ∧ trustGovernedByArrangement)

/-- I-3, s. 47.18. Models both entity types. -/
def qualifyingPersonClassification (verifiedApplicableVersion : Prop)
    (corporation mutualFundTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∨ mutualFundTrust)

/-- I-3, s. 48. Models actor, instrument and employee relationship gateway. -/
def securitySaleAgreementToEmployeeGate (verifiedApplicableVersion : Prop)
    (qualifyingIssuer orRelatedIssuerSecurity ownOrRelatedEmployee coveredAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingIssuer ∧ orRelatedIssuerSecurity ∧ ownOrRelatedEmployee ∧ coveredAgreement)

/-- I-3, s. 49. Models the ordinary deemed benefit calculation. -/
def ordinaryEmployeeSecurityBenefit (verifiedApplicableVersion : Prop)
    (valueAtAcquisition securityPrice optionCost employmentBenefit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employmentBenefit = valueAtAcquisition - (securityPrice + optionCost))

/-- I-3, s. 49.2. Models the disposition-year timing rule. -/
def deferQualifyingShareBenefitUntilDisposition (verifiedApplicableVersion : Prop)
    (qualifyingCorporateShare section49point2ConditionsMet recognizedInDispositionYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCorporateShare ∧ section49point2ConditionsMet → recognizedInDispositionYear)

/-- I-3, s. 49.2.1. Models control or at least half the votes for the statutory relationship. -/
def mutualFundTrustCorporateNonArmLengthGate (verifiedApplicableVersion : Prop)
    (trustControlsCorporation : Prop) (corporateVotes totalVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (trustControlsCorporation ∨ (0 < totalVotes ∧ totalVotes ≤ 2 * corporateVotes))

/-- I-3, s. 49.2.2. Models the normal deemed order. -/
def ordinaryIdenticalSecurityDisposalOrder (verifiedApplicableVersion : Prop)
    (identicalSecurities noException earliestAcquiredFirst : Prop) : Prop :=
  verifiedApplicableVersion ∧ (identicalSecurities ∧ noException → earliestAcquiredFirst)

/-- I-3, s. 49.2.3. Models the core timing and identification gates for the deemed selection. -/
def identifiedIdenticalSecurityDisposition (verifiedApplicableVersion : Prop)
    (coveredAcquisition noInterveningIdenticalTransactions identifiedUnderFederalRule notAlreadyIdentified : Prop) (daysToDisposition : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredAcquisition ∧ noInterveningIdenticalTransactions ∧ identifiedUnderFederalRule ∧ notAlreadyIdentified ∧ daysToDisposition ≤ 30)

/-- I-3, s. 49.4. Models entry into the rights exchange inquiry. -/
def optionRightsExchangeScope (verifiedApplicableVersion : Prop)
    (disposedOfSection48Right considerationIncludesEligibleReplacementRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disposedOfSection48Right ∧ considerationIncludesEligibleReplacementRights)

/-- I-3, s. 49.5. Models entry into the employment-security exchange inquiry. -/
def securityExchangeRolloverScope (verifiedApplicableVersion : Prop)
    (coveredEmploymentSecurity disposedOrExchanged qualifyingReplacementSecurity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmploymentSecurity ∧ disposedOrExchanged ∧ qualifyingReplacementSecurity)

/-- I-3, s. 49.6. Models the exclusion from deemed disposition on that sole basis. -/
def avoidSoleSection785point2DeemedDisposition (verifiedApplicableVersion : Prop)
    (shareAcquiredUnderSection49point2 dispositionBasisSolelySection785point2 deemedDisposed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareAcquiredUnderSection49point2 ∧ dispositionBasisSolelySection785point2 → ¬ deemedDisposed)

/-- I-3, s. 49.7. Models entry gate for amounts paid in respect of rights. -/
def rightsAmountDeemingScope (verifiedApplicableVersion : Prop)
    (receivedCoveredAmounts section48AcquisitionRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedCoveredAmounts ∧ section48AcquisitionRights)

/-- I-3, s. 50. Models the ordinary arm’s-length rights transfer or disposition calculation. -/
def armsLengthOptionDispositionBenefit (verifiedApplicableVersion : Prop)
    (considerationValue rightsCost benefit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (benefit = considerationValue - rightsCost)

/-- I-3, s. 50.1. Models the identity and subject-matter gates. -/
def transferOptionRightsToIssuerScope (verifiedApplicableVersion : Prop)
    (issuerOrRelatedQualifyingPerson receivesCoveredRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuerOrRelatedQualifyingPerson ∧ receivesCoveredRights)

/-- I-3, s. 51. Models benefit amount when rights vest in a non-arm’s-length chain and are exercised. -/
def nonArmLengthVestedOptionExerciseBenefit (verifiedApplicableVersion : Prop)
    (value paidForSecurity originalRightsCost benefit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (benefit = value - (paidForSecurity + originalRightsCost))

/-- I-3, s. 52. Models the chain and disposition gates. -/
def nonArmLengthVestedOptionDispositionScope (verifiedApplicableVersion : Prop)
    (nonArmLengthChainVesting transfereeDisposesOfRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonArmLengthChainVesting ∧ transfereeDisposesOfRights)

/-- I-3, s. 52.0.1. Models the chain and issuer-related disposition gates. -/
def nonArmLengthVestedOptionIssuerDisposition (verifiedApplicableVersion : Prop)
    (nonArmLengthChainVesting dispositionToIssuerOrCoveredRelatedQualifyingPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonArmLengthChainVesting ∧ dispositionToIssuerOrCoveredRelatedQualifyingPerson)

/-- I-3, s. 52.1. Models the deemed benefit in the death year. -/
def deathOptionBenefit (verifiedApplicableVersion : Prop)
    (ownedImmediatelyBeforeDeath : Prop) (postDeathRightValue rightsCost benefit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ownedImmediatelyBeforeDeath ∧ benefit = postDeathRightValue - rightsCost)

/-- I-3, s. 53. Models the timing of deemed acquisition by employee. -/
def trusteeAcquisitionTimeDeeming (verifiedApplicableVersion : Prop)
    (trusteeHoldsSecurityForEmployee : Prop) (trusteeAcquisitionTime deemedEmployeeAcquisitionTime : Nat) : Prop :=
  verifiedApplicableVersion ∧ (trusteeHoldsSecurityForEmployee → trusteeAcquisitionTime = deemedEmployeeAcquisitionTime)

/-- I-3, s. 54. Models exclusion of other benefits in respect of same agreement. -/
def noOtherBenefitUnderSecuritiesAgreement (verifiedApplicableVersion : Prop)
    (coveredAgreement benefitsOutsideDivisionDeemedReceived : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement → ¬ benefitsOutsideDivisionDeemedReceived)

/-- I-3, s. 55. Models statutory income floor based on the no-benefit counterfactual. -/
def noBenefitCounterfactualIncomeFloor (verifiedApplicableVersion : Prop)
    (coveredAgreement : Prop) (deemedIncome incomeWithoutBenefit : Int) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement → incomeWithoutBenefit ≤ deemedIncome)

/-- I-3, s. 56. Models continued employee treatment under sections 48–52.1. -/
def formerEmployeeTreatmentContinues (verifiedApplicableVersion : Prop)
    (otherwiseCovered ceasedBeforeConditionsCompleted treatedAsEmployee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseCovered ∧ ceasedBeforeConditionsCompleted → treatedAsEmployee)

/-- I-3, s. 57. Models division exclusion outside employment connection. -/
def nonEmploymentBenefitsExcluded (verifiedApplicableVersion : Prop)
    (benefitNotReceivedByReasonOfEmployment divisionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitNotReceivedByReasonOfEmployment → ¬ divisionApplies)

/-- I-3, s. 58. Models scope and express exception for applying the arrangement rule. -/
def qualifyingPersonArrangementApplicationScope (verifiedApplicableVersion : Prop)
    (qualifyingPersonCoveredArrangement section53Context : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPersonCoveredArrangement ∧ ¬ section53Context)

/-- I-3, s. 58.0.7. Models ongoing reporting for specified formerly deferred securities. -/
def legacySecurityFilingDuty (verifiedApplicableVersion : Prop)
    (heldSecurityAcquiredUnderFormerSection5801 returnEnclosesRequiredInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heldSecurityAcquiredUnderFormerSection5801 → returnEnclosesRequiredInformation)

/-- I-3, s. 58.2. Models inclusion in employment income for the rebate share attributable to a deducted expense. -/
def federalGSTRebateForDeductedExpenseInclusion (verifiedApplicableVersion : Prop)
    (coveredExpenseDeducted federalGSTRebateReceived relatingExpenseExtentIncludedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpenseDeducted ∧ federalGSTRebateReceived → relatingExpenseExtentIncludedInIncome)

/-- I-3, s. 58.3. Models inclusion in employment income for the rebate share attributable to a deducted expense. -/
def quebecSalesTaxRebateForDeductedExpenseInclusion (verifiedApplicableVersion : Prop)
    (coveredExpenseDeducted quebecSalesTaxRebateReceived relatingExpenseExtentIncludedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpenseDeducted ∧ quebecSalesTaxRebateReceived → relatingExpenseExtentIncludedInIncome)

/-- I-3, s. 59. Models the exclusive source and attribution constraint on deductions. -/
def employmentDeductionLimits (verifiedApplicableVersion : Prop)
    (chapterAuthorizes reasonablyApplicableToEmploymentIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chapterAuthorizes ∧ reasonablyApplicableToEmploymentIncome)

/-- I-3, s. 59.1. Models disregard of qualifying Québec sales tax or GST rebates as reimbursements. -/
def employmentSalesTaxRebateNotReimbursement (verifiedApplicableVersion : Prop)
    (rebateUnderQuebecSalesTaxOrFederalGSTLaw excludedSectionsOrDivision treatedAsReimbursedOrEntitled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rebateUnderQuebecSalesTaxOrFederalGSTLaw ∧ ¬ excludedSectionsOrDivision → ¬ treatedAsReimbursedOrEntitled)

/-- I-3, s. 62. Models employment role and expense payment conditions. -/
def salesEmployeeDeductionGate (verifiedApplicableVersion : Prop)
    (sellsOrNegotiatesForEmployer requiredToPayOwnExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sellsOrNegotiatesForEmployer ∧ requiredToPayOwnExpenses)

/-- I-3, s. 62.1. Models both work-space use routes. -/
def workspaceQualifyingUse (verifiedApplicableVersion : Prop)
    (principalPlaceOfDuties exclusivelyUsedForIncome regularContinuousMeetings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (principalPlaceOfDuties ∨ (exclusivelyUsedForIncome ∧ regularContinuousMeetings))

/-- I-3, s. 62.2. Models limit against verified employment-income base. -/
def workspaceDeductionIncomeCap (verifiedApplicableVersion : Prop)
    (otherwiseEmploymentIncome deducted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deducted ≤ otherwiseEmploymentIncome)

/-- I-3, s. 62.3. Models carryforward for amount denied only by cap. -/
def workspaceCarryforward (verifiedApplicableVersion : Prop)
    (deniedInPriorYearSolelyBySection62point2 nextYearDeemedWorkspaceAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deniedInPriorYearSolelyBySection62point2 → nextYearDeemedWorkspaceAmount)

/-- I-3, s. 63. Models entry gate for nondriving employment travel expenses. -/
def nonVehicleEmploymentTravelScope (verifiedApplicableVersion : Prop)
    (nonMotorVehicleTravel inCourseOfDuties requiredToWorkAwayOrDifferentPlaces : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonMotorVehicleTravel ∧ inCourseOfDuties ∧ requiredToWorkAwayOrDifferentPlaces)

/-- I-3, s. 63.1. Models entry gate for motor vehicle expenditures. -/
def motorVehicleEmploymentTravelScope (verifiedApplicableVersion : Prop)
    (motorVehicleExpenses inCourseOfDuties requiredToWorkAwayOrDifferentPlaces : Prop) : Prop :=
  verifiedApplicableVersion ∧ (motorVehicleExpenses ∧ inCourseOfDuties ∧ requiredToWorkAwayOrDifferentPlaces)

/-- I-3, s. 64. Models qualifying base deduction and related expense context. -/
def travelRelatedCapitalDeductionScope (verifiedApplicableVersion : Prop)
    (deductsUnder62Or63Or63point1 qualifiedVehicleAircraftOrRelatedBorrowingAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deductsUnder62Or63Or63point1 ∧ qualifiedVehicleAircraftOrRelatedBorrowingAmount)

/-- I-3, s. 64.2. Models applicability of the special deduction limitation. -/
def employeeAircraftExpenseSpecialLimitScope (verifiedApplicableVersion : Prop)
    (ownsOrRentsAircraft usedForTravelInCourseOfDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownsOrRentsAircraft ∧ usedForTravelInCourseOfDuties)

/-- I-3, s. 64.3. Models the filing gate. -/
def certificationForListedEmploymentDeductions (verifiedApplicableVersion : Prop)
    (deductsUnder62Or63Or63point1 filesRequiredCertificationWithFiscalReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deductsUnder62Or63Or63point1 → filesRequiredCertificationWithFiscalReturn)

/-- I-3, s. 65. Models 12-hour travel condition and section 62 client-meal exception. -/
def ordinaryMealDeductionTravelMinimum (verifiedApplicableVersion : Prop)
    (mealConsumedDuringRequiredAbsence clientMealUnder62 : Prop) (awayHours : Nat) : Prop :=
  verifiedApplicableVersion ∧ (mealConsumedDuringRequiredAbsence ∧ 12 ≤ awayHours ∨ clientMealUnder62)

/-- I-3, s. 65.1. Models geographic or time test and reimbursement limits. -/
def goodsTransportMealsAndLodgingGate (verifiedApplicableVersion : Prop)
    (regularEligibleCollectionOrDelivery unreimbursedAndNotEntitled : Prop) (consecutiveHoursAway distanceKm : Nat) : Prop :=
  verifiedApplicableVersion ∧ (regularEligibleCollectionOrDelivery ∧ unreimbursedAndNotEntitled ∧ (12 ≤ consecutiveHoursAway ∨ 80 ≤ distanceKm))

/-- I-3, s. 66. Models the transport business and regular travel gateways. -/
def transportEmployeeTravelScope (verifiedApplicableVersion : Prop)
    (employerMainBusinessTransport regularRequiredTravelAway : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerMainBusinessTransport ∧ regularRequiredTravelAway)

/-- I-3, s. 67. Models qualifying work away from home. -/
def railwayEmployeeDeductionScope (verifiedApplicableVersion : Prop)
    (railwayEmployee awayFromOrdinaryResidence performingQualifyingDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (railwayEmployee ∧ awayFromOrdinaryResidence ∧ performingQualifyingDuties)

/-- I-3, s. 70. Models the surviving pension contribution branch. -/
def registeredPensionDeductionBranch (verifiedApplicableVersion : Prop)
    (contributionToRegisteredPension otherwiseDeductibleToStatutoryExtent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contributionToRegisteredPension ∧ otherwiseDeductibleToStatutoryExtent)

/-- I-3, s. 70.1. Models incorporation of the section 864 deduction amount. -/
def deductibleAmountSection864 (verifiedApplicableVersion : Prop)
    (eligibleUnderSection864 : Prop) (section864Amount deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleUnderSection864 ∧ deduction = section864Amount)

/-- I-3, s. 70.1.1. Models amount after verified excluded portion. -/
def eligibleExcessProfitSharingDeduction (verifiedApplicableVersion : Prop)
    (statutoryExcess excludedPortion deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction = statutoryExcess - excludedPortion)

/-- I-3, s. 70.2. Models the prescribed-plan route. -/
def prescribedPlanContributionDeduction (verifiedApplicableVersion : Prop)
    (contributedDuringYear forRenderedServices prescribedPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contributedDuringYear ∧ forRenderedServices ∧ prescribedPlan)

/-- I-3, s. 74.2. Models the 1986 designation and contribution relevance. -/
def historical1986PensionContributionScope (verifiedApplicableVersion : Prop)
    (designatedIn1986Return coveredContribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedIn1986Return ∧ coveredContribution)

/-- I-3, s. 75. Models the salary linkage for the listed employer-premium deduction. -/
def employerPremiumRelatedToDeductibleSalary (verifiedApplicableVersion : Prop)
    (section78SalaryDeductible premiumPayableOnSameSalary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section78SalaryDeductible ∧ premiumPayableOnSameSalary)

/-- I-3, s. 75.1. Models the insurance, timing and necessity conditions. -/
def necessaryProfessionalLiabilityInsuranceDeduction (verifiedApplicableVersion : Prop)
    (paidInYear professionalOrMalpracticeInsurance necessaryForStatutoryProfessionalStatus : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidInYear ∧ professionalOrMalpracticeInsurance ∧ necessaryForStatutoryProfessionalStatus)

/-- I-3, s. 75.2. Models the programme registration requirement. -/
def apprenticeMechanicRegistrationGate (verifiedApplicableVersion : Prop)
    (registeredInCanadianOrProvincialProgrammeForQualifyingMechanic : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredInCanadianOrProvincialProgrammeForQualifyingMechanic)

/-- I-3, s. 75.2.1. Models $1,000 and net formula limits. -/
def tradespersonToolDeductionCap (verifiedApplicableVersion : Prop)
    (employedAsTradesperson : Prop) (formulaA formulaB deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employedAsTradesperson ∧ deduction ≤ min 1000 (formulaA - formulaB))

/-- I-3, s. 75.3. Models the lesser-of deduction ceiling from independently established inputs. -/
def apprenticeMechanicDeductionCap (verifiedApplicableVersion : Prop)
    (eligibleApprentice : Prop) (verifiedIncomeCap verifiedToolAmount deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleApprentice ∧ deduction ≤ min verifiedIncomeCap verifiedToolAmount)

/-- I-3, s. 75.4. Models entry gate for deduction of excess amount. -/
def formerApprenticeExcessDeductionGate (verifiedApplicableVersion : Prop)
    (notEligibleAtSomeTimeInYear qualifyingExcessFromSection753 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notEligibleAtSomeTimeInYear ∧ qualifyingExcessFromSection753)

/-- I-3, s. 75.5. Models the prescribed cost reduction before rounding. -/
def toolCostReductionFormula (verifiedApplicableVersion : Prop)
    (originalCost apportionedDeduction totalBasis reducedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < totalBasis ∧ reducedCost ≤ originalCost ∧ (originalCost - reducedCost) * totalBasis = originalCost * apportionedDeduction)

end QuebecLaw.TaxationAct.Provisions381To480
