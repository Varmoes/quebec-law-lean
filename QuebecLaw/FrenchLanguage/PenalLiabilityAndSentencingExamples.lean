import QuebecLaw.FrenchLanguage.PenalLiabilityAndSentencing

namespace QuebecLaw.FrenchLanguage

example : directorOrOfficerFineBounds true 100 500 = some (200, 1000) := rfl
example : continuingLanguageOffenceCount 4 = 4 := rfl
example : schoolOfficeDisqualificationApplies true false true = false := rfl
example : prosecutorMustGiveWrittenNoticeOfSchoolEmployeeConviction true true true = true := rfl
example : schoolBodyMustSuspendWithoutPayForSixMonths false = false := rfl
example : participantAlsoCommitsLanguageOffence .incitement true = true := rfl
example : offenceProvedAgainstPartyThroughRepresentative true true false = true := rfl
example : offenceProvedAgainstPartyThroughRepresentative true true true = false := rfl
example : languageOrderCopyProvesOrder .section177 true true false false = false := rfl
example : languageOrderCopyProvesOrder .section177 true false true true = false := rfl
example : languageOffencePresumedAgainstDirector true true true true = false := rfl
example : partnershipPartnerPresumedDirector true true false = false := rfl
example : LanguagePenaltyAggravatingFactorReview.consideredStatutoryFactors
    ⟨true, true, true, true, false, true⟩ = false := rfl
example : additionalLanguageFineWithinStatutoryLimit true 100 99 = false := by decide
example : judgeMayConsiderInabilityToPayLanguagePenalty false true = false := rfl
example : languageProsecutionWithinLimitation .section78_1Or78_2 false true false = false :=
  rfl
example : languageProsecutionWithinLimitation .section78_1Or78_2 false true true = true := rfl

end QuebecLaw.FrenchLanguage
