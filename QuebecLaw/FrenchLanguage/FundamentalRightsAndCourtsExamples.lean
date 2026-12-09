import QuebecLaw.FrenchLanguage.FundamentalRightsAndCourts

namespace QuebecLaw.FrenchLanguage

example : section1OfficialLanguage = section1CommonLanguage := rfl
example : section1FoundationOfIdentityAndDistinctCulture .english = false := rfl
example : section2FrenchCommunicationRight (.professionalOrderMember false) = false := rfl
example : section2FrenchCommunicationRight
    .otherProviderGovernedByInuitAndNaskapiHealthAndSocialServicesAct = true := rfl
example : section3FrenchSpeechRight true = true := rfl
example : section4FrenchWorkRight true = true := rfl
example : section5FrenchConsumerInformationAndServiceRight true = true := rfl
example : section6FrenchInstructionRight true = true := rfl
example : section6_1FrenchLearningServicesRight false true = false := rfl
example : section6_1InstitutionalFrenchInstructionRight true true .college = true := rfl
example : section6_1InstitutionalFrenchInstructionRight true true .other = false := rfl
example : section6_1FrenchInstructionOutcomeComplies true false = false := rfl
example : section6_2FrenchJusticeAndLegislationRight = .french := rfl
example : section7BillComplies ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ ⟨true, false⟩ =
    false := rfl
example : section7StatuteComplies ⟨true, true⟩ ⟨true, true⟩ = true := rfl
example : section7Section133ActComplies ⟨true, false⟩ ⟨true, true⟩ ⟨true, true⟩ = false := rfl
example : section7VersionsEquallyAuthoritative true = true := rfl
example : section7CourtLanguageProtected .english = true := rfl
example : section7_1FrenchTextPrevails true true false = true := rfl
example : section7_1FrenchTextPrevails true true true = false := rfl
example : section8ActComplies false ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = false := rfl
example : section8ActComplies true ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = true := rfl
example : section8FrenchTextPrevails true true = true := rfl
example : section9TranslationAndPaymentRequired section9StatusInBilingualSource true =
    false := rfl
example : section9TranslationAndPaymentComply .operative true true false = false := rfl

end QuebecLaw.FrenchLanguage
