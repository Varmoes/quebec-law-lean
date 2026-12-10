import QuebecLaw.Cooperatives.ConflictsCommitteesAndCorporateRecords

namespace QuebecLaw.Cooperatives.ConflictsCommitteesAndCorporateRecords

example : ¬ directorConflictDutyApplies True True := fun h => h.2 trivial
example : remainingDirectorsDeemedQuorum True True := ⟨trivial, trivial⟩
example : executiveCommitteeAuthorized True True 6 3 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩
example : ¬ solidarityCommitteeComposition True 2 5 :=
  fun h => (by decide : ¬ 3 * 2 ≤ 5) h.2
example : executiveOfficeFromChairRole false = .vicePresident := rfl
example : amendmentVotePasses 2 3 := ⟨by decide, by decide, by decide⟩
example : correctedDateControls 5 6 := by unfold correctedDateControls; decide
example : ¬ memberRegisterInspectionAvailable True True 4 := by
  intro h
  rcases h.2.2 with first | second
  · exact (by decide : ¬ 4 ≤ 3) first.2
  · exact (by decide : ¬ 5 ≤ 4) second.1

end QuebecLaw.Cooperatives.ConflictsCommitteesAndCorporateRecords
