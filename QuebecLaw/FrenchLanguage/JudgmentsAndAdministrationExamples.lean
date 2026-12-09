import QuebecLaw.FrenchLanguage.JudgmentsAndAdministration

namespace QuebecLaw.FrenchLanguage

example : section10TranslationDuty .english true false false = .attachFrenchImmediately := rfl
example : section10TranslationDuty .english false true false = .translateIntoFrenchOnRequest := rfl
example : section10TranslationDuty .french false true false = .noDutyEstablishedUnderSection := rfl
example : section11Section10AppliesWithAdaptations true false = false := rfl
example : section12NonFrenchProficiencyRequirementPermitted false true = false := rfl
example : section13NonFrenchProficiencyRequirementPermitted
    (.nationalAssemblyAppointeeToAccessToInformationCommission true) = true := rfl
example : CivilAdministrationFrenchExemplarityFacts.section13_1RequirementsMet
    ⟨true, true, true, true, false⟩ = false := rfl
example : section13_2WritingGovernedByListedProvision 21 12 = true := rfl
example : section13_2WritingGovernedByListedProvision 21 13 = false := rfl
example : section13_2OralDefaultMet false false true true = true := rfl
example : section13_2NoSystematicUseMet true true false = false := rfl
example : section14FrenchNameOnlyRequired true = true := rfl
example : sections16And16_1SchoolBoardSuspensionApplies true true true = false := rfl
example : sections16And16_1WritingRequirement .enterpriseOperatorCoveredBySection16_1 true false =
    .suspendedUnderReportedOrder := rfl
example : sections16And16_1WritingRequirement .legalPersonEstablishedInQuebec false true =
    .frenchWithAdditionalLanguagePermitted := rfl

end QuebecLaw.FrenchLanguage
