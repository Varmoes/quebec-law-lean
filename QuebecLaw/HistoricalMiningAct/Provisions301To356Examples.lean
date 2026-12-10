import QuebecLaw.HistoricalMiningAct.Provisions301To356

namespace QuebecLaw.HistoricalMiningAct.Provisions301To356

example : ¬ newQuebecMineralExplorationPermitLimitsSatisfied ⟨False⟩ 100 5 60 := by
  simp [newQuebecMineralExplorationPermitLimitsSatisfied]

example : ordinaryExplorationPermitLeaseAreaWithinCap ⟨True⟩ 10 100 := by
  simp [ordinaryExplorationPermitLeaseAreaWithinCap]

example : ¬ miningConcessionWithinHistoricalJudicialScope ⟨True⟩ True := by
  simp [miningConcessionWithinHistoricalJudicialScope]

example : miningInspectorQualificationsSatisfied ⟨True⟩ True 5 := by
  simp [miningInspectorQualificationsSatisfied]

end QuebecLaw.HistoricalMiningAct.Provisions301To356
