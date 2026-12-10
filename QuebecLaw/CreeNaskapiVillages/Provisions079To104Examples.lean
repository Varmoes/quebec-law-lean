import QuebecLaw.CreeNaskapiVillages.Provisions079To104

namespace QuebecLaw.CreeNaskapiVillages.Provisions079To104

example : unclaimedVehicleWaitingDays true = 10 := rfl
example : unclaimedVehicleWaitingDays false = 60 := rfl
example : annualBudgetBaselineComplies True True 31 10 10 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩
example : defaultTaxInterestPercent = 5 := rfl
example : ¬ thirdPartyTaxSubrogationEffective True True True False := fun h => h.2.2.2
example : ¬ municipalExpropriationAvailable True True True True := fun h => h.2.2.2 trivial
example : municipalJudgmentAssessmentTrigger True True True := ⟨trivial, trivial, trivial⟩

end QuebecLaw.CreeNaskapiVillages.Provisions079To104
