import QuebecLaw.QuebecPensionPlan.BarbadosSchedules

namespace QuebecLaw.QuebecPensionPlan.BarbadosSchedules

private def verified : Context := ⟨fun _ _ => True⟩

example : temporaryAssignment verified True True False 24 :=
  ⟨trivial, trivial, trivial, Or.inl (by decide)⟩

example : ¬ temporaryAssignment verified True True False 25 := by
  rintro ⟨_, _, _, h | h⟩
  · exact (by decide : ¬ 25 ≤ 24) h
  · exact h

example : temporaryAssignment verified True True True 25 :=
  ⟨trivial, trivial, trivial, Or.inr trivial⟩

example : crewMemberLaw verified True false false :=
  ⟨trivial, trivial, rfl⟩

example : ¬ barbadosYearRecognizedInQuebec verified True True True True := by
  intro h
  exact h.2.2.2.2 trivial

example : governmentElectionTimeLimit verified true 10 2 16 :=
  ⟨trivial, by decide, by decide⟩

example : duplicateLiaisonForm verified True 2 :=
  ⟨trivial, trivial, rfl⟩

example : ¬ sameCommencement ⟨fun _ _ => False⟩ 100 100 := by
  intro h
  exact h.1

end QuebecLaw.QuebecPensionPlan.BarbadosSchedules
