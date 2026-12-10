namespace QuebecLaw.HistoricalPublicBargaining.Schedules

/-- Schedule A, college teaching staff. Selected local bargaining matter:
    release for union activities other than national releases. -/
def collegeTeacherLocalUnionRelease
    (verifiedScheduleApplies collegeTeachingStaff unionRelease nationalRelease : Prop) : Prop :=
  verifiedScheduleApplies ∧ collegeTeachingStaff ∧ unionRelease ∧ ¬ nationalRelease

/-- Schedule A.1, social affairs sector. Selected matters in the historical list. -/
inductive SelectedSocialAffairsMatter where
  | probation
  | unitOrActivityCentre
  | positionOtherThanReserved

def socialAffairsLocalMatter (verifiedScheduleApplies socialAffairsSector : Prop)
    (_matter : SelectedSocialAffairsMatter) : Prop :=
  verifiedScheduleApplies ∧ socialAffairsSector

/-- Schedule B, Part II. Selected matter for college support staff arrangements. -/
def collegeSupportUnionSecurityArrangement
    (verifiedScheduleApplies collegeSupportStaff unionSecurityMatter : Prop) : Prop :=
  verifiedScheduleApplies ∧ collegeSupportStaff ∧ unionSecurityMatter

inductive SelectedGovernmentAgency where
  | revenuQuebec | antiCorruptionCommissioner | publicProcurementAuthority
  | centreDeLaFrancophonieDesAmeriques

/-- Schedule C. The type names only the selected historical agencies. -/
def selectedGovernmentAgencyListed
    (verifiedScheduleApplies : Prop) (_agency : SelectedGovernmentAgency) : Prop :=
  verifiedScheduleApplies

/-- The repeal schedule reaches S.Q. 1985, c. 12 as in force September 1, 1985
    with section 101 excepted. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInSeptember1985Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInSeptember1985Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 101

end QuebecLaw.HistoricalPublicBargaining.Schedules
