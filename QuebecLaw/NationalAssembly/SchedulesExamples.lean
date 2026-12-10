import QuebecLaw.NationalAssembly.Schedules

namespace QuebecLaw.NationalAssembly.Schedules

example : ¬ memberOath True True True True True False := fun h => h.2.2.2.2.2

example : witnessOath True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ assemblyOriginalConsolidationRepeals True True True 144 :=
  fun h => h.2.2.2.1 rfl

example : assemblyJulyUpdateRepeals True True True (.paragraph 141 2) :=
  ⟨trivial, trivial, trivial, Or.inl ⟨rfl, rfl⟩⟩

example : ¬ assemblyJulyUpdateRepeals True True True (.paragraph 141 1) :=
  fun h => h.2.2.2.elim (fun p => (by decide : 1 ≠ 2) p.2)
    (fun p => (by decide : 141 ≠ 167) p.1)

example : assemblyMarchUpdateRepeals True True True 39 :=
  ⟨trivial, trivial, trivial, Or.inr rfl⟩

example : ¬ employmentConsolidationRepeals True True True 74 := fun h => h.2.2.2 rfl

example : ¬ executiveConsolidationRepeals True True False := fun h => h.2.2

example : ¬ legislatureConsolidationRepeals True False True := fun h => h.2.1

end QuebecLaw.NationalAssembly.Schedules
