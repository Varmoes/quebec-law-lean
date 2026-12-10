import QuebecLaw.EnergyBoard.Provisions093To138

namespace QuebecLaw.EnergyBoard.Provisions093To138

example : ¬ energyBoardGasApplicationHearingNoticeComplies 29 True True True True :=
  fun facts => (by decide : ¬ (30 ≤ 29)) facts.2.2.2.2

example : exclusiveGasSupplyPlanSubmissionCore 10 1000 100 True True True :=
  ⟨True.intro, rfl, True.intro, True.intro, by decide⟩

example : ¬ exclusiveGasSupplyPlanSubmissionCore 10 1000 101 True True True :=
  fun facts => (by decide : ¬ (10 * 101 ≤ 1000)) facts.2.2.2.2

example : powerDistributionRequestMeetsDefaultMinisterialGateThreshold 50 true True :=
  ⟨True.intro, by decide⟩

example : ¬ powerDistributionRequestMeetsDefaultMinisterialGateThreshold 4999 false True :=
  fun facts => (by decide : ¬ (5000 ≤ 4999)) facts.2

example : ¬ exclusiveGasDistributionModificationOrRevocationAvailable True True False :=
  fun facts => facts.1

example : renewableAlternativeGasMinisterialOrderPublicationComplies True True True :=
  ⟨True.intro, fun _ => True.intro⟩

end QuebecLaw.EnergyBoard.Provisions093To138
