import QuebecLaw.TaxationAct.Provisions481To510

namespace QuebecLaw.TaxationAct.Provisions481To510

private def verified : Context := ⟨fun _ => True⟩

example : teacherExchangeDeduction verified True 30000 25000 :=
  ⟨trivial, trivial, rfl⟩

example : salaryDeferralDeduction verified 1000 225 100 175 500 :=
  ⟨trivial, rfl⟩

example : inventoryAtLossRestriction verified True 120 100 100 100 :=
  ⟨trivial, trivial, rfl, rfl⟩

example : ¬ nonResidentInventoryExit verified True True True 100 100 :=
  fun h => h.2.2.2.1 trivial

end QuebecLaw.TaxationAct.Provisions481To510
