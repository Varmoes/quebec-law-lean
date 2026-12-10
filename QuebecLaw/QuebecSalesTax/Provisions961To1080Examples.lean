import QuebecLaw.QuebecSalesTax.Provisions961To1080

namespace QuebecLaw.QuebecSalesTax.Provisions961To1080

example : nonBasicCustomerGoodsFraction ⟨True⟩ 20 80 (1/5) :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ totalCustomerGoodsFraction ⟨True⟩ 0 0 0 := by
  intro h
  exact (by decide : ¬ (0 : Std.Internal.Rat) < 0 + 0) h.2.1

example : shippingAuthorizationExpiry ⟨True⟩ 10 20 10 :=
  ⟨True.intro, rfl⟩

example : restaurantNoncompliancePenalty ⟨True⟩ 2 300 :=
  ⟨True.intro, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩

example : ¬ newRestaurantHigherFineRange ⟨True⟩ True 2499 := by
  intro h
  exact (by decide : ¬ 2500 ≤ 2499) h.2.2.1

example : canadianInterprovincialRebateGateway ⟨True⟩ True True True True 30 :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide⟩

end QuebecLaw.QuebecSalesTax.Provisions961To1080
