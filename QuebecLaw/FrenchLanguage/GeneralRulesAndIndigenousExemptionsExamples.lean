import QuebecLaw.FrenchLanguage.GeneralRulesAndIndigenousExemptions

namespace QuebecLaw.FrenchLanguage

example : section93GovernmentRegulationAuthority .defineTermsOrExpressions true = true := rfl
example : section95AgreementEligibility (.bodyOfMembers 5 10) true = false := by decide
example : section95AgreementEligibility (.bodyOfMembers 6 10) true = true := by decide
example : section95AgreementEligibility .bodyProvidedForUnderAgreement false = false := rfl
example : section95LanguageUseProtected .inuktitut true = true := rfl
example : section95NaskapiEligibility true false = false := rfl
example : section95CharterExemptionApplies true 87 = false := by decide
example : section95CharterExemptionApplies true 88 = false := by decide
example : section95CharterExemptionApplies true 96 = false := by decide
example : section95CharterExemptionApplies true 97 = true := by decide

example : section96FrenchCommunicationRequired true .restOfQuebec = true := rfl
example : section96FrenchCommunicationRequired true (.personUnderBodiesAdministration true) =
    false := rfl
example : section96FrenchServiceRequired true true false = true := rfl
example : section96TransitionExemptionApplies true true 17 = true := by decide
example : section96TransitionExemptionApplies true false 17 = false := by decide

example : section97TerritoryExemptFromCharter .reserve = true := rfl
example : section97TerritoryExemptFromCharter .categoryINLand = false := rfl
example : section97ScheduleOneBodyMayMakeException .categoryINLand true true true = true := rfl
example : section97ScheduleOneBodyMayMakeException .reserve false true true = false := rfl
example : section97ProfessionalOrderMayDepartFromSection35FirstParagraph
    .settlementWithIndigenousCommunity false true true = false := rfl
example : section98ScheduleOneIdentifiesCoveredInstitutions .healthServices = true := rfl

end QuebecLaw.FrenchLanguage
