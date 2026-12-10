namespace QuebecLaw.MunicipalTerritory.Schedules

inductive ArchiveEdition where
  | french | english
  deriving DecidableEq, Repr

/-- Schedule I item 3. Ineligibility under the adapted E-2.2 s. 67. -/
def wardenCandidacyBar
    (localCouncilCandidate declaredElectedWithinThirtyDaysInclusive : Prop) : Prop :=
  localCouncilCandidate ∨ declaredElectedWithinThirtyDaysInclusive

/-- Schedule I item 6. Protection for covered good-faith acts in office. -/
def electionOfficerProtectedAgainstPenalty
    (coveredOfficerOrEmployee actedInPerformanceOfDuties actedInGoodFaith : Prop) : Prop :=
  coveredOfficerOrEmployee ∧ actedInPerformanceOfDuties ∧ actedInGoodFaith

/-- Schedule I item 9. Preserve the English practicability qualification as printed. -/
def pollingSubdivisionSizeCompliant (edition : ArchiveEdition) (electors : Nat)
    (limitImpracticable : Prop) : Prop :=
  match edition with
  | .french => electors ≤ 500
  | .english => electors ≤ 500 ∨ limitImpracticable

def revisionPlaceNoticeTimely (daysBeforePolling : Nat) : Prop :=
  22 ≤ daysBeforePolling

/-- Schedule I item 14. Deadline for notifying each local returning officer. -/
def localReturningOfficerNoticeTimely (daysBeforePolling : Nat) : Prop :=
  44 ≤ daysBeforePolling

/-- Schedule I item 22. The two advance-poll list deadlines measured before polling day. -/
def advancePollListTransmissionsTimely (localToRegionalDays regionalToCandidatesDays : Nat) : Prop :=
  4 ≤ localToRegionalDays ∧ 3 ≤ regionalToCandidatesDays

inductive ReturningOfficerRole where
  | localMunicipality | regionalCountyMunicipality
  deriving DecidableEq, Repr

/-- Schedule I item 25. Other items separately use the same territorial allocation. -/
def pollingReturningOfficer (unorganizedTerritory : Bool) : ReturningOfficerRole :=
  if unorganizedTerritory then .regionalCountyMunicipality else .localMunicipality

inductive StatementMedium where
  | technological | paper
  deriving DecidableEq, Repr

/-- Schedule I item 26. Local-to-regional transmission after delivery of the ballot box. -/
def localReturningOfficerStatementMedium (technologicalTransmissionPossible : Bool) :
    StatementMedium :=
  if technologicalTransmissionPossible then .technological else .paper

/-- Schedule I item 26.1. A qualified declaration triggers resort to ballot-box statements. -/
def mustUseBallotBoxStatements
    (candidateOrConcernedElector swornWrittenDeclaration
      basisToBelieveReceivedStatementErroneousOrFraudulentAndDifferent
      resultsPotentiallyDifferent : Prop) : Prop :=
  candidateOrConcernedElector ∧ swornWrittenDeclaration ∧
    basisToBelieveReceivedStatementErroneousOrFraudulentAndDifferent ∧ resultsPotentiallyDifferent

def section249FirstParagraphDisapplied (transmittedTechnologically : Prop) : Prop :=
  transmittedTechnologically

/-- Schedule I item 30.1. Exercise of the mail-voting option depends on the regulation and resolution. -/
def unorganizedTerritoryMailVotingAvailable
    (section582_1RegulationInForce regionalResolutionInForce
      onUnorganizedTerritoryElectoralList nondomiciledCapacity requested : Prop) : Prop :=
  section582_1RegulationInForce ∧ regionalResolutionInForce ∧ onUnorganizedTerritoryElectoralList ∧
    nondomiciledCapacity ∧ requested

def simultaneousElectionSharedAdministration
    (sameOfficers sameDaysAndHours samePlaces : Prop) : Prop :=
  sameOfficers ∧ sameDaysAndHours ∧ samePlaces

def originalPredecessorVersionDate : Nat := 19890301

def updatedPredecessorVersionDate : Nat := 19970301

/-- First repeal clause, for a verified section in the 1989 predecessor version. -/
def originalPredecessorSectionRepealed (sectionNumber : Nat)
    (revisedChapterInForce : Prop) : Prop :=
  revisedChapterInForce ∧ sectionNumber ∉ ([264, 265, 290, 291] : List Nat)

/-- Second repeal clause, covering the 1997 version of predecessor s. 235. -/
def updatedPredecessorSection235Repealed (march1997UpdateInForce : Prop) : Prop :=
  march1997UpdateInForce

end QuebecLaw.MunicipalTerritory.Schedules
