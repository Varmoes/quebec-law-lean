import QuebecLaw.FinancialDistribution.FirmRegistrationAndDuties

namespace QuebecLaw.FinancialDistribution.FirmRegistrationAndDuties

example : sectorScope 2 = some .multiple := rfl
example : ¬ mortgageBrokerageSector True True := fun h => h.2 trivial
example : ¬ registrationFinancialRequirementsCompliant True True True False :=
  fun h => h.2.2 trivial
example : directPublicDisclosureClass .french = .brokerage := rfl
example : directPublicDisclosureClass .english = .agency := rfl
example : ¬ ownershipThresholdExceeded 20 100 :=
  fun h => (by decide : ¬ 100 * 20 > 20 * 100) h.2
example : premiumThresholdExceeded 61 100 := ⟨by decide, by decide⟩
example : ¬ insuranceRecordSeparationRequired True True := fun h => h.2 trivial

end QuebecLaw.FinancialDistribution.FirmRegistrationAndDuties
