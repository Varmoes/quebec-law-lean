import QuebecLaw.MunicipalElections.Provisions681To720

namespace QuebecLaw.MunicipalElections.Provisions681To720

example : referendumPersonalCapacityRank false true true true true = some 2 := by decide
example : referendumRegistrationDays 499 = 1 := by decide
example : referendumRegistrationDays 2500 = 5 := by decide
example : referendumRegistrationDays 3000 = 5 := by decide
example : ¬ registrationExtensionAuthorized True 11 10 := by simp [registrationExtensionAuthorized]
example : referendumPollRequestThreshold 25 = 13 := by decide
example : referendumPollRequestThreshold 26 = 14 := by decide
example : referendumPollRequestThreshold 35 = 14 := by decide
example : referendumPollRequestThreshold 36 = 15 := by decide
example : referendumPollRequestThreshold 400000 = 30000 := by decide

end QuebecLaw.MunicipalElections.Provisions681To720
