import QuebecLaw.Securities.DisclosureDefencesAndDamages

namespace QuebecLaw.Securities.DisclosureDefencesAndDamages

example : additionalDisclosureBurdenMet False False True False := Or.inr (Or.inr (Or.inl trivial))
example : notificationDefence False True True False True False :=
  ⟨id, trivial, trivial, Or.inr (Or.inl trivial)⟩
example : ¬ forwardLookingDefence True True True := fun h => h.1 trivial
example : acquisitionDamages .laterReversal 10 12 10 14 = 14 := by decide
example : dispositionDamages .noReversal 10 12 10 999 = 20 := by decide
example : statutoryMaximum (.issuerOrNonnaturalInfluentialPerson 40000000) = 2000000 := by decide
example : damagesWithCap (.naturalNonexpert 10000) 50000 5000 4000 = 16000 := by decide
example : ¬ wholeAwardPermitted True True := fun h => h.1 trivial
example : disgorgementBeneficiary .section190 = .fundOrManagedPortfolioClient := rfl
example : holderMayExerciseDisgorgementAction True True False True True :=
  ⟨trivial, trivial, Or.inr trivial, trivial⟩

end QuebecLaw.Securities.DisclosureDefencesAndDamages
