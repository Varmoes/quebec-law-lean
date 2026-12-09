namespace QuebecLaw.IndustrialAccidents

def section39_professionalReportingDuty (designatedAndGivenRecordAccess
    reportsToDesignatingEmployer : Prop) : Prop :=
  designatedAndGivenRecordAccess → reportsToDesignatingEmployer

def section39_professionalMayDisclose
    (necessaryForSummaryAndOpinionEnablingEmployersStatutoryRights : Prop) : Prop :=
  necessaryForSummaryAndOpinionEnablingEmployersStatutoryRights

def section39_employerOrAuthorizedRecipientUseAllowed
    (forExerciseOfEmployersRightsUnderAct : Prop) : Prop :=
  forExerciseOfEmployersRightsUnderAct

def section40_computerizedRecordTranscriptDuty (hasStatutoryAccessToComputerizedRecord
    commissionFurnishesWrittenIntelligibleTranscript : Prop) : Prop :=
  hasStatutoryAccessToComputerizedRecord → commissionFurnishesWrittenIntelligibleTranscript

def section41_timelyInformationDuty (requestUnder36Through40 furnishedWithinReasonableTime : Prop) :
    Prop :=
  requestUnder36Through40 → furnishedWithinReasonableTime

inductive RegieInformationCategory where
  | identificationOfWorkerWithEmploymentInjury | administrationCostsAndExpensesRecoveredFromCommission

def section42_regieInformationDuty (_category : RegieInformationCategory)
    (heldByRegie commissionRequestsForAdministrationOfAct informationFurnished : Prop) : Prop :=
  (heldByRegie ∧ commissionRequestsForAdministrationOfAct) → informationFurnished

structure PensionCoordinationAgreementContents where
  fixesDeemedDisabilityPensionApplicationDate : Prop
  identifiesIncomeReplacementBeneficiariesAndPaymentMonthsForListedPurposes : Prop
  identifiesReducedOrCancelledNonRecoverableBenefitsAndPeriodsForSection105_3 : Prop
  determinesRecoverableDisabilityOrRetirementAmountsAndPaymentTermsForOffset : Prop
  identifiesDisabilityPensionBeneficiariesMonthsAndAmounts : Prop

def section42_1_primaryAgreementRequirements (contents : PensionCoordinationAgreementContents) :
    Prop :=
  contents.fixesDeemedDisabilityPensionApplicationDate ∧
    contents.identifiesIncomeReplacementBeneficiariesAndPaymentMonthsForListedPurposes ∧
    contents.identifiesReducedOrCancelledNonRecoverableBenefitsAndPeriodsForSection105_3 ∧
    contents.determinesRecoverableDisabilityOrRetirementAmountsAndPaymentTermsForOffset ∧
    contents.identifiesDisabilityPensionBeneficiariesMonthsAndAmounts

def section42_1_additionalAgreementRequirements
    (identifiesReplacementOrPartialIndemnityBeneficiariesAndPeriodsFor116_3
      estimatesAnnualCostsUnder42_1_1 setsCostAndReimbursementRules : Prop) : Prop :=
  identifiesReplacementOrPartialIndemnityBeneficiariesAndPeriodsFor116_3 ∧
    estimatesAnnualCostsUnder42_1_1 ∧ setsCostAndReimbursementRules

def section42_1_additionalAgreementMayFixLateInterest
    (concernsLateReimbursementOfCoveredCosts : Prop) : Prop :=
  concernsLateReimbursementOfCoveredCosts

def section42_1_parentalInsuranceAgreementRequirement
    (commissionAndRetraiteQuebecAgreeToShareNecessaryParentalInsuranceInformation : Prop) : Prop :=
  commissionAndRetraiteQuebecAgreeToShareNecessaryParentalInsuranceInformation

def section42_1_1_commissionCostComponents
    (additionalBasePensionBenefits development maintenance administration : Nat) : Nat :=
  additionalBasePensionBenefits + development + maintenance + administration

def section42_1_1_costAndReportingRequirements (commissionBearsMeasureCosts
    annualRetraiteQuebecReportOfPriorFiscalCostsSentToCommissionAndResponsibleMinister : Prop) :
    Prop :=
  commissionBearsMeasureCosts ∧ annualRetraiteQuebecReportOfPriorFiscalCostsSentToCommissionAndResponsibleMinister

def section42_1_1_increasedPensionCostIsBenefitForReimbursement
    (increasedCostArisesFromMeasure : Prop) : Prop :=
  increasedCostArisesFromMeasure

inductive IndustrialAccidentAccessOverride where
  | section38 | section208 | section215 | section217 | section226 | section229 | section231
  | section233_1 | section233_4 | thirdParagraph280 | secondParagraph296
  | firstAndSecondParagraphs13OfAdministrativeLabourTribunalAct

def section43_provisionAppliesDespiteAccessAct
    (_provision : IndustrialAccidentAccessOverride) : Prop := True

def section44_incomeIndemnityEntitlement (employmentInjury employedWhenInjuryAppears
    unableBecauseOfInjuryToPerformCurrentEmployment unableBecauseOfInjuryToPerformUsualEmployment :
      Prop) : Prop :=
  employmentInjury ∧
    ((employedWhenInjuryAppears ∧ unableBecauseOfInjuryToPerformCurrentEmployment) ∨
      (¬ employedWhenInjuryAppears ∧ unableBecauseOfInjuryToPerformUsualEmployment))

def section44_usualEmploymentCountsAsEmployment (noLongerEmployedAtManifestation : Prop) : Prop :=
  noLongerEmployedAtManifestation

def section45_indemnityEqualsNinetyPercent (weightedNetAnnualIncome indemnity : Nat) : Prop :=
  10 * indemnity = 9 * weightedNetAnnualIncome

def section46_inabilityPresumed (employmentInjury consolidated : Prop) : Prop :=
  employmentInjury ∧ ¬ consolidated

def section47_consolidatedInjuryRehabilitationIndemnity
    (consolidated rehabilitationNeededForReturnToEmployment returnToEmploymentNotPossible
      rehabilitationNeededForSuitableFullTimeEmployment : Prop) : Prop :=
  consolidated ∧
    (rehabilitationNeededForReturnToEmployment ∨
      (returnToEmploymentNotPossible ∧ rehabilitationNeededForSuitableFullTimeEmployment))

def section48_indemnityAfterLateRecovery
    (recoveredCapacityAfterReturnRightDeadline hasReturnedToEmploymentOrEquivalent
      refusedReturnWithoutValidReason withinOneYearOfRecovery : Prop) : Prop :=
  recoveredCapacityAfterReturnRightDeadline ∧ ¬ hasReturnedToEmploymentOrEquivalent ∧
    ¬ refusedReturnWithoutValidReason ∧ withinOneYearOfRecovery

def section48_reduceByQualifyingCessationPayment (baseIndemnity cessationPaymentUnderOtherLaw : Nat) :
    Nat :=
  baseIndemnity - cessationPaymentUnderOtherLaw

def section49_indemnityAdjustedForSuitableEmployment
    (injuryPreventsUsualEmployment nowAbleToDoSuitableFullTimeEmployment : Prop) : Prop :=
  injuryPreventsUsualEmployment ∧ nowAbleToDoSuitableFullTimeEmployment

def section49_reducedIndemnity (baseIndemnity suitableEmploymentWeightedNetIncome : Nat) : Nat :=
  baseIndemnity - suitableEmploymentWeightedNetIncome

def section49_unavailableSuitableEmploymentFullIndemnity (qualifiesForSuitableEmploymentAdjustment
    suitableEmploymentUnavailable hasTakenSuitableEmployment refusedWithoutValidReason
    withinOneYearOfCapacity : Prop) : Prop :=
  qualifiesForSuitableEmploymentAdjustment ∧ suitableEmploymentUnavailable ∧
    ¬ hasTakenSuitableEmployment ∧ ¬ refusedWithoutValidReason ∧ withinOneYearOfCapacity

def section49_fullIndemnityReducedByQualifyingCessationPayment
    (baseIndemnity cessationPaymentUnderOtherLaw : Nat) : Nat :=
  section48_reduceByQualifyingCessationPayment baseIndemnity cessationPaymentUnderOtherLaw

def section50_grossIncomeForSuitableEmployment (estimatedGrossAnnualIncome
    bracketLowerIncome maximumInsurableAnnualEarnings : Nat) : Nat :=
  if maximumInsurableAnnualEarnings < estimatedGrossAnnualIncome then maximumInsurableAnnualEarnings
  else bracketLowerIncome

def section50_tableRequirements (publishedAnnuallyInGazette effectiveJanuaryFirst : Prop) : Prop :=
  publishedAnnuallyInGazette ∧ effectiveJanuaryFirst

def section50_firstBracketUpperIncome (upperIncomeBeforeRounding : Nat) : Nat :=
  upperIncomeBeforeRounding / 500 * 500

def section50_incomeBracketWidthsInDollars (firstWidth secondWidth laterOrdinaryWidth : Nat) : Prop :=
  firstWidth ≤ 1000 ∧ secondWidth = 2000 ∧ laterOrdinaryWidth = 3000

def section51_recoversIndemnityAndOtherBenefits (heldSuitableFullTimeEmployment
    gaveItUpWithinTwoYearsOnAdviceOfAttendingHealthProfessional
    professionallyConsideredNotReasonablyFit orWorkEndangersHealthSafetyOrIntegrity : Prop) : Prop :=
  heldSuitableFullTimeEmployment ∧ gaveItUpWithinTwoYearsOnAdviceOfAttendingHealthProfessional ∧
    (professionallyConsideredNotReasonablyFit ∨ orWorkEndangersHealthSafetyOrIntegrity)

end QuebecLaw.IndustrialAccidents
