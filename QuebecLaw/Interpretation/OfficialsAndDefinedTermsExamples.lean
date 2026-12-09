import QuebecLaw.Interpretation.OfficialsAndDefinedTerms

namespace QuebecLaw.Interpretation

example : namedOfficialHasLocalAuthority false = false := rfl
example : officialDutyOrPowerTransfers true (.deputy false) = false := rfl
example : authorizationCarriesImpliedPower true true = true := rfl
example : defaultOathAdministrationAndCertificationAuthorized (.commissioner true false)
    false = false := rfl
example : defaultOathAdministrationAndCertificationAuthorized .notary false = true := rfl
example : statutoryActMayBePerformedByMajority 4 2 false = false := by decide
example : statutoryActMayBePerformedByMajority 3 2 false = true := by decide
example : statutoryBodySurvivesVacancy true true true = true := rfl
example : defaultStatutoryMeaning .provinceStandingAlone false = some .provinceOfQuebec := rfl
example : defaultStatutoryMeaning .month true = none := rfl
example : includedInDefaultStatutoryPerson .legalRepresentative true = false := rfl
example : StatutoryHolidayFacts.isDefaultHoliday ⟨7, 2, false, true, false, false, true,
    false, false⟩ false = true := by decide
example : StatutoryHolidayFacts.isDefaultHoliday ⟨10, 7, false, true, false, false, false,
    false, false⟩ false = false := by decide
example : StatutoryHolidayFacts.isDefaultHoliday ⟨10, 8, false, true, false, false, false,
    false, false⟩ false = true := by decide
example : defaultStatutorySpouse false false true true = false := rfl
example : communityOfLifePresumedUnderSection61_1 true true false true = true := rfl
example : parentIncludedUnderSection61_2 true true true = false := rfl

end QuebecLaw.Interpretation
