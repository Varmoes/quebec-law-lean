namespace QuebecLaw.LongueuilCharter.Schedules

/-- The later bilingual publisher inventory marks the Charter repealed. Supply
    verified applicability of the archived version to the event at issue. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive TerritorialFeature
  | namedParishCadastreLotOrPart
  | subdivisionOfNamedParishCadastre
  | quebecCadastreLotOn25April2005
  | successorOfQuebecCadastreLot
  | hydrographicEntity
  | topographicEntity
  | builtUpSiteOrPart
  deriving DecidableEq

/-- Schedule A. The perimeter finding comes from the statutory survey. -/
def includedInTerritorialDescription (context : ArchivedContext)
    (_feature : TerritorialFeature) (withinSurveyedPerimeter : Prop) : Prop :=
  context.applicableVersionVerified ∧ withinSurveyedPerimeter

inductive Borough
  | greenfieldPark
  | saintHubert
  | vieuxLongueuil
  deriving DecidableEq

/-- Schedule B, Part I. -/
def greenfieldParkTerritory (context : ArchivedContext)
    (inTerritoryOfFormerCity : Prop) : Prop :=
  context.applicableVersionVerified ∧ inTerritoryOfFormerCity

/-- Schedule B, Part II. -/
def boroughCouncillorAllocation (context : ArchivedContext) (borough : Borough)
    (seats : Nat) : Prop :=
  context.applicableVersionVerified ∧
    seats = match borough with
      | .greenfieldPark => 1
      | .saintHubert => 7
      | .vieuxLongueuil => 10

/-- Schedule C, s. 1. Council membership supplies the voting denominator. -/
def chairElectionRequirements (context : ArchivedContext)
    (firstMeetingAfterGeneralElection clerkPresides candidateIsCouncillor
      candidateIsMayor : Prop) (votesInFavour councilMembers : Nat) : Prop :=
  context.applicableVersionVerified ∧ firstMeetingAfterGeneralElection ∧ clerkPresides ∧
    candidateIsCouncillor ∧ ¬ candidateIsMayor ∧ 0 < councilMembers ∧
    votesInFavour ≤ councilMembers ∧ 2 * councilMembers ≤ 3 * votesInFavour

/-- Schedule C, s. 2. Substitution carries the chair's privileges and obligations. -/
def viceChairActsAsChair (context : ArchivedContext)
    (designatedCouncilMember chairAbsent chairWishesToDebate : Prop) : Prop :=
  context.applicableVersionVerified ∧ designatedCouncilMember ∧
    (chairAbsent ∨ chairWishesToDebate)

/-- Schedule C, s. 8. This is the power to make transfer rules. -/
def executiveMayMakeTransferRules (context : ArchivedContext)
    (alreadyVotedWithinBudgetItem boroughCouncilAdministersBudget
      transferFromContingencyFund : Prop) (amountDollars : Nat) : Prop :=
  context.applicableVersionVerified ∧
    ((alreadyVotedWithinBudgetItem ∧ ¬ boroughCouncilAdministersBudget ∧
      amountDollars ≤ 100000) ∨ transferFromContingencyFund)

/-- Schedule C, s. 10. The value is supplied by the director general's report. -/
def executiveMayDisposeOfProperty (context : ArchivedContext)
    (directorGeneralReportEstablishesValue : Prop) (valueDollars : Nat) : Prop :=
  context.applicableVersionVerified ∧ directorGeneralReportEstablishesValue ∧ valueDollars ≤ 10000

def disposalReportTimely (context : ArchivedContext) (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧ elapsedDays ≤ 30

/-- Schedule C, s. 12. The input locates the submission in the relevant calendar year. -/
def budgetAndCapitalProgramSubmissionTimely (context : ArchivedContext)
    (budgetAndThreeYearProgramSubmittedToCouncilForAdoption byDecember10 : Prop) : Prop :=
  context.applicableVersionVerified ∧ budgetAndThreeYearProgramSubmittedToCouncilForAdoption ∧
    byDecember10

/-- The first repeal clause concerns the April 1, 2001 version of Schedule III
    to S.Q. 2000, c. 56. -/
def originalPredecessorScheduleRepealed (charterCommenced : Prop) : Prop :=
  charterCommenced

/-- The second repeal clause concerns the April 1, 2002 version of that schedule. -/
def updatedPredecessorSectionRepealed (april2002UpdateCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  april2002UpdateCommenced ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨ sectionNumber = 10 ∨
      (12 ≤ sectionNumber ∧ sectionNumber ≤ 14) ∨ (21 ≤ sectionNumber ∧ sectionNumber ≤ 36) ∨
      (42 ≤ sectionNumber ∧ sectionNumber ≤ 88) ∨ sectionNumber = 135)

end QuebecLaw.LongueuilCharter.Schedules
