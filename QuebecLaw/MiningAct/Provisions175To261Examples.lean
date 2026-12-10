import QuebecLaw.MiningAct.Provisions175To261

namespace QuebecLaw.MiningAct.Provisions175To261

example : ¬ miningFormerTitleExplorationPriorityApplies 31 True True True True :=
  fun facts => (by decide : ¬ (31 ≤ 30)) facts.2.1

example : miningLeaseOrConcessionTransferVoid True False False True :=
  ⟨True.intro, True.intro, fun h => h, fun h => h⟩

example : ¬ miningLeaseOrConcessionTransferVoid True False True True :=
  fun facts => facts.2.2.2 True.intro

example : ¬ forestRoadExtractionBarredOnThirdPartyLease True True False :=
  fun facts => facts.1

example : ¬ surfaceMiningPublicConsultationRequired True True True True :=
  fun facts => facts.2.2.2 True.intro

example : exclusiveNonpeatPerimeterComplies 100 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ exclusiveSurfaceMiningCanReplaceNonexclusiveLeases 89 True True True True :=
  fun facts => (by decide : ¬ (90 ≤ 89)) facts.2.2.2.2

end QuebecLaw.MiningAct.Provisions175To261
