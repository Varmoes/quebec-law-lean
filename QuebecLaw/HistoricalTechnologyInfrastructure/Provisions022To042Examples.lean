import QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042

namespace QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042Examples

open QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042

example : historicalScope True 20200901 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ historicalScope True 20220101 :=
  fun scope => (by decide : ¬ 20220101 < 20220101) scope.2.2

example : ¬ historicalScope True 20200831 :=
  fun scope => (by decide : ¬ 20200901 ≤ 20200831) scope.2.1

example : itqPredecessorAssetAndLiabilityAllocation True 20200901 True False True False True :=
  ⟨⟨True.intro, by decide, by decide⟩, fun _ => ⟨id, fun _ => True.intro⟩⟩

example : ¬ itqEmployeeTransferDuty True 20200901 True True True 20200831 False :=
  fun duty => duty.2 ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ itqPredecessorReferenceSubstitutionGate True 20200901 True False False :=
  fun reference => reference.2.2.1

end QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042Examples
