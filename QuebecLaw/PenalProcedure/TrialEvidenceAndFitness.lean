namespace QuebecLaw.PenalProcedure.TrialEvidenceAndFitness

inductive Party
  | prosecutor | defendant
  deriving DecidableEq

/-- Article 205 puts the costs on the party requesting transcription. -/
def transcriptionCosts (applicant : Party) : Party := applicant

def transcriptAttested (transcriberSworeAccuracy transcriberSigned : Bool) : Bool :=
  transcriberSworeAccuracy && transcriberSigned

/-- Articles 206 and 207 require the judge to raise discovered defects. -/
def transferRequired (offenceJurisdiction defendantJurisdiction : Bool) : Bool :=
  !offenceJurisdiction || !defendantJurisdiction

def raiseDismissalGround (groundDiscovered : Bool) : Bool := groundDiscovered

/-- Article 206.1. Existing jurisdiction survives the defects enumerated here. -/
inductive AdjournmentDefect
  | failureToExercise | unmetRequirements | defendantAbsent
  deriving DecidableEq

def guaranteesOffenceJurisdiction (previous : Bool) (defect : AdjournmentDefect) : Bool :=
  previous && defect != .defendantAbsent

def guaranteesDefendantJurisdiction (previous : Bool) (defect : AdjournmentDefect) : Bool :=
  previous && defect == .defendantAbsent

/-- Article 208 may require an evidentiary decision before the offering party closes proof. -/
def decisionDueBeforeProofCloses (admissibilityObjection partyApplied : Bool) : Bool :=
  admissibilityObjection && partyApplied

/-- Article 209 permits conforming amendments with no substitution or resulting injustice. -/
def conformingAmendmentRequired (prosecutorApplied differentFromEvidence noInjustice
    substitutesDefendant substitutesOffence : Bool) : Bool :=
  prosecutorApplied && differentFromEvidence && noInjustice &&
    !substitutesDefendant && !substitutesOffence

/-- Article 210 concerns availability of the motion, independent of its disposition. -/
def maySeekAcquittal (prosecutionClosed essentialElementEntirelyUnsupported : Bool) : Bool :=
  prosecutionClosed && essentialElementEntirelyUnsupported

/-- Article 211 applies even after proof has closed. -/
def admitAdditionalProof (application newFact inadvertentlyOmitted noInjustice : Bool) : Bool :=
  application && (newFact || inadvertentlyOmitted) && noInjustice

/-- Article 212 requires the defendant to address the court second if no defence was made.
    That case is left to other applicable rules. -/
def requiredAddressOrder (defenceMade : Bool) : Option (Party × Party) :=
  if defenceMade then none else some (.prosecutor, .defendant)

inductive FitnessGround
  | trialBehaviour | testimony | physicianReport
  deriving DecidableEq

/-- Article 213 requires consent of the parties to rely on a qualified physician's report. -/
def adjournForFitnessDecision (ground : FitnessGround)
    (reasonableGrounds partiesConsent qualifiedPhysician : Bool) : Bool :=
  reasonableGrounds && (ground != .physicianReport || (partiesConsent && qualifiedPhysician))

/-- Article 214 permits the judge to require an examination before deciding fitness. -/
def examinationMayBeOrdered (fitnessDecisionPending : Bool) : Bool :=
  fitnessDecisionPending

/-- Article 215 permits one year of suspension after the required hearing and finding. -/
def suspensionMayBeOrdered (heardEvidence heardRepresentations foundUnfit : Bool) : Bool :=
  heardEvidence && heardRepresentations && foundUnfit

/-- Article 216. The suspension calendar is computed externally. -/
def reconsiderationMayProceed (partyApplied withinSuspensionYear adversePartyNotified : Bool) :
    Bool :=
  partyApplied && withinSuspensionYear && adversePartyNotified

inductive FitnessDisposition
  | fixContinuationDate | continueSuspension
  deriving DecidableEq

/-- Article 217. Apply after hearing the evidence and parties' representations. -/
def fitnessDisposition (foundFit : Bool) : FitnessDisposition :=
  if foundFit then .fixContinuationDate else .continueSuspension

/-- Article 218 treats elapsed time and successive prosecution as distinct bars. -/
def continuationBarred (moreThanOneYearElapsed : Bool) : Bool := moreThanOneYearElapsed

def furtherProsecutionBarred (suspendedAndNotContinued sameOffence sameFacts sameEvent : Bool) :
    Bool :=
  suspendedAndNotContinued && (sameOffence || sameFacts || sameEvent)

end QuebecLaw.PenalProcedure.TrialEvidenceAndFitness
