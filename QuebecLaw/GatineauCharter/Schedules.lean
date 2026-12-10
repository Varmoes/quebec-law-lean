namespace QuebecLaw.GatineauCharter.Schedules

/-- Schedule A, under section 3. The archived survey and its applicability are external findings. -/
def withinCityTerritory (archivedVersionApplies withinStatutoryPerimeter : Prop) : Prop :=
  archivedVersionApplies ∧ withinStatutoryPerimeter

/-- Schedule B, section 2. The authority excludes executive committee matters. -/
def actingMayorHasAuthority (archivedVersionApplies councillorElected withinTerm
    mayorAbsentFromCity mayorUnableToAct executiveCommitteeMatter : Prop) : Prop :=
  archivedVersionApplies ∧ councillorElected ∧ withinTerm ∧
    (mayorAbsentFromCity ∨ mayorUnableToAct) ∧ ¬ executiveCommitteeMatter

/-- Schedule B, section 3. Party rankings are supplied separately. -/
def governingPartyLeader (archivedVersionApplies councillorDesignated highestSeatCount : Prop) :
    Prop :=
  archivedVersionApplies ∧ councillorDesignated ∧ highestSeatCount

/-- Schedule B, section 3. The general election vote ranking resolves a tie for second place. -/
def oppositionLeader (archivedVersionApplies councillorDesignated partySecondInSeats
    secondPlaceTied highestVotesAmongTiedParties : Prop) : Prop :=
  archivedVersionApplies ∧ councillorDesignated ∧ partySecondInSeats ∧
    (secondPlaceTied → highestVotesAmongTiedParties)

/-- Repeal of the April 1, 2001 version of Schedule IV to S.Q. 2000, c. 56. -/
def predecessorScheduleRepealed (chapterCommenced : Prop) : Prop :=
  chapterCommenced

/-- Repeal of specified sections of the April 1, 2002 version of that schedule. -/
def predecessorSectionRepealed (chapterUpdateCommenced : Prop) (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨
      (10 ≤ sectionNumber ∧ sectionNumber ≤ 77) ∨ (79 ≤ sectionNumber ∧ sectionNumber ≤ 90) ∨
      sectionNumber = 136 ∨ sectionNumber = 137)

end QuebecLaw.GatineauCharter.Schedules
