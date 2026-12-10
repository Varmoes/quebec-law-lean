namespace QuebecLaw.EnvironmentQuality.EnvironmentalRegulationTransitions

/-- Dates use the numeric encoding YYYYMMDD. -/
def formerCompensationRegulationRevocationDate : Nat := 20241231

/-- S.Q. 2021, c. 5, sections 14 and 23(2). The date matches both archived
    replacement-status records after the statutory postponement window. -/
def compensationRegulationRevoked (date : Nat) : Prop :=
  formerCompensationRegulationRevocationDate ≤ date

-- S.Q. 2021, c. 5, section 16
def contractServiceException (contractDate : Nat)
    (municipalityOrIndigenousCommunityProvidedService concludedByProvider
      qualifyingRegulatoryContract : Prop) : Prop :=
  municipalityOrIndigenousCommunityProvidedService ∧ concludedByProvider ∧
    qualifyingRegulatoryContract ∧ contractDate < formerCompensationRegulationRevocationDate

def continuedCompensationDuty (section53311Compensation unpaidAtRevocation
    qualifyingServiceContractException : Prop) : Prop :=
  section53311Compensation ∧ unpaidAtRevocation ∧ ¬ qualifyingServiceContractException

/-- Under the saved rules, the share of the annual amount is proportional to
    months of eligible service. Expose the multiplier as a numerator and
    denominator to avoid integral division of the annual amount. -/
def compensationProrationFraction (eligibleServiceMonths : Nat) : Nat × Nat :=
  (eligibleServiceMonths, 12)

def transitionSchedulePower (date : Nat) (qualifyingDesignatedBody usesHistoricSchedule
    accountsForAdditionalPurpose usesRequiredCriteria : Prop) : Prop :=
  date ≤ formerCompensationRegulationRevocationDate ∧ qualifyingDesignatedBody ∧
    usesHistoricSchedule ∧ accountsForAdditionalPurpose ∧ usesRequiredCriteria

-- O.C. 234-2018, sections 37–41.
def privateWaterworksTransitionDate : Nat := 20180323

def preTransitionApprovedRateDeemedInEffect (ministerialApprovalOrOrderDate : Nat)
    (underEnvironmentQualityAct : Prop) : Prop :=
  underEnvironmentQualityAct ∧ ministerialApprovalOrOrderDate < privateWaterworksTransitionDate

def transitionalFirstRateNoticeComplies (noticeDate : Nat)
    (imposesOldActRateOnTransition servedPersonsNotified accordanceWithNewNoticeRules : Prop) :
    Prop :=
  imposesOldActRateOnTransition →
    noticeDate ≤ 20190323 ∧ servedPersonsNotified ∧ accordanceWithNewNoticeRules

def pendingRateApplicationContinuesUnderOldAct (sentToMinisterDate : Nat)
    (rateApprovalOrAmendmentApplication : Prop) : Prop :=
  rateApprovalOrAmendmentApplication ∧ sentToMinisterDate < privateWaterworksTransitionDate

def transitionalRateEffectiveYears : Nat := 1

def transitionalRateAnniversary (dateSetInMinisterialDecision : Nat) : Nat :=
  dateSetInMinisterialDecision

def privateWaterworksRegulationReplacesPredecessor (date : Nat) : Prop :=
  privateWaterworksTransitionDate ≤ date

end QuebecLaw.EnvironmentQuality.EnvironmentalRegulationTransitions
