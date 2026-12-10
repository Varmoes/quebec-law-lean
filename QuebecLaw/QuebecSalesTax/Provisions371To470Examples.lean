import QuebecLaw.QuebecSalesTax.Provisions371To470

namespace QuebecLaw.QuebecSalesTax.Provisions371To470

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : charityDirectCostSaleExemptWithoutTax applicable True True False True False 100 100 :=
  ⟨trivial, trivial, trivial, not_false, trivial, by decide, not_false⟩

example : publicSectorVolunteerSaleExempt applicable True True False True False False 500 :=
  ⟨trivial, trivial, trivial, not_false, trivial, not_false, not_false, by decide⟩

example : ¬ publicSectorVolunteerSaleExempt applicable True True False True False False 501 :=
  fun h => (by decide : ¬ 501 ≤ 500) h.2.2.2.2.2.2.2

example : ¬ publicTransitSupplyExempt applicable True True := fun h => h.2.2 trivial

example : ¬ financialServiceExempt applicable True True := fun h => h.2.2 trivial

example : distributionCentreCertificateInvoiceThreshold applicable True True 100000 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ nonresidentContainerServiceZeroRated applicable True True True True 610 13999999 :=
  fun h => (by decide : ¬ 14000000 ≤ 13999999) h.2.2.2.2.2.2

example : declaredCommoditySupplyZeroRated applicable True True True False True :=
  ⟨trivial, trivial, trivial, trivial, Or.inr trivial⟩

example : ¬ nonresidentCustodialSupplyZeroRated inapplicable True True True := fun h => h.1

end QuebecLaw.QuebecSalesTax.Provisions371To470
