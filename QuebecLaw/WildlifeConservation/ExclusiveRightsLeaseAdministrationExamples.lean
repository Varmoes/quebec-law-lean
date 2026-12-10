import QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseAdministration

open QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseAdministration

example : ¬ smallWaterArea 200000 := by simp [smallWaterArea]

example : statutoryLeaseTerm .smallWaterFishing 9 := rfl

example : leaseEffectiveDate 20260401 = 20270401 := rfl

example : nonSalmonAnnualRentExact .hunting 1000000 22201 1 :=
  ⟨by decide, by simp [rentTerms, Nat.max_eq_right (show 2443000000 ≤ 22201000000 by decide)]⟩

example : ¬ smallWaterTransfereeEligible True True True True 10000 := by
  simp [smallWaterTransfereeEligible, smallWaterApplicantEligible]

example : generalRenewalCountPermitted 3 18 := ⟨by decide, rfl⟩

example : ¬ generalRenewalCountPermitted 4 18 := by simp [generalRenewalCountPermitted]

example : ¬ smallWaterSpecialTransferCompliant True True False :=
  fun h => h ⟨trivial, trivial⟩
