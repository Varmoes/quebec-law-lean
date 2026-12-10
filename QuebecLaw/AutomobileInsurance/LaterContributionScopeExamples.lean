import QuebecLaw.AutomobileInsurance.LaterContributionScope

namespace QuebecLaw.AutomobileInsurance.LaterContributionScope

example : vehicleAnnualContributionCents ⟨false⟩ 2018 1 1 = none := rfl

example : vehicleAnnualContributionCents ⟨true⟩ 2016 15 2 = some 76280 := rfl

example : vehicleAnnualContributionCents ⟨true⟩ 2018 10 3 = some 29994 := rfl

example : annualLicenceContributionCents ⟨true⟩ .combined 15 = some 43577 := rfl

example : trailerRegistrationContributionCents ⟨true⟩ true = some 0 := rfl

example : proratedLicenceContribution ⟨true⟩ .motorcycle 0 10000 [5, 6] = some 48000000 := rfl

example : proratedLicenceContribution ⟨true⟩ .classesOneToFive 1200 0 [1, 2] =
    some 3000000 := rfl

example : revocationSurchargeCents ⟨true⟩ 3 = some 40046 := rfl

end QuebecLaw.AutomobileInsurance.LaterContributionScope
