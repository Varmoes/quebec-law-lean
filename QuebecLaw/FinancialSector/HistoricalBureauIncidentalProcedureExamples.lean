import QuebecLaw.FinancialSector.HistoricalBureauIncidentalProcedure

namespace QuebecLaw.FinancialSector.HistoricalBureauIncidentalProcedure

example : ¬ historicalApplies 20230331 True :=
  fun h => (by decide : ¬ 20230331 < 20230331) h.2.1
example : ¬ historicalApplies 20041124 True :=
  fun h => (by decide : ¬ 20041125 ≤ 20041124) h.1
example : historicalApplies 20041125 True := ⟨by decide, by decide, trivial⟩
example : ¬ reviewRecordCompliant 31 True True True True True :=
  fun h => (by decide : ¬ 31 ≤ 30) h.1
example : hearingDateMayBeSet True False True 1 := ⟨trivial, Or.inr (Or.inl trivial)⟩
example : ¬ hearingDateMayBeSet True False False 1 := by
  intro h
  rcases h.2 with impossible | impossible | short
  · exact impossible
  · exact impossible
  · exact (by decide : ¬ 2 ≤ 1) short
example : secretaryCommunicatesDirectlyWithAdvocate False True := Or.inr trivial
example : addedPartyFilingDate true (some 1) = some 1 := rfl
example : discontinuanceCompliant True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ oralInterventionAuthorized True False True True := fun h => h.2.1
example : ¬ partyRecusalRequestPermitted False True True := And.left

end QuebecLaw.FinancialSector.HistoricalBureauIncidentalProcedure
