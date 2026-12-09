namespace QuebecLaw.CollectiveAgreementDecrees

inductive DecreeActViolationSource where
  | decree
  | regulationMadeObligatory
  | actProvision

/-- Fine bounds in whole dollars for the residual offence under section 38. -/
def section38FineRange (_source : DecreeActViolationSource)
    (violated coveredByPrecedingSection subsequentOffence : Bool) : Option (Nat × Nat) :=
  if violated && !coveredByPrecedingSection then
    if subsequentOffence then some (200, 500) else some (50, 200)
  else none

inductive DecreeOffenceParticipation where
  | aids
  | abets
  | counsels
  | allows
  | authorizes
  | commands

def section39ParticipationOffence (_participation : DecreeOffenceParticipation)
    (assistedOrInducedOffenceUnderAct : Bool) : Bool :=
  assistedOrInducedOffenceUnderAct

def section39PenaltyOnConviction {Penalty : Type} (underlyingOffencePenalty : Penalty) : Penalty :=
  underlyingOffencePenalty

inductive CommitteeDisqualificationConviction where
  | section37_1
  | section39RelatedToSection37_1
  | other

def section39_1CommitteeFunctionBarred (conviction : CommitteeDisqualificationConviction)
    (yearsElapsed : Nat) (pardonObtained : Bool) : Bool :=
  !pardonObtained && decide (yearsElapsed < 5) &&
    match conviction with
    | .section37_1 | .section39RelatedToSection37_1 => true
    | .other => false

inductive GazetteInstrument where
  | decree
  | regulation
  | notice

def section40GazetteAuthenticityAndJudicialNotice (_instrument : GazetteInstrument)
    (civilOrPenalActionUnderAct publishedInGazette : Bool) : Bool :=
  civilOrPenalActionUnderAct && publishedInGazette

inductive CommitteeEvidenceDocument where
  | committeeOrExaminerMinutes
  | qualificationCertificate
  | otherCommitteeOrExaminerDocument
  | copyCertifiedByCommitteeSecretary

def section41DocumentProvesContents (_document : CommitteeEvidenceDocument)
    (provedContrary : Bool) : Bool :=
  !provedContrary

def section41SignatureOrCapacityProofRequired (_document : CommitteeEvidenceDocument) : Bool :=
  false

inductive InformerEvidencePurpose where
  | linkActionToComplaint
  | discoverInformerIdentity
  | other

def section42EvidenceBarred (actionUnderAct : Bool) (purpose : InformerEvidencePurpose) : Bool :=
  actionUnderAct && match purpose with
  | .linkActionToComplaint | .discoverInformerIdentity => true
  | .other => false

def section43CivilSuitHasHearingAndDecisionPriority (civilSuitUnderAct : Bool) : Bool :=
  civilSuitUnderAct

def section44CombinedClaimJurisdictionAmount (claimedAmounts : List Nat)
    (sameProfessionalEmployer proceedsFromEmployeesOrCommittee : Bool) : Option Nat :=
  if sameProfessionalEmployer && proceedsFromEmployeesOrCommittee &&
      decide (2 ≤ claimedAmounts.length) then some claimedAmounts.sum
  else none

def section45PaymentRecipientMeetsRequirement (committeeClaimReceived paysCommittee : Bool) : Bool :=
  !committeeClaimReceived || paysCommittee

def section45InterestStartDate (committeeClaimDate : Nat) : Nat := committeeClaimDate

def section45InterestUsesTaxAdministrationRate : Bool := true

def section46MinisterDeductionRequired
    (ministerRequested repayableUnderAssistanceActSection90 : Bool) : Bool :=
  ministerRequested && repayableUnderAssistanceActSection90

structure CommitteeRecoveries where
  grossCollected : Nat
  section22PercentageAmount : Nat
  ministerRecovery : Option Nat

/-- The optional minister recovery represents a required deduction under section 46. -/
def section46EmployeeAndMinisterAmounts (recoveries : CommitteeRecoveries) : Option (Nat × Nat) :=
  let ministerAmount := recoveries.ministerRecovery.getD 0
  let deductions := recoveries.section22PercentageAmount + ministerAmount
  if deductions ≤ recoveries.grossCollected then
    some (recoveries.grossCollected - deductions, ministerAmount)
  else none

def section47CommitteeMayIncludePercentageInDemand (committeeMadeDemand : Bool) : Bool :=
  committeeMadeDemand

def section47CourtMustAwardPercentage (committeeContinuesInEmployeesPlace : Bool) : Bool :=
  committeeContinuesInEmployeesPlace

def section48CommitteeMayJoinCancellationDemand
    (committeeExercisingEmployeesRecourses arrangementBetweenEmployeesAndEmployerOrThirdPerson
      intendedToInfringeOrEvadeActOrDecree cancellationNeeded : Bool) : Bool :=
  committeeExercisingEmployeesRecourses && arrangementBetweenEmployeesAndEmployerOrThirdPerson &&
    intendedToInfringeOrEvadeActOrDecree && cancellationNeeded

def section48CancellationJurisdictionAmount (committeeClaimAmount : Nat) : Nat :=
  committeeClaimAmount

def section48EmployeeJoinderRequired : Bool := false

def section49LeadingQuestionsPermitted
    (committeeProducedEmployeeWitness employedByOppositeParty : Bool) : Bool :=
  committeeProducedEmployeeWitness && employedByOppositeParty

inductive DecreeExpertReportDispute where
  | employeeCompetency
  | classificationOfOperations
  | hoursOfLabour

def section50ExpertReportRequired (_issue : DecreeExpertReportDispute)
    (contestedInCivilSuitInvolvingDecree plaintiffCommitteeRequestedReport : Bool) : Bool :=
  contestedInCivilSuitInvolvingDecree && plaintiffCommitteeRequestedReport

def section52CommitteeMayInstitutePenalProceedings
    (offenceUnderAct compliesWithCodeOfPenalProcedureArticle10 : Bool) : Bool :=
  offenceUnderAct && compliesWithCodeOfPenalProcedureArticle10

def section52FineBelongsToCommittee (committeeTookChargeOfProceedings fineImposed : Bool) : Bool :=
  committeeTookChargeOfProceedings && fineImposed

end QuebecLaw.CollectiveAgreementDecrees
