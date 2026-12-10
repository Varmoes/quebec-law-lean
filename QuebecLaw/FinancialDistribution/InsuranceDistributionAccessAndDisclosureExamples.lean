import QuebecLaw.FinancialDistribution.InsuranceDistributionAccessAndDisclosure

namespace QuebecLaw.FinancialDistribution.InsuranceDistributionAccessAndDisclosure

example : ¬ insurerMayUseDistributor 19990930 True :=
  fun h => (by decide : ¬ 19991001 ≤ 19990930) h.1
example : administrativePenaltyAvailable True 100000 := ⟨trivial, Nat.le_refl _⟩
example : ¬ goodsInsuranceDeemed .vehicleRental False True True := id
example : ¬ governmentMayProhibitDistributorOffer True True := fun h => h.2 trivial
example : ¬ remunerationDisclosureThresholdExceeded 30 100 := by
  unfold remunerationDisclosureThresholdExceeded
  decide
example : remunerationDisclosureThresholdExceeded 31 100 := by
  unfold remunerationDisclosureThresholdExceeded
  decide
example : ¬ insurerAlsoLiable True True False := And.right
example : generalAdaptedDistributorSection 102 = true := rfl

end QuebecLaw.FinancialDistribution.InsuranceDistributionAccessAndDisclosure
