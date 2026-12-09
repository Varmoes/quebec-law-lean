import QuebecLaw.FrenchLanguage.BilingualTextsAndInterpretation

namespace QuebecLaw.FrenchLanguage

example : frenchAndOtherLanguageMayBeUsedTogetherUnderSection89 false false false = true := rfl
example : frenchAndOtherLanguageMayBeUsedTogetherUnderSection89 false true false = false := rfl
example : interpretationOfLanguageCharterBarredUnderSection89_1 true true = true := rfl
example : frenchOnlyPublicationPermittedUnderSection90 .frenchAndEnglishPublication
    .quebecAct true true = false := rfl
example : frenchOnlyPublicationPermittedUnderSection90 .frenchAndEnglishNewspapers
    .regulation true false = true := rfl
example : frenchVersionMeetsSection91 true true false = false := rfl
example : section91ClaimantMayInvokeEitherVersion .consumerInConsumerContract true true =
    true := rfl
example : section91ClaimantMayInvokeEitherVersion .other true true = false := rfl
example : languageDerogationPermittedUnderSection92 false false true = true := rfl
example : languageDerogationPermittedUnderSection92 false false false = false := rfl

end QuebecLaw.FrenchLanguage
