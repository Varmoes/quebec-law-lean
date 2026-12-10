import QuebecLaw.LongueuilCharter.Schedules

namespace QuebecLaw.LongueuilCharter.Schedules

example : includedInTerritorialDescription ⟨True⟩ .successorOfQuebecCadastreLot True :=
  ⟨trivial, trivial⟩

example : greenfieldParkTerritory ⟨True⟩ True := ⟨trivial, trivial⟩

example : boroughCouncillorAllocation ⟨True⟩ .saintHubert 7 := ⟨trivial, rfl⟩

example : ¬ boroughCouncillorAllocation ⟨False⟩ .saintHubert 7 := fun h => h.1

example : chairElectionRequirements ⟨True⟩ True True True False 12 18 :=
  ⟨trivial, trivial, trivial, trivial, id, by decide, by decide, by decide⟩

example : viceChairActsAsChair ⟨True⟩ True False True := ⟨trivial, trivial, Or.inr trivial⟩

example : executiveMayMakeTransferRules ⟨True⟩ True False False 100000 :=
  ⟨trivial, Or.inl ⟨trivial, id, by decide⟩⟩

example : executiveMayDisposeOfProperty ⟨True⟩ True 10000 := ⟨trivial, trivial, by decide⟩

example : disposalReportTimely ⟨True⟩ 30 := ⟨trivial, by decide⟩

example : budgetAndCapitalProgramSubmissionTimely ⟨True⟩ True True :=
  ⟨trivial, trivial, trivial⟩

example : originalPredecessorScheduleRepealed True := trivial

example : updatedPredecessorSectionRepealed True 135 :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))⟩

example : ¬ updatedPredecessorSectionRepealed False 135 := fun h => h.1

end QuebecLaw.LongueuilCharter.Schedules
