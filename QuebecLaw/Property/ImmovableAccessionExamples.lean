import QuebecLaw.Property.ImmovableAccession

namespace QuebecLaw.Property

example : article956_paymentOwed 25 = 25 := rfl

example : ¬ article956_formerMaterialsOwnerMayRemove := id

example : article957_ownerAcquiresImprovementByAccession True .amenity := trivial

example : article958_netFruitsAndRevenues 60 15 = 45 := rfl

example : ¬ article959_goodFaithPaymentRequired False := id

example : article959_badFaithUsefulImprovementRemedy False .retentionWithoutIndemnity := id

example : ¬ article960_ownerMayCompelAcquisition True False := fun acquisition => acquisition.2

example : ¬ article961_ownerMayChooseDisposition True False .removal := fun removal => removal.2

example : article961_abandonmentReimbursement 20 15 = 15 := rfl

example : article962_badFaithAmenityRemedy True .removalAndRestoration := trivial

example : ¬ article963_mayRetainUntilReimbursed True False .useful := fun retention => retention.2

example : article963_mayRetainUntilReimbursed True False .necessary := trivial

example : ¬ article964_detainerCanBeCompelledToAcquire := id

example : article965_alluvionToRiparianOwner True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : article966_recedingWaterLandAllocation True True = some .state := rfl

example : article967_claimNotForfeited False True False := fun forfeiture => forfeiture.1

example : ¬ article967_claimNotForfeited True True False :=
  fun notForfeited => notForfeited ⟨trivial, trivial⟩

example : article968_bedOwnerTakesIsland True := trivial

example : article969_riparianOwnerRetainsIsland True := trivial

example : article970_formerBedShare True True 6 2 30 10 :=
  ⟨trivial, trivial, by decide, rfl⟩

end QuebecLaw.Property
