import QuebecLaw.QuebecSalesTax.Provisions1501To1520

namespace QuebecLaw.QuebecSalesTax.Provisions1501To1520

private def verified : Context := ⟨fun _ => True⟩

example : remoteLocationAmount verified True True True 40000 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : mealsAndEntertainmentAddition verified True 80 40 100 30 6 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : compositeExpenseAdjustmentPeriod verified True False .month .fifthFollowingPeriod :=
  ⟨trivial, trivial, Or.inr ⟨id, rfl⟩⟩

example : historicalBuilderNetTaxAdjustment verified True 100 80 40 10 (-10) :=
  ⟨trivial, trivial, rfl⟩

example : ordinaryQuarterlyInstalment verified True True False 1200 300 40 40 :=
  ⟨trivial, trivial, trivial, id, by decide, by decide⟩

end QuebecLaw.QuebecSalesTax.Provisions1501To1520
