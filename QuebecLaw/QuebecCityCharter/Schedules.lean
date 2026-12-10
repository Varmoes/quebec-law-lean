namespace QuebecLaw.QuebecCityCharter.Schedules

/-- The later bilingual publisher inventory marks the Charter repealed. Historical application
    requires independent confirmation that the archived Charter version governs. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive ExcludedTerritory
  | hopitalGeneral | ancienneLorette | wendakeReserve

/-- Schedule A. Supply the statutory survey finding independently. -/
def withinCityTerritory (context : ArchivedContext) (withinSurveyedPerimeter : Prop)
    (excludedTerritory : Option ExcludedTerritory) : Prop :=
  context.applicableVersionVerified ∧ withinSurveyedPerimeter ∧ excludedTerritory = none

inductive Borough
  | one | two | three | four | five | six

/-- Schedule B, Part II. Part I provides the separate territorial definitions. -/
def boroughCouncillorAllocation (context : ArchivedContext) (borough : Borough)
    (seats : Nat) : Prop :=
  context.applicableVersionVerified ∧ seats = match borough with
    | .one => 5
    | .three => 4
    | .two | .four | .five | .six => 3

/-- Schedule C, s. 1. Required meeting and eligibility conditions for designating the chair. -/
def chairDesignationRequirements (context : ArchivedContext)
    (firstMeetingAfterGeneralElection clerkPresides candidateIsCouncilMember
      candidateIsMayor : Prop) : Prop :=
  context.applicableVersionVerified ∧ firstMeetingAfterGeneralElection ∧ clerkPresides ∧
    candidateIsCouncilMember ∧ ¬ candidateIsMayor

/-- Schedule C, s. 1. The mayor must have participated in the tie vote. -/
def mayorHasCastingVote (context : ArchivedContext) (voteTied mayorParticipated : Prop) : Prop :=
  context.applicableVersionVerified ∧ voteTied ∧ mayorParticipated

/-- Schedule C, s. 2. A designated vice-chair replaces the chair in these cases. -/
def viceChairReplacesChair (context : ArchivedContext)
    (councilMemberDesignatedByCouncil chairAbsent chairWishesToTakePart : Prop) : Prop :=
  context.applicableVersionVerified ∧ councilMemberDesignatedByCouncil ∧
    (chairAbsent ∨ chairWishesToTakePart)

def viceChairHasSamePrivilegesAndDuties (context : ArchivedContext)
    (actingAsCouncilChair : Prop) : Prop :=
  context.applicableVersionVerified ∧ actingAsCouncilChair

/-- Schedule C, s. 3. The city council must choose one of its members when both
    its chair and vice-chair are absent or unable to act. -/
def councilMustChoosePresidingMember (context : ArchivedContext)
    (chairAbsentOrUnable viceChairAbsentOrUnable : Prop) : Prop :=
  context.applicableVersionVerified ∧ chairAbsentOrUnable ∧ viceChairAbsentOrUnable

def clerkPresidesUntilSelection (context : ArchivedContext)
    (chairAbsentOrUnable viceChairAbsentOrUnable presidingMemberChosen : Prop) : Prop :=
  councilMustChoosePresidingMember context chairAbsentOrUnable viceChairAbsentOrUnable ∧
    ¬ presidingMemberChosen

/-- The first repeal clause concerns the April 1, 2001 version of Schedule II
    to S.Q. 2000, c. 56. -/
def originalPredecessorScheduleRepealed (charterCommenced : Prop) : Prop :=
  charterCommenced

/-- The second repeal clause concerns the April 1, 2002 version of that schedule. -/
def updatedPredecessorSectionRepealed (april2002UpdateCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  april2002UpdateCommenced ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨
      sectionNumber = 11 ∨ sectionNumber = 12 ∨
      (19 ≤ sectionNumber ∧ sectionNumber ≤ 36) ∨
      (42 ≤ sectionNumber ∧ sectionNumber ≤ 131) ∨ sectionNumber = 176)

end QuebecLaw.QuebecCityCharter.Schedules
