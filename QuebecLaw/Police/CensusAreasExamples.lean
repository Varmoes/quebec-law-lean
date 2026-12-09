import QuebecLaw.Police.CensusAreas

namespace QuebecLaw.Police.CensusAreas

example : censusMetropolitanAreas.length = 4 := by decide
example : censusAgglomerations.length = 25 := by decide
example : municipalityListed censusMetropolitanAreas "Hull" "Pontiac" = true := by decide
example : municipalityListed censusMetropolitanAreas "Hull" "Sherbrooke" = false := by decide
example : municipalityListed censusAgglomerations "Granby" "Granby (CT)" = true := by decide
example : municipalityListed censusAgglomerations "Magog" "Magog (Township)" = true := by decide
example : municipalityListed censusAgglomerations "Saint-Hyacinthe" "Sainte-Rosalie (P)" =
    true := by decide

end QuebecLaw.Police.CensusAreas
