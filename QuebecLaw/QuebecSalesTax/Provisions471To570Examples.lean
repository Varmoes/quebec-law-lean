import QuebecLaw.QuebecSalesTax.Provisions471To570

namespace QuebecLaw.QuebecSalesTax.Provisions471To570

example : airAmbulanceZeroRatingGateway ⟨True⟩ True True False :=
  ⟨True.intro, True.intro, Or.inl True.intro⟩

example : ordinaryInputRefundAllocation ⟨True⟩ True 100 (1/4) 25 :=
  ⟨True.intro, True.intro, by decide, by decide, by decide⟩

example : unusedHomeDeemedConstructionCompletion ⟨True⟩ True False 12 10 10 :=
  ⟨True.intro, True.intro, id, rfl⟩

example : ¬ timelyActualSaleFollowingElection ⟨True⟩ True True 13 := by
  intro h
  exact (by decide : ¬ (13 : Std.Internal.Rat) ≤ 12) h.2.2.2

example : ¬ individualBuilderResidentialException ⟨False⟩ True True False False := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions471To570
