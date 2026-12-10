import QuebecLaw.AutomobileInsurance.CoverageAndEntitlement

namespace QuebecLaw.AutomobileInsurance.CoverageAndEntitlement

example : deemedResident True True True := ⟨trivial, trivial, trivial⟩

example : nonresidentCompensationBasisPoints 7000 none = 7000 := rfl
example : nonresidentCompensationBasisPoints 7000 (some 9500) = 9500 := rfl

example : ¬ compensationExcluded False True False False False True := by
  intro excluded
  rcases excluded with device | motorsport | other
  · exact device
  · exact motorsport
  · exact other.2 trivial

example : compensationExcluded False False False True False True :=
  Or.inr (Or.inl trivial)

example : employmentGrossIncomeBasis 35000 (some 43000) = 43000 := rfl

example : ¬ employmentSubdivisionApplies 17 True := fun h => h.2 trivial

example : temporaryOrPartTimeIndemnityAvailable True True True 180 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ temporaryOrPartTimeIndemnityAvailable True True True 181 :=
  fun h => (by decide : ¬ 181 ≤ 180) h.2.2.2.2

end QuebecLaw.AutomobileInsurance.CoverageAndEntitlement
