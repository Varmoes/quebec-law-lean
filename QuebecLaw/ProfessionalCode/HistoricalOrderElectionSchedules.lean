import QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules

namespace QuebecLaw.ProfessionalCode.HistoricalOrderElectionSchedules

open QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules
  (ElectionOffice PollReturn oathParticulars translatorMailingInstructions)

inductive ElectionOrder where
  | practicalNurses
  | medicalTechnologists
  deriving DecidableEq, Repr

structure NominationParticulars where
  order : ElectionOrder
  office : ElectionOffice
  signedByCandidate : Prop
  nominatorsInGoodStanding : Prop
  candidateInGoodStanding : Prop
  candidateAndNominatorsPractisePrimarilyInRegion : Prop
  cvWidthCm : Nat
  cvHeightCm : Nat
  photoWidthMm : Nat
  photoHeightMm : Nat
  photoHasSignatureAndPermitNumber : Prop

/-- Selected particulars from the regional and presidential nomination forms. -/
def NominationParticulars.selectedRequirementsMet (nomination : NominationParticulars) : Prop :=
  nomination.signedByCandidate ∧ nomination.nominatorsInGoodStanding ∧
    nomination.cvWidthCm ≤ 22 ∧ nomination.cvHeightCm ≤ 28 ∧
    nomination.photoWidthMm ≤ 50 ∧ nomination.photoHeightMm ≤ 70 ∧
    (nomination.order = .practicalNurses →
      nomination.candidateInGoodStanding ∧ nomination.photoHasSignatureAndPermitNumber) ∧
    (match nomination.office with
      | .president => True
      | .regionalDirector _ => nomination.candidateAndNominatorsPractisePrimarilyInRegion)

/-- Medical technologist acknowledgments, instructions and ballots print
17:00. The practical nurse forms use a time field. Time is in minutes
after midnight. -/
def scheduledClosingTime (order : ElectionOrder) (announcedClosingTime : Nat) : Nat :=
  match order with
  | .practicalNurses => announcedClosingTime
  | .medicalTechnologists => 17 * 60

def noticeParticulars (closingDateSpecified countingDateAndTimeSpecified
    secretaryIdentified : Prop) : Prop :=
  closingDateSpecified ∧ countingDateAndTimeSpecified ∧ secretaryIdentified

/-- The instruction sheets use the same nested-envelope and sealing criteria
as the translator order form. -/
def mailingInstructions := translatorMailingInstructions

def ballotVoteLimit (office : ElectionOffice) (regionalSeats : Nat) : Nat :=
  match office with
  | .president => 1
  | .regionalDirector _ => regionalSeats

inductive ReplacementBallotGround where
  | damaged | marked | crossedOut | lost | notReceived
  deriving DecidableEq, Repr

def listedReplacementGround (order : ElectionOrder) : ReplacementBallotGround → Bool
  | .crossedOut => order == .practicalNurses
  | .damaged | .marked | .lost | .notReceived => true

def replacementBallotDeclarationConforms (order : ElectionOrder) (ground : ReplacementBallotGround)
    (memberInGoodStanding sworn receivedReplacementFromSecretary certifiedReplacement : Prop) :
    Prop :=
  listedReplacementGround order ground = true ∧ memberInGoodStanding ∧ sworn ∧
    receivedReplacementFromSecretary ∧ (order = .practicalNurses → certifiedReplacement)

def countingOathConforms (revealsVotingChoiceLearnedInCounting authorizedByLaw : Prop) : Prop :=
  revealsVotingChoiceLearnedInCounting → authorizedByLaw

def officeOathConforms := oathParticulars

def pollReturnConforms (poll : PollReturn) (electorsRecorded candidateTotalsRecorded
    signedBySecretary signedByScrutineers : Prop) : Prop :=
  poll.reportedTotal = poll.categoryTotal ∧ electorsRecorded ∧ candidateTotalsRecorded ∧
    signedBySecretary ∧ signedByScrutineers

end QuebecLaw.ProfessionalCode.HistoricalOrderElectionSchedules
