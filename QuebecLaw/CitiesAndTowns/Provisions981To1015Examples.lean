import QuebecLaw.CitiesAndTowns.Provisions981To1015

namespace QuebecLaw.CitiesAndTowns.Provisions981To1015

example : ¬ chargeMunicipalDuesWithinAuthority True True False := fun h => h.2.1 trivial
example : ¬ collectionRollMayBeCompleted True False := fun h => h.2
example : ¬ movableTaxExecutionGate True False True True := fun h => h.2.1
example : ¬ movableTaxSaleSuspensionGate True True False := fun h => h.2.2
example : ¬ municipalTaxFinalAppealThreshold True 7000 := fun h => (by decide : ¬ 7000 < 7000) h.2
example : municipalTaxFinalAppealThreshold True 7001 := ⟨trivial, by decide⟩
example : secondBidderMayBeSubstituted True True True := ⟨trivial, trivial, trivial⟩
example : ¬ taxAuctionPublicationGate True 14 := fun h => (by decide : ¬ 15 ≤ 14) h.2
example : ¬ taxAuctionRegisteredMailNoticeRequired True True False := fun h => h.2.2
example : ¬ postAdjudicationNoticesTimely True True 11 := fun h => (by decide : ¬ 11 ≤ 10) h.2.2
example : ¬ purchaserBecomesAbsoluteOwner True True := fun h => h.2 trivial
example : taxSaleDeedFormCompliant True True True := ⟨trivial, trivial, trivial⟩
example : ¬ taxSaleRedemptionTimely True False := fun h => h.2

end QuebecLaw.CitiesAndTowns.Provisions981To1015
