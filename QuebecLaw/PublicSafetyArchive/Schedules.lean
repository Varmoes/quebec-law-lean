namespace QuebecLaw.PublicSafetyArchive

/-- Fire Safety Act repeal schedule. The version is 2000, c. 20 as in force on
    April 1, 2001, with section 186 preserved. -/
def fireSafetyConsolidationRepeals
    (verifiedScheduleApplies provisionInNamedEdition revisedChapterInForce : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ revisedChapterInForce ∧ sectionNumber ≠ 186

/-- The C-8.2.1 archive preserves the S-2.3 repeal schedule with two snapshots. -/
inductive CivilProtectionSnapshot
  | april2002 | april2003

def civilProtectionRepealLists (snapshot : CivilProtectionSnapshot) (sectionNumber : Nat) : Prop :=
  match snapshot with
  | .april2002 => sectionNumber ≠ 196
  | .april2003 => sectionNumber = 145 ∨ sectionNumber = 191

def civilProtectionConsolidationRepeals
    (verifiedScheduleApplies provisionInNamedEdition consolidationOrUpdateInForce : Prop)
    (snapshot : CivilProtectionSnapshot) (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ consolidationOrUpdateInForce ∧
    civilProtectionRepealLists snapshot sectionNumber

/-- P-38.1 repeal schedule for 1979, c. 64 as in force November 1, 1980. -/
def disasterProtectionConsolidationRepeals
    (verifiedScheduleApplies provisionInNamedEdition revisedChapterInForce : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ revisedChapterInForce ∧ sectionNumber ≠ 60

end QuebecLaw.PublicSafetyArchive
