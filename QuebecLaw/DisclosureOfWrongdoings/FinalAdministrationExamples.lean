import QuebecLaw.DisclosureOfWrongdoings.FinalAdministration

namespace QuebecLaw.DisclosureOfWrongdoings.FinalAdministration

example : ("C-11.4", "57.1.13") ∈ declaratoryProvisions := by decide
example : ("N-1.1", "122") ∉ declaratoryProvisions := by decide
example : (requestedPublicBodyCounts false ⟨10, 4, 2⟩).isNone = true := by decide
example : (requestedPublicBodyCounts true ⟨10, 4, 2⟩).isSome = true := by decide
example : reportTablingStartDay false 10 35 = 35 := by decide
example : referralToCommitteeWithinPeriod 15 = true := by decide
example : referralToCommitteeWithinPeriod 16 = false := by decide

end QuebecLaw.DisclosureOfWrongdoings.FinalAdministration
