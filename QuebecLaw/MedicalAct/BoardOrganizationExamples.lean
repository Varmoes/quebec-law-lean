import QuebecLaw.MedicalAct.BoardOrganization

namespace QuebecLaw.MedicalAct.BoardOrganization

private def verified (number : Nat) (date : Nat := 20261031) : HistoricalContext :=
  ⟨date, fun s => s = number, fun _ => False⟩

example : regionalSeatAllocation (verified 6) .metropolis 4 :=
  ⟨⟨rfl, Or.inl (by decide)⟩, rfl⟩

example : ElectoralRegion.northeast.administrativeRegions = [1, 2, 9, 10, 11] :=
  rfl

example : electionNoticeWindow (verified 9) True True 45 :=
  ⟨⟨rfl, Or.inl (by decide)⟩, trivial, trivial, by decide, by decide⟩

example : ¬ electionNoticeWindow (verified 9) True True 44 :=
  fun h => (by decide : ¬ (45 ≤ (44 : Nat))) h.2.2.2.1

example : electronicCountingWitnesses (verified 49) True True 2 :=
  ⟨⟨rfl, Or.inl (by decide)⟩, trivial, trivial, by decide⟩

example : ¬ presidentialAbsoluteMajority (verified 62) 20 40 :=
  fun h => (by decide : ¬ (40 < 2 * (20 : Nat))) h.2.2

example : shortVacancyElection (verified 66) True 12 10 :=
  ⟨⟨rfl, Or.inl (by decide)⟩, by decide, trivial, by decide⟩

example : ¬ generalMeetingQuorum (verified 69 20261102) 60 := by
  intro h
  rcases h.1.2 with earlier | saved
  · exact (by decide : ¬ (20261102 < (20261102 : Nat))) earlier
  · exact saved

end QuebecLaw.MedicalAct.BoardOrganization
