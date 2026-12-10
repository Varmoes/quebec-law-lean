namespace QuebecLaw.PensionStatutes.Schedules

inductive Chapter where
  | childcare
  | teacherCoverage
  | municipalRetirement
  | historicalSupplemental
  | supplemental

def exceptedSections : Chapter → List Nat
  | .childcare => [10]
  | .teacherCoverage => [33]
  | .municipalRetirement => [45, 46]
  | .historicalSupplemental => [16, 65]
  | .supplemental => [322]

/-- Each chapter record supplies its own predecessor edition and revised commencement. -/
def consolidationRepeals (verifiedScheduleApplies targetInPredecessorEdition
    revisedChapterCommenced : Prop) (chapter : Chapter) (target : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInPredecessorEdition ∧ revisedChapterCommenced ∧
    target ∉ exceptedSections chapter

inductive SupplementalUpdateUnit where
  | wholeSection (sectionNumber : Nat)
  | section244FirstParagraphSubparagraph7
  | section264FirstParagraphSubparagraph3

def inSupplementalUpdate : SupplementalUpdateUnit → Prop
  | .wholeSection sectionNumber => sectionNumber ∈ [34, 35, 89, 107, 108, 109, 110]
  | .section244FirstParagraphSubparagraph7 => True
  | .section264FirstParagraphSubparagraph3 => True

/-- Second R-15.1 repeal clause, tied to the September 1, 1990 update. -/
def supplementalUpdateRepeals (verifiedScheduleApplies targetInSeptember1990Edition
    september1990UpdateCommenced : Prop) (target : SupplementalUpdateUnit) : Prop :=
  verifiedScheduleApplies ∧ targetInSeptember1990Edition ∧ september1990UpdateCommenced ∧
    inSupplementalUpdate target

inductive TeacherServicePeriod where
  | beforeJuly1982
  | fromJuly1982

/-- P-32.1 Schedules I and II, in thousandths of a dollar per ten dollars
    of annual pension for applications received after June 30, 1983. -/
def teacherPremiumRate (period : TeacherServicePeriod) (age : Nat) : Option Nat :=
  if 70 ≤ age then
    let rates : Array Nat :=
      match period with
      | .beforeJuly1982 =>
        #[37508, 36563, 35091, 33878, 32686, 31457, 30417, 29159, 27915, 26684, 25467]
      | .fromJuly1982 =>
        #[45009, 43876, 42109, 40653, 39224, 37748, 36497, 34991, 33498, 32020, 30561]
    rates[age - 70]?
  else none

def teacherPremiumApplies (scheduleApplies applicationReceivedAfterJune1983 : Prop)
    (period : TeacherServicePeriod) (age rate : Nat) : Prop :=
  scheduleApplies ∧ applicationReceivedAfterJune1983 ∧ teacherPremiumRate period age = some rate

end QuebecLaw.PensionStatutes.Schedules
