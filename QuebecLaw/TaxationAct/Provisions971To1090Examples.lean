import QuebecLaw.TaxationAct.Provisions971To1090

namespace QuebecLaw.TaxationAct.Provisions971To1090

private def verified : Context := ⟨fun _ => True⟩

example : thinCapitalizationPositiveExcessRatio verified 200 100 (1 / 4) :=
  ⟨trivial, by decide, by decide, by decide⟩

example : negativeInsuranceTransitionDeduction verified True (-25) 25 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : homeWorkspaceDeductionGate verified True False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ homeWorkspaceDeductionGate verified True False True False := by
  rintro ⟨_, _, h | h⟩
  · exact h
  · exact h.2

example : shortYearInventoryPercentage verified 300 (100 - 9000 / 365) :=
  ⟨trivial, by decide, by decide⟩

example : ¬ shortYearInventoryPercentage verified 357 70 := by
  intro h
  exact (by decide : ¬ 357 < 357) h.2.1

example : emissionObligationDeductionCeiling verified 100 4 25 200 :=
  ⟨trivial, by decide⟩

example : ¬ emissionObligationDeductionCeiling ⟨fun _ => False⟩ 100 4 25 200 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions971To1090
