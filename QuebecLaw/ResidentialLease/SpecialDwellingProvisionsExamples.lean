import QuebecLaw.ResidentialLease.SpecialDwellingProvisions

namespace QuebecLaw.ResidentialLease

example : article1944_1ResponseEffect .refusesTermination false = .refusedTermination := rfl
example : article1944_1ResponseEffect .willVacate true = .willVacate := rfl
example : article1944_1ResponseEffect .none false = .awaitingResponse := rfl
example : article1944_1ResponseEffect .none true = .deemedRefusalToVacate := rfl

example : article1983_1PreservesOccupancyRight true true true = true := rfl
example : article1983_1PreservesOccupancyRight true false true = false := rfl
example : article1983_1PreservesOccupancyRight true true false = false := rfl
example : article1983_1PreservesOccupancyRight false true true = false := rfl

end QuebecLaw.ResidentialLease
