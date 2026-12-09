namespace QuebecLaw.ConstructionLabour

def section120ResidualFine (actOrRegulationBreach collectiveAgreementBreach
    excludedAgreementMatter otherPenalty individual : Bool) : Option (Nat × Nat) :=
  if (actOrRegulationBreach || (collectiveAgreementBreach && !excludedAgreementMatter)) &&
      !otherPenalty then
    some (if individual then (500, 2500) else (1500, 7500))
  else none

def section121InquiryRequired (writtenComplaintReportsActInfringement : Bool) : Bool :=
  writtenComplaintReportsActInfringement

/-- For a claim within section 122(1), measured from its legally applicable starting event. -/
def section122CivilPrescriptionMonths (qualifyingFirstRegisteredClaimInterrupted : Bool) :
    Nat :=
  if qualifyingFirstRegisteredClaimInterrupted then 6 else 12

def section122ReprisalOffence (section123_7Applies employerDismissedSuspendedLaidOffOrThreatened
    specifiedMotive employerProvedValidReason : Bool) : Bool :=
  !section123_7Applies && employerDismissedSuspendedLaidOffOrThreatened &&
    specifiedMotive && !employerProvedValidReason

def section122PunitiveWageMonths (dismissedSuspendedOrLaidOff prohibitedActionOrLowerClassification :
    Bool) : Nat :=
  if dismissedSuspendedOrLaidOff && prohibitedActionOrLowerClassification then 3 else 0

def section122DirectorWageLiabilityCapMonths : Nat := 6

def section122CommissionWageReimbursementRequired (caseWithinSubsection7 : Bool) : Bool :=
  caseWithinSubsection7

/-- The count includes the present conviction and must be positive to produce a fine range. -/
def section122_2RepeatedFineRange (convictionCount : Nat) (base : Nat × Nat) :
    Option (Nat × Nat) :=
  match convictionCount with
  | 0 => none
  | 1 => some base
  | 2 => some (2 * base.1, 2 * base.2)
  | _ + 3 => some (3 * base.1, 3 * base.2)

def section123ArbitratorPayRegulationConsultationRequired : Bool := true

def section123IntergovernmentalRegulationSubjectToSections8And17 : Bool := false

def section123_1TradeTasksReviewIntervalYears : Nat := 5

def section123_2GovernmentSubstituteRegulationAvailable (commissionFailedWithinReasonableTime
    ministerRecommended : Bool) : Bool :=
  commissionFailedWithinReasonableTime && ministerRecommended

def section123_3CommissionMayAdoptAfterConsultation (submittedToCommittee : Bool)
    (elapsedDays : Nat) : Bool :=
  submittedToCommittee && 30 ≤ elapsedDays

def section123_4ConstructionInformationTransferRequired (coveredPublicBody possessesInformation
    concernsConstructionOrItsActors accessActPermitsTransfer : Bool) : Bool :=
  coveredPublicBody && possessesInformation && concernsConstructionOrItsActors &&
    accessActPermitsTransfer

def section123_4_1AgreementMayAuthorizePersonalInformationExchange (qualifyingLawfulAgreement
    preventsDetectsOrRepressesOffencesUnderCoveredAct : Bool) : Bool :=
  qualifyingLawfulAgreement && preventsDetectsOrRepressesOffencesUnderCoveredAct

def section123_4_2CommissionMustCollectAndUpdateContractingData (neededForCitedRegimes : Bool) :
    Bool :=
  neededForCitedRegimes

def section123_4_3ProsecutorMustProvideConvictionInformation (coveredConviction neededForCitedRegimes :
    Bool) : Bool :=
  coveredConviction && neededForCitedRegimes

def section123_4_4CommissionMustCommunicateContractorInformation (holdsCoveredInformation
    neededForLicenceRestrictionOrPublicContracting : Bool) : Bool :=
  holdsCoveredInformation && neededForLicenceRestrictionOrPublicContracting

def section123_4_5ConstructionIncidentReportRequired (coveredBody carriesOutOrCommissionsWork
    coveredIncidentConnectedToWork broughtToAttention : Bool) : Bool :=
  coveredBody && carriesOutOrCommissionsWork && coveredIncidentConnectedToWork &&
    broughtToAttention

def section123_5DisclosureAuthorized (believesViolationOrOffence restrictionUnderAccessActSection33
    lawyerOrNotaryClientSecrecy : Bool) : Bool :=
  believesViolationOrOffence && !restrictionUnderAccessActSection33 && !lawyerOrNotaryClientSecrecy

def section123_6CivilImmunity (goodFaith qualifyingCommunicationToCommission : Bool) : Bool :=
  goodFaith && qualifyingCommunicationToCommission

def section123_7ReprisalProhibited (becauseOfGoodFaithCommunicationOrRelatedCooperation
    threatenedToDeterCommunicationOrRelatedCooperation : Bool) : Bool :=
  becauseOfGoodFaithCommunicationOrRelatedCooperation ||
    threatenedToDeterCommunicationOrRelatedCooperation

def section123_7ReprisalPresumed (communicatedInformation listedAdverseEmploymentMeasure : Bool) :
    Bool :=
  communicatedInformation && listedAdverseEmploymentMeasure

def section123_8CommissionMustProtectConfidentiality (communicatedInformationOrSourceIdentity :
    Bool) : Bool :=
  communicatedInformationOrSourceIdentity

def section123_8AccessOrRectificationAvailableForCommunicatedInformation : Bool := false

end QuebecLaw.ConstructionLabour
