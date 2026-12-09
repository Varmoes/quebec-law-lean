namespace QuebecLaw.LabourStandards

inductive PsychologicalHarassmentRemedy where
  | reinstatement
  | lostWageIndemnity
  | reasonableStepsToStopHarassment
  | moralDamages
  | punitiveDamages
  | employmentLossIndemnity
  | neededPsychologicalSupportForTribunalSetReasonablePeriod
  | disciplinaryRecordModification
  | otherFairAndReasonableDecision

def section123_15TribunalRemedyAvailable (_remedy : PsychologicalHarassmentRemedy)
    (tribunalFindsEmployeeVictimOfHarassment employerFailedSection81_19Obligations
      remedyFairAndReasonableConsideringAllCircumstancesIncludingDiscrimination : Bool) : Bool :=
  tribunalFindsEmployeeVictimOfHarassment && employerFailedSection81_19Obligations &&
    remedyFairAndReasonableConsideringAllCircumstancesIncludingDiscrimination

def section123_15LostWageIndemnityWithinCeiling (award lostWages : Nat) : Bool :=
  decide (award ≤ lostWages)

private def subjectToEmploymentInjuryRestriction : PsychologicalHarassmentRemedy → Bool
  | .lostWageIndemnity | .moralDamages | .neededPsychologicalSupportForTribunalSetReasonablePeriod =>
    true
  | _ => false

def section123_16RemedyExcludedForPeriod (remedy : PsychologicalHarassmentRemedy)
    (employeeSuffersQualifyingEmploymentInjuryFromHarassmentDuringPeriod : Bool) : Bool :=
  subjectToEmploymentInjuryRestriction remedy &&
    employeeSuffersQualifyingEmploymentInjuryFromHarassmentDuringPeriod

def section123_16DecisionMustBeReserved (remedy : PsychologicalHarassmentRemedy)
    (tribunalConsidersEmploymentInjuryFromHarassmentProbable : Bool) : Bool :=
  subjectToEmploymentInjuryRestriction remedy && tribunalConsidersEmploymentInjuryFromHarassmentProbable

def section123_17SettlementConfidentialityApplies
    (settlementAfterPsychologicalHarassmentComplaint saidWrittenOrDoneDuringSettlementProcess : Bool) :
    Bool :=
  settlementAfterPsychologicalHarassmentComplaint && saidWrittenOrDoneDuringSettlementProcess

def section123_17ReleaseFromConfidentialityApplies
    (partiesAgreedInWriting agreementIdentifiesCoveredElements agreementIndicatesEffectiveTime
      particularElementCovered releaseHasTakenEffect : Bool) : Bool :=
  partiesAgreedInWriting && agreementIdentifiesCoveredElements &&
    agreementIndicatesEffectiveTime && particularElementCovered && releaseHasTakenEffect

inductive DismissalComplaintFilingRoute where
  | writtenPresentedToCommission
  | mailedToCommissionAddress
  | filedWithAdministrativeLabourTribunal

def section124ComplaintMayProceed (_route : DismissalComplaintFilingRoute)
    (twoYearsUninterruptedServiceInSameEnterprise believesDismissalLackedGoodAndSufficientCause
      otherRemedialProcedureBeyondDamages : Bool) (daysFromDismissal : Nat) : Bool :=
  twoYearsUninterruptedServiceInSameEnterprise && believesDismissalLackedGoodAndSufficientCause &&
    !otherRemedialProcedureBeyondDamages && decide (daysFromDismissal ≤ 45)

def section124CommissionFilingOmissionInopposable (filedWithTribunal : Bool)
    (daysFromDismissal : Nat) : Bool :=
  filedWithTribunal && decide (daysFromDismissal ≤ 45)

def section125CommissionMayAppointSettlementFacilitator (complaintReceived partiesAgree : Bool) :
    Bool :=
  complaintReceived && partiesAgree

def section125SettlementRulesApply (section123_3Paragraph : Nat) : Bool :=
  decide (2 ≤ section123_3Paragraph ∧ section123_3Paragraph ≤ 4)

def section125CommissionMayDemandWrittenDismissalReasons (dismissalComplaintReceived : Bool) :
    Bool :=
  dismissalComplaintReceived

def section125CommissionMustGiveReasonsCopy (writtenReasonsObtained employeeRequestsCopy : Bool) :
    Bool :=
  writtenReasonsObtained && employeeRequestsCopy

def section126ReferralRequiredWithoutDelay (commissionReceivedComplaint settlementReached : Bool) :
    Bool :=
  commissionReceivedComplaint && !settlementReached

def section126_1CommissionMayRepresent
    (proceedingUnderDismissalDivision employeeInCertifiedGroup : Bool) : Bool :=
  proceedingUnderDismissalDivision && !employeeInCertifiedGroup

inductive DismissalProcedureSource where
  | administrativeLabourTribunalActTribunalMembersDecisionsAndExerciseOfJurisdiction
  | labourCodeSection100_12

def section127AppliesWithNecessaryModifications (_source : DismissalProcedureSource)
    (proceedingUnderDismissalDivision : Bool) : Bool :=
  proceedingUnderDismissalDivision

inductive UnjustDismissalRemedy where
  | reinstatement
  | wageIndemnity (amount : Nat) (wageNormallyEarnedWithoutDismissal : Nat)
  | otherFairAndReasonableDecision
  | limitedWageAndBenefitsIndemnity (amount : Nat) (wageAndBenefitsLost : Nat)

def section128RemedyAvailable (tribunalFindsDismissedWithoutGoodAndSufficientCause
    domesticOrExclusiveCareWorker : Bool) (remedy : UnjustDismissalRemedy) : Bool :=
  tribunalFindsDismissedWithoutGoodAndSufficientCause &&
    match remedy with
    | .reinstatement | .otherFairAndReasonableDecision => !domesticOrExclusiveCareWorker
    | .wageIndemnity amount wage =>
      !domesticOrExclusiveCareWorker && decide (amount ≤ wage)
    | .limitedWageAndBenefitsIndemnity amount loss =>
      domesticOrExclusiveCareWorker && decide (amount = loss)

def section130DismissalDecisionAppealable : Bool := false

def section130DismissalDecisionBindsBothSides (tribunalDecisionUnderDismissalDivision : Bool) :
    Bool :=
  tribunalDecisionUnderDismissalDivision

def section131DecisionTransmissionComplies (trueCopySentForthwithToCommission : Bool) : Bool :=
  trueCopySentForthwithToCommission

end QuebecLaw.LabourStandards
