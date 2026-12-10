import QuebecLaw.QuebecSalesTax.Provisions931To960

namespace QuebecLaw.QuebecSalesTax.Provisions931To960

private def verified : Context := ⟨fun _ => True⟩

example : ¬ reportingInstitution verified False True True 200000000 365 :=
  fun h => (by decide : ¬ 200000000 * 365 < 365 * 200000000) h.2.2.2.2

example : reducedCouponConsideration verified True False 75 5 70 :=
  ⟨trivial, trivial, id, by decide⟩

example : recipientRebateTaxDeemedCollected verified True True True 4 8 109975 (9975 / 2) :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide⟩

example : designatedBarterUnitConsiderationNil verified True True True 0 :=
  ⟨trivial, trivial, trivial, trivial, rfl⟩

example : ¬ miningException verified True True True True False False :=
  fun h => h.2.2.2.1 trivial trivial

end QuebecLaw.QuebecSalesTax.Provisions931To960
