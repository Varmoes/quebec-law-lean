import QuebecLaw.FrenchLanguage.Preamble

open QuebecLaw.FrenchLanguage

example : languagePreamblePrinciples.length = 9 := rfl
example : LanguagePreamblePrinciple.firstNationsAndInuitLanguagesAndCultures ∈
    languagePreamblePrinciples := by decide
example : LanguagePreamblePrinciple.officialAndCommonStatusWithBalanceOfCollectiveAndIndividualRights ∈
    languagePreamblePrinciples := by decide
