namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules

inductive FormOrder where
  | occupationalTherapists
  | translators
  deriving DecidableEq

inductive ElectionOffice where
  | president
  | regionalDirector (region : String)

/-- Schedules I and II request different connections between nominators and
the region. Consent and membership are recorded on both sets of forms. -/
structure NominationForm where
  order : FormOrder
  office : ElectionOffice
  memberNominators : Prop
  candidateConsents : Prop
  termRecorded : Prop
  nominatorsInGoodStanding : Prop
  nominatorsDomiciledInRegion : Prop
  nominatorsPractisePrincipallyInRegion : Prop

def NominationForm.selectedParticulars (form : NominationForm) : Prop :=
  form.memberNominators ∧ form.candidateConsents ∧
    match form.order, form.office with
    | .occupationalTherapists, .president => form.termRecorded ∧ form.nominatorsInGoodStanding
    | .occupationalTherapists, .regionalDirector _ =>
      form.termRecorded ∧ form.nominatorsInGoodStanding ∧ form.nominatorsDomiciledInRegion
    | .translators, .president => True
    | .translators, .regionalDirector _ => form.nominatorsPractisePrincipallyInRegion

/-- Schedule III records the nomination deadline for occupational therapists
and the poll closing and counting times for translators. -/
def receiptParticulars (order : FormOrder) (secretarySigned validityCertified termRecorded
    nominationDeadlineRecorded closingRecorded countingRecorded : Prop) : Prop :=
  secretarySigned ∧ match order with
    | .occupationalTherapists => validityCertified ∧ termRecorded ∧ nominationDeadlineRecorded
    | .translators => closingRecorded ∧ countingRecorded

/-- Selected mailing instructions from the Schedule IV forms. -/
def occupationalMailingInstructions (officeEnvelope electionEnvelope allSealed
    outerEnvelopeSigned innerEnvelopeUnmarked : Prop) : Prop :=
  officeEnvelope ∧ electionEnvelope ∧ allSealed ∧ outerEnvelopeSigned ∧ innerEnvelopeUnmarked

def translatorMailingInstructions (officeEnvelope electionEnvelope allSealed
    onlyBallotMaterialsEnclosed : Prop) : Prop :=
  officeEnvelope ∧ electionEnvelope ∧ allSealed ∧ onlyBallotMaterialsEnclosed

/-- Schedules V and VI print different ballot particulars. -/
def ballotParticulars (order : FormOrder) (office : ElectionOffice)
    (termRecorded namesAlphabetical secretaryIdentified yearRecorded closingRecorded
      sectorRecorded regionalVacanciesRecorded : Prop) : Prop :=
  match order, office with
  | .occupationalTherapists, .president => termRecorded ∧ namesAlphabetical ∧ secretaryIdentified
  | .occupationalTherapists, .regionalDirector _ =>
    termRecorded ∧ namesAlphabetical ∧ secretaryIdentified ∧ regionalVacanciesRecorded
  | .translators, .president => yearRecorded ∧ closingRecorded
  | .translators, .regionalDirector _ =>
    yearRecorded ∧ closingRecorded ∧ sectorRecorded ∧ regionalVacanciesRecorded

inductive ReplacementBallotGround where
  | damaged | marked | crossedOut | lost | notReceived
  deriving DecidableEq

/-- Schedule VII lists a crossed-out ballot on the occupational therapists'
form. The two forms record different replacement actions. -/
def replacementParticulars (order : FormOrder) (ground : ReplacementBallotGround)
    (member sworn inGoodStanding receivedReplacement requestedReplacement : Prop) : Prop :=
  member ∧ sworn ∧ match order with
    | .occupationalTherapists => inGoodStanding ∧ receivedReplacement
    | .translators => ground ≠ .crossedOut ∧ requestedReplacement

/-- Schedule VIII recites duties of office and discretion in counting. -/
def oathParticulars (honest impartial just receivesImproperConsiderationToFavorCandidate
    revealsVotingChoiceLearnedInCounting authorizedByLaw : Prop) : Prop :=
  honest ∧ impartial ∧ just ∧ ¬ receivesImproperConsiderationToFavorCandidate ∧
    (revealsVotingChoiceLearnedInCounting → authorizedByLaw)

structure PollReturn where
  validBallots : Nat
  rejectedBallots : Nat
  rejectedOuterEnvelopes : Nat
  rejectedInnerEnvelopes : Nat
  reportedTotal : Nat

def PollReturn.categoryTotal (poll : PollReturn) : Nat :=
  poll.validBallots + poll.rejectedBallots + poll.rejectedOuterEnvelopes + poll.rejectedInnerEnvelopes

/-- Schedule IX of the occupational therapists records an additional number
for members eligible to vote. -/
def returnParticulars (order : FormOrder) (poll : PollReturn) (eligibleMembers : Option Nat) : Prop :=
  poll.reportedTotal = poll.categoryTotal ∧
    (order = .occupationalTherapists → eligibleMembers.isSome = true)

end QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules
