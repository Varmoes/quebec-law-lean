import QuebecLaw.PublicContracting.ConstructionContractSchedules

namespace QuebecLaw.PublicContracting.ConstructionContractSchedules

example : tenderBondAmount 100 120 10 10 True True True True False :=
  ⟨True.intro, True.intro, True.intro, Or.inl True.intro, rfl⟩

example : ¬ tenderBondAmount 100 120 10 10 False True True True False :=
  fun facts => facts.1

example : performanceBondWorkDeadline 40 55 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, rfl⟩

example : ¬ labourMaterialsServicesBondProceedingsPeriodsElapsed 31 89 True :=
  fun facts => (by decide : ¬ (90 ≤ 89)) facts.2.2

example : labourMaterialsServicesBondHoldbackRequestTimely 120 True True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, True.intro⟩

example : ¬ constructionChangeExpenseRecognized .applicableTaxesAndDuties
    True True True True True True True False :=
  fun facts => facts.2.2.2.2.2 ⟨True.intro, True.intro⟩

end QuebecLaw.PublicContracting.ConstructionContractSchedules
