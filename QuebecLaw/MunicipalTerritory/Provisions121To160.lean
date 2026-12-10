namespace QuebecLaw.MunicipalTerritory.Provisions121To160

/-- O-9, s. 114. -/
def SucceedsToApplicantMunicipalities114
    (resultingMunicipality rightsObligationsOrProceedingOfApplicant : Prop) : Prop :=
  resultingMunicipality ∧ rightsObligationsOrProceedingOfApplicant

/-- O-9, s. 114: C-11 recognition carries over if every applicant was recognized. -/
def SuccessorRecognition114 (allApplicantMunicipalitiesRecognizedUnderC11Section29_1Paragraph2 :
    Prop) : Prop :=
  allApplicantMunicipalitiesRecognizedUnderC11Section29_1Paragraph2

/-- O-9, s. 115. -/
def ApplicantInstrumentContinues115
    (adoptedByApplicant appliesInApplicantsTerritory expired objectiveAttained replacedOrRepealed : Prop) : Prop :=
  adoptedByApplicant ∧
    appliesInApplicantsTerritory ∧ ¬ expired ∧ ¬ objectiveAttained ∧ ¬ replacedOrRepealed

/-- O-9, s. 116. -/
def ApplicantActRetainsEffect116 (actByApplicantForItsTerritory remainsExpedient : Prop) : Prop :=
  actByApplicantForItsTerritory ∧ remainsExpedient

/-- O-9, s. 116.1. -/
def DetachmentRulesApply116_1 (amalgamationDetachesLocalTerritoryFromRCM : Prop) : Prop :=
  amalgamationDetachesLocalTerritoryFromRCM

/-- O-9, s. 117. -/
def PriorTaxSaleProcedureContinues117
    (taxSaleRepurchaseOrRedemption beganBeforeAmalgamationOrderInForce : Prop) : Prop :=
  taxSaleRepurchaseOrRedemption ∧ beganBeforeAmalgamationOrderInForce

/-- O-9, s. 118. -/
def FirstFiscalYearDuty118
    (specifiedBudgetTaxBylawOrResolutionCollectionRollOrBillActMissingAtCommencement : Prop) : Prop :=
  specifiedBudgetTaxBylawOrResolutionCollectionRollOrBillActMissingAtCommencement

/-- O-9, s. 119. -/
def RollValueAdjustment119
    (originalValue adjustedValue sourceMedian largestApplicantMedian : Nat) : Prop :=
  0 < sourceMedian ∧ adjustedValue * sourceMedian = originalValue * largestApplicantMedian

/-- O-9, s. 120. -/
def AdjustedValuesExcluded120
    (taxImposedByApplicant rateFixedAtCommencement rateAlreadyInForce : Prop) : Prop :=
  taxImposedByApplicant ∧ rateFixedAtCommencement ∧ ¬ rateAlreadyInForce

/-- O-9, s. 121. -/
def SuccessorRoll121
    (largestApplicantRollIncluded otherRollsAdjustedUnder119 medianAndFactorFromLargestApplicant : Prop) : Prop :=
  largestApplicantRollIncluded ∧ otherRollsAdjustedUnder119 ∧ medianAndFactorFromLargestApplicant

/-- O-9, s. 122. -/
def ApplicantStaffProtection122
    (becomesSuccessorStaff salaryNotReduced retainsSeniorityAndBenefits laidOffOrDismissedBecauseOfAmalgamation : Prop) : Prop :=
  becomesSuccessorStaff ∧
    salaryNotReduced ∧ retainsSeniorityAndBenefits ∧ ¬ laidOffOrDismissedBecauseOfAmalgamation

/-- O-9, s. 123. -/
def PriorQualificationPeriodCounts123
    (qualifiedPeriodBeforeAmalgamation residenceOwnershipOrBusinessOccupancyInApplicantTerritory : Prop) : Prop :=
  qualifiedPeriodBeforeAmalgamation ∧ residenceOwnershipOrBusinessOccupancyInApplicantTerritory

/-- O-9, s. 124. -/
def EarlierPollingDate124
    (governmentFixesDate onMinistersRecommendation earlierThanOrderDate : Prop) : Prop :=
  governmentFixesDate ∧ onMinistersRecommendation ∧ earlierThanOrderDate

/-- O-9, s. 124.1. -/
def AssistanceFloor124_1
    (coveredGovernmentGrantOrEntitlement duringTenYearPostOrderPeriod : Prop) (paidCents counterfactualApplicantTotalCents : Nat) : Prop :=
  coveredGovernmentGrantOrEntitlement ∧
    duringTenYearPostOrderPeriod ∧ counterfactualApplicantTotalCents ≤ paidCents

/-- O-9, s. 124.1: the order cannot depart from the assistance floor. -/
def OrderConditionPermitted124_1 (derogatesFromAssistanceGuarantee : Prop) : Prop :=
  ¬ derogatesFromAssistanceGuarantee

/-- O-9, s. 125. -/
def DivisionRuleApplies125 (consistentWithOrderConditions : Prop) : Prop :=
  consistentWithOrderConditions

end QuebecLaw.MunicipalTerritory.Provisions121To160
