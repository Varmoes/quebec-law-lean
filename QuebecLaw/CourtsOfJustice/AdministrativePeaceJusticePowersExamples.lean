import QuebecLaw.CourtsOfJustice.AdministrativePeaceJusticePowers

namespace QuebecLaw.CourtsOfJustice.AdministrativePeaceJusticePowers

example : expresslyListed .superiorCourt .classOne .dischargeUnderSection519 = true := rfl
example : expresslyListed .municipalCourt .classTwo .dischargeUnderSection519 = false := rfl
example : expresslyListed .municipalCourt .classOne .authorizeServiceMethod = true := rfl
example : expresslyListed .courtOfQuebec .classOne .authorizeServiceMethod = false := rfl
example : listedAuthorityApplies .municipalCourt .classOne .consentAdjournment
    { allPartiesConsent := true } = true := rfl
example : listedAuthorityApplies .municipalCourt .classTwo .reduceWitnessServicePeriod
    { witnessIsMinisterDeputyMinisterOrJudge := true } = false := rfl
example : listedAuthorityApplies .courtOfQuebec .classTwo .validateIrregularService
    { exercisingDefaultProceedingPowers := true } = false := rfl
example : listedAuthorityApplies .courtOfQuebec .classTwo .validateIrregularService
    {} = true := rfl
example : listedAuthorityApplies .municipalCourt .classTwo .rectifyDefaultJudgment
    { exercisingDefaultProceedingPowers := true, correctionWithinArticle243ParagraphOne := true }
    = true := rfl
example : listedAuthorityApplies .municipalCourt .classTwo .rectifyDefaultJudgment
    { exercisingDefaultProceedingPowers := true, correctionWithinArticle243ParagraphOne := true,
      correctionUnfavourableToDefendant := true } = false := rfl
example : incidentalAuthorityApplies .superiorCourt .classOne .issueSummons
    {} true true = false := rfl

end QuebecLaw.CourtsOfJustice.AdministrativePeaceJusticePowers
