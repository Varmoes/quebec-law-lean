namespace QuebecLaw.ElectionAct1984.Schedules

/-- Schedule A. Selected commitments in the oath or solemn affirmation. -/
def oathCommitments (verifiedScheduleApplies loyaltyAndAllegiance honestImpartialAndJustService
    noProhibitedConsideration preservesConfidentialityUnlessAuthorized : Prop) : Prop :=
  verifiedScheduleApplies ∧ loyaltyAndAllegiance ∧ honestImpartialAndJustService ∧
    noProhibitedConsideration ∧ preservesConfidentialityUnlessAuthorized

/-- Schedule B. Selected days of the calendar without enumeration,
    expressed as days before polling day. -/
def calendarWithoutEnumeration (verifiedScheduleApplies : Prop)
    (daysBeforePollWrit recommendations appointments thirdRevisorAppointment : Nat) : Prop :=
  verifiedScheduleApplies ∧ 36 ≤ daysBeforePollWrit ∧ daysBeforePollWrit ≤ 42 ∧
    recommendations = 28 ∧ appointments = 27 ∧ thirdRevisorAppointment = 24

/-- Schedule C. Selected days of the calendar with enumeration. -/
def calendarWithEnumeration (verifiedScheduleApplies : Prop)
    (daysBeforePollWrit enumeratorAppointments enumerationBegins electoralListsDelivered : Nat) :
    Prop :=
  verifiedScheduleApplies ∧ 47 ≤ daysBeforePollWrit ∧ daysBeforePollWrit ≤ 53 ∧
    enumeratorAppointments = 40 ∧ enumerationBegins = 35 ∧ electoralListsDelivered = 30

/-- Schedule D, section 185. Selected contents of the proclamation. -/
def pollProclamation (verifiedScheduleApplies identifiesDivision declaresPollNecessary
    givesCandidateAndRepresentativeDetails signedByReturningOfficer : Prop) : Prop :=
  verifiedScheduleApplies ∧ identifiesDivision ∧ declaresPollNecessary ∧
    givesCandidateAndRepresentativeDetails ∧ signedByReturningOfficer

/-- Schedule E. The inmate specimen provides fields for the chosen candidate
    and political affiliation on the obverse. -/
def inmateBallotSpecimen (verifiedScheduleApplies candidateNameField affiliationField
    reverseShowsDivisionAndInitialsField : Prop) : Prop :=
  verifiedScheduleApplies ∧ candidateNameField ∧ affiliationField ∧
    reverseShowsDivisionAndInitialsField

/-- Schedule F. The standard specimen lists candidate names and affiliations. -/
def standardBallotSpecimen (verifiedScheduleApplies listedCandidates listedAffiliations
    reverseShowsDivisionAndInitialsField : Prop) : Prop :=
  verifiedScheduleApplies ∧ listedCandidates ∧ listedAffiliations ∧
    reverseShowsDivisionAndInitialsField

/-- Schedule G. The form distinguishes candidate tallies and the spoiled,
    rejected and unused ballot fields. -/
def pollStatement (verifiedScheduleApplies identifiesDivisionAndSubdivision
    recordsBallotsReceivedAndCandidateTallies recordsSpoiledRejectedAndUnused
    recordsTotalsAndDeputyReturningOfficerCertification : Prop) : Prop :=
  verifiedScheduleApplies ∧ identifiesDivisionAndSubdivision ∧
    recordsBallotsReceivedAndCandidateTallies ∧ recordsSpoiledRejectedAndUnused ∧
    recordsTotalsAndDeputyReturningOfficerCertification

/-- Schedule H. The deputy returning officer's statement includes candidate
    votes and rejected ballots. -/
def votesStatement (verifiedScheduleApplies identifiesDivisionAndSubdivision
    recordsVotesByCandidate recordsRejectedBallots certifiedByDeputyReturningOfficer : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ identifiesDivisionAndSubdivision ∧ recordsVotesByCandidate ∧
    recordsRejectedBallots ∧ certifiedByDeputyReturningOfficer

/-- The consolidation schedule reaches S.Q. 1984, c. 51 as in force on
    September 1, 1985, subject to its two express exceptions. -/
def consolidationRepeals
    (verifiedScheduleApplies belongsToSeptember1985Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToSeptember1985Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 561 ∧ targetSection ≠ 563

end QuebecLaw.ElectionAct1984.Schedules
