import QuebecLaw.CivilProcedure.HagueServiceChannelsAndDefault

namespace QuebecLaw.CivilProcedure

example : hagueServiceArticle8DirectAgentServicePermitted true true false = false := rfl
example : hagueServiceArticle8DirectAgentServicePermitted true true true = true := rfl
example : hagueServiceArticle9AuthorityTransmissionPermitted true (.diplomatic false) = false := rfl
example : hagueServiceArticle10ConventionDoesNotInterfere .postDirectlyToPersonAbroad true =
    false := rfl
example : hagueServiceArticle11ConventionDoesNotPreventAgreedAdditionalChannel true = true := rfl
example : hagueServiceArticle12ExpenseTreatment .particularMethodOfService =
    .applicantPaysOrReimburses := rfl
example : hagueServiceArticle13MayRefuseCompliantRequest .domesticLawClaimsExclusiveJurisdictionOnly =
    false := rfl
example : hagueServiceArticle14UseDiplomaticChannels true = true := rfl
example : HagueServiceDefaultJudgmentFacts.hagueServiceArticle15DefaultEffect
    ⟨true, true, false, true, true, false, false, false, 0, false⟩ =
    .conventionDoesNotBarJudgmentOnServiceProof := rfl
example : HagueServiceDefaultJudgmentFacts.hagueServiceArticle15DefaultEffect
    ⟨true, true, false, true, false, false, false, false, 0, false⟩ =
    .judgmentMustAwaitQualifyingServiceOrException := rfl
example : HagueServiceDefaultJudgmentFacts.hagueServiceArticle15DefaultEffect
    ⟨true, true, false, false, false, true, true, true, 6, true⟩ =
    .conventionDoesNotBarJudgmentUnderDeclaration := rfl
example : HagueServiceDefaultJudgmentFacts.hagueServiceArticle15DefaultEffect
    ⟨true, true, false, false, false, true, true, true, 5, true⟩ =
    .judgmentMustAwaitQualifyingServiceOrException := rfl
example : hagueServiceArticle16DeclaredCutoffMonthsPermitted 11 = false := rfl
example : HagueServiceAppealReliefFacts.hagueServiceArticle16ReliefAvailableUnderText
    ⟨true, true, true, true, true, false, true, true, true, false, false, false⟩ .english = true := rfl
example : HagueServiceAppealReliefFacts.hagueServiceArticle16ReliefAvailableUnderText
    ⟨true, true, true, true, true, false, true, true, true, false, false, false⟩ .french = false := rfl

end QuebecLaw.CivilProcedure
