import QuebecLaw.SupplementalPensions.Provisions576To687

namespace QuebecLaw.SupplementalPensions.Provisions576To687

private def applicable : Context := ⟨fun _ => True⟩

example : legacyBenefitValueFloorMet applicable True True 1000 950 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ municipalPhasedProvisionApplies applicable True True False := fun h => h.2.2.2

example : oldAgeSecurityReductionWithinCap applicable True True 100 3500 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ section121ValuationDatePermitted applicable 20091214 :=
  fun h => (by decide : ¬ 20091214 < 20091214) h.2

example : historicalDifferenceInstallment applicable True 20170630 100 130 10 :=
  ⟨trivial, by decide, by decide, trivial, by decide, by decide⟩

example : ¬ historicalDifferenceInstallment applicable True 20181231 100 130 10 :=
  fun h => (by decide : ¬ 20181231 < 20181231) h.2.2.1

example : newPlanEarlierEffectiveDatePermitted applicable True True True 20160101 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide⟩

example : ¬ grandfatheredEmployerShareExemption applicable True False 55 100 :=
  fun h => (by decide : ¬ 55 * 100 < 100 * 55) h.2.2.2

example : chapterX_2AppliesAfterExemption applicable True True 1000 1001 :=
  ⟨trivial, trivial, trivial, rfl⟩

end QuebecLaw.SupplementalPensions.Provisions576To687
