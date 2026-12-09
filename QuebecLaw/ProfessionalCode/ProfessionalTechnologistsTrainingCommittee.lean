namespace QuebecLaw.ProfessionalCode.ProfessionalTechnologistsTrainingCommittee

/-- Section 1 requires establishing a training committee within the Order. -/
def establishmentSatisfied (committeeEstablishedWithinOrder : Prop) : Prop :=
  committeeEstablishedWithinOrder

/-- Section 2 concerns the acquisition of the skills needed for practice. -/
inductive TrainingMatter where
  | qualifyingProgramObjectives
  | regulatedIssuanceConditionObjectives
  | regulatedEquivalencyStandards
  deriving DecidableEq

def advisoryMandate (respectsRespectiveJurisdictions : Prop)
    (considers : TrainingMatter → Prop) : Prop :=
  respectsRespectiveJurisdictions ∧ ∀ matter, considers matter

/-- Section 3 distributes ordinary appointments across three authorities. -/
def compositionValid (federation minister board : Nat)
    (boardAppointeesAreOrderMembers chairSelectedByCommitteeFromBoardAppointees : Prop) : Prop :=
  federation = 2 ∧ minister = 1 ∧ board = 2 ∧
    boardAppointeesAreOrderMembers ∧ chairSelectedByCommitteeFromBoardAppointees

/-- Sections 4 and 13 give the normal term and the designated first-committee exception. -/
def appointmentTermYears (designatedTwoYearFirstCommitteeSeat : Bool) : Nat :=
  if designatedTwoYearFirstCommitteeSeat then 2 else 3

def remainsInOffice (reappointed replaced : Prop) : Prop :=
  ¬ reappointed ∧ ¬ replaced

/-- Section 5 covers annual review, reporting when appropriate, and opinions. -/
def reviewObligationsSatisfied (annualReview reportAppropriate reportToBoard
    opinionOnObjectivesAndStandards opinionOnImprovement opinionsIncludeAllViews
    reportIncludesAllViews : Prop) : Prop :=
  annualReview ∧ (reportAppropriate → reportToBoard) ∧
    opinionOnObjectivesAndStandards ∧ opinionOnImprovement ∧ opinionsIncludeAllViews ∧
    (reportToBoard → reportIncludesAllViews)

/-- Section 6 requires efforts to obtain relevant information. -/
def informationEffortSatisfied (effortMadeWithAppointingOrConcernedSources : Prop) : Prop :=
  effortMadeWithAppointingOrConcernedSources

/-- Section 7 requires the chair to convene on request of at least three members. -/
def mustConveneOnRequest (requestingMembers : Nat) : Prop :=
  3 ≤ requestingMembers

/-- Section 8 requires at least two annual meetings. -/
def meetsAnnualMinimum (meetingsHeld : Nat) : Prop :=
  2 ≤ meetingsHeld

/-- Section 9 requires all three appointing authorities represented for quorum. -/
def quorumMet (boardPresent federationPresent ministerPresent : Nat) : Prop :=
  1 ≤ boardPresent ∧ 1 ≤ federationPresent ∧ 1 ≤ ministerPresent

/-- Section 10 concerns preparation and preservation of committee records. -/
def secretariatDutiesSatisfied (orderProvidesSupport secretaryDesignated
    recordsPrepared recordsPreserved : Prop) : Prop :=
  orderProvidesSupport ∧ secretaryDesignated ∧ recordsPrepared ∧ recordsPreserved

/-- Section 11 requires sending the opinion and any report to the named recipients. -/
inductive Recipient where
  | federation
  | minister
  | office
  deriving DecidableEq

def transmissionSatisfied (reportExists : Prop)
    (opinionSent reportSent : Recipient → Prop) : Prop :=
  ∀ recipient, opinionSent recipient ∧ (reportExists → reportSent recipient)

/-- Section 12 requires the conclusions in the Order’s annual report. -/
def annualReportContentsSatisfied
    (reportExists reportConclusionsIncluded opinionConclusionsIncluded : Prop) : Prop :=
  opinionConclusionsIncluded ∧ (reportExists → reportConclusionsIncluded)

/-- Section 13 prescribes two exceptional first-committee appointments.
    Supply first-committee status under the applicable cutoff. -/
def firstCommitteeExceptionApplies (verifiedFirstCommitteeAfterApplicableCutoff : Prop)
    (designatedBoardSeats designatedFederationSeats : Nat) : Prop :=
  verifiedFirstCommitteeAfterApplicableCutoff ∧ designatedBoardSeats = 1 ∧ designatedFederationSeats = 1

end QuebecLaw.ProfessionalCode.ProfessionalTechnologistsTrainingCommittee
