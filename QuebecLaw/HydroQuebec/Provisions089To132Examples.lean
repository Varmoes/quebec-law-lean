import QuebecLaw.HydroQuebec.Provisions089To132

namespace QuebecLaw.HydroQuebec.Provisions089To132

example : ¬ hydroQuebecSeveranceDisclosureComplies True False True :=
  fun facts => facts.2 True.intro

example : hydroQuebecHeritagePoolSupplyDutyComplies 165 True True :=
  ⟨True.intro, rfl, True.intro⟩

example : hydroQuebecHeritageShareRatioCore 25 100 25 100 True :=
  ⟨True.intro, by decide, by decide, rfl, rfl⟩

example : hydroQuebecHeritageSupplyInflationRateCore (-25) 0 True :=
  ⟨True.intro, by decide⟩

example : ¬ hydroQuebecReplacementInstrumentLegacyExceptionApplies 19781001 True True :=
  fun facts => Nat.lt_irrefl _ facts.2.1

example : ¬ hydroQuebecPreparatoryWorkNoticeTimely 29 True True True :=
  fun facts => (by decide : ¬ (30 ≤ 29)) facts.2.2.2

example : ¬ hydroQuebecControllingInterestAcquisitionRequiresAuthorization True True False :=
  fun facts => facts.1

end QuebecLaw.HydroQuebec.Provisions089To132
