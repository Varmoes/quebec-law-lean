import QuebecLaw.AutomobileInsurance.LiabilityAndClaims

namespace QuebecLaw.AutomobileInsurance.LiabilityAndClaims

example : nonOwnerRegistrantSolidarilyLiable True True False := by
  simp [nonOwnerRegistrantSolidarilyLiable]

example : ¬ nonOwnerRegistrantSolidarilyLiable True True True := by
  simp [nonOwnerRegistrantSolidarilyLiable]

example : driverInsurerExcessLimit 600 800 = 0 := by decide
example : directInsurerAmount 800 500 = 500 := by decide
example : otherInsurerResidual 800 600 = 200 := by decide

example : paymentProRata 100 200 50 25 1 := by simp [paymentProRata]
example : ¬ paymentProRata 100 200 50 50 1 := by simp [paymentProRata]

example : ¬ subrogationAgainstCoveredPersonException True False := by
  simp [subrogationAgainstCoveredPersonException]

example : ¬ (OwnerDefence.possessorTreatedAsOwner
    ⟨False, False, False, False, True, True, False⟩) := by
  simp [OwnerDefence.possessorTreatedAsOwner]

end QuebecLaw.AutomobileInsurance.LiabilityAndClaims
