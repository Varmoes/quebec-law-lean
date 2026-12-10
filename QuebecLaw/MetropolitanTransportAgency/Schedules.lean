namespace QuebecLaw.MetropolitanTransportAgency.Schedules

/-- Schedule B. Proof of eligibility requires the statutory identity card. -/
def reducedFareApplies (fareTableApplies identityCardPresented isStudent : Prop)
    (ageYears : Nat) : Prop :=
  fareTableApplies ∧ identityCardPresented ∧
    (65 ≤ ageYears ∨ (isStudent ∧ ageYears < 18))

/-- Schedule B. The integrated metro and bus pass rate table is dated February 1, 1996.
    The service includes the STCUM, STL and STRSM buses. Amounts are in cents. -/
def integratedMetroBusMonthlyPassCents (qualifiesForReducedFare : Bool) : Nat :=
  if qualifiesForReducedFare then 4000 else 7300

/-- The March 1996 version of S.Q. 1995, c. 65 has these schedule exceptions. -/
def march1996Exception (sectionNumber : Nat) : Prop :=
  (125 ≤ sectionNumber ∧ sectionNumber ≤ 133) ∨
    (135 ≤ sectionNumber ∧ sectionNumber ≤ 140) ∨
    (145 ≤ sectionNumber ∧ sectionNumber ≤ 150) ∨ sectionNumber = 174

def march1996VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ ¬ march1996Exception sectionNumber

/-- The March 1997 revision repeals only the two listed ranges in that version. -/
def march1997VersionRepealed (revisedChapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterUpdateCommenced ∧ sectionInVersion ∧
    ((125 ≤ sectionNumber ∧ sectionNumber ≤ 133) ∨
      (135 ≤ sectionNumber ∧ sectionNumber ≤ 140))

end QuebecLaw.MetropolitanTransportAgency.Schedules
