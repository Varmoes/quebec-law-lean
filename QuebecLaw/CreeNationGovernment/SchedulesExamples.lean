import QuebecLaw.CreeNationGovernment.Schedules

namespace QuebecLaw.CreeNationGovernment.Schedules

example : paragraph1Debt .quebecFabrique True True := ⟨trivial, trivial⟩

example : ¬ paragraph5TransportEquipmentFinancing True True True True False := fun h => h.2.2.2.2

example : paragraph6EarningsTest [15, 15, 15, 15, 40] 10 := by
  unfold paragraph6EarningsTest
  decide

example : ¬ paragraph6EarningsTest [14, 14, 14, 28, 30] 10 := by
  unfold paragraph6EarningsTest
  decide

example : paragraph13MortgageDebt True False True 80 100 :=
  ⟨trivial, .inr ⟨trivial, by unfold percentCap; decide⟩⟩

example : paragraph15CommonShareCeiling 50 100 := by
  unfold paragraph15CommonShareCeiling percentCap
  decide

example : ¬ paragraph16IncomePropertyCeiling 11 100 := by
  unfold paragraph16IncomePropertyCeiling percentCap
  decide

example : paragraph17DefaultedDebtBar True True False True := ⟨trivial, trivial, .inr trivial⟩

example : ¬ paragraph19OtherInvestment True True 7 2 100 :=
  fun h => (by decide : ¬ 100 * 2 ≤ 1 * 100) (h.2.2 trivial)

example : repealTriggered True := trivial

example : repealedChapterVersionDate = 19790601 := rfl

end QuebecLaw.CreeNationGovernment.Schedules
