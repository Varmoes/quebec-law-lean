namespace QuebecLaw.LevisCharter.Schedules

/-- Schedule A, under section 3. The archived survey and its applicability are external findings. -/
def withinCityTerritory (archivedVersionApplies withinStatutoryPerimeter : Prop) : Prop :=
  archivedVersionApplies ∧ withinStatutoryPerimeter

inductive Borough
  | desjardins
  | chutesDeLaChaudiereEst
  | chutesDeLaChaudiereOuest

/-- Schedule B, Part II. Part I provides the territorial limits. -/
def boroughCouncillorAllocation (archivedVersionApplies : Prop) (borough : Borough)
    (seats : Nat) : Prop :=
  archivedVersionApplies ∧ seats = match borough with
    | .desjardins => 6
    | .chutesDeLaChaudiereEst => 5
    | .chutesDeLaChaudiereOuest => 4

inductive ContinuedAct
  | villeDeLevis1994
  | villeDeSaintRomuald1994

/-- Schedule C, section 1. Both listed Acts apply across the whole city in the archived regime. -/
def continuedActApplies (_act : ContinuedAct)
    (archivedVersionApplies locationWithinCity : Prop) : Prop :=
  archivedVersionApplies ∧ locationWithinCity

/-- Schedule C, section 2. Schedule C prevails in a conflict with the Charter. -/
def schedulePrevails (archivedVersionApplies conflictWithCharter : Prop) : Prop :=
  archivedVersionApplies ∧ conflictWithCharter

/-- Schedule C, section 3. Specific wording alone cannot restrict a similar applicable rule. -/
def restrictionBySpecificityAloneBarred (archivedVersionApplies
    ruleInScheduleOrContinuedBySchedule otherRuleApplies rulesSimilar
    scheduleRuleMoreSpecific : Prop) : Prop :=
  archivedVersionApplies ∧ ruleInScheduleOrContinuedBySchedule ∧ otherRuleApplies ∧
    rulesSimilar ∧ scheduleRuleMoreSpecific

/-- Repeal of the April 1, 2001 version of Schedule V to S.Q. 2000, c. 56. -/
def predecessorScheduleRepealed (chapterCommenced : Prop) : Prop :=
  chapterCommenced

/-- Repeal of specified sections of the April 1, 2002 version of that schedule. -/
def predecessorSectionRepealed (chapterUpdateCommenced : Prop) (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨ sectionNumber = 11 ∨
      sectionNumber = 12 ∨ (19 ≤ sectionNumber ∧ sectionNumber ≤ 34) ∨
      (40 ≤ sectionNumber ∧ sectionNumber ≤ 102) ∨ sectionNumber = 148)

end QuebecLaw.LevisCharter.Schedules
