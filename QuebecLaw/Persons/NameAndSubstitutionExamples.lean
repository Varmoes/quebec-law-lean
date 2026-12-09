import QuebecLaw.Persons.NameAndSubstitution

namespace QuebecLaw.Persons

example : article49DisintermentPermitted false .coronerOrder = false := rfl
example : article50BirthNameRecorded true false = false := rfl
example : (CivilName.mk "Surname" ["First", "Second"] "Second").article50NameForCivilRights =
    "Second" := rfl
example : ChildNameSelectionFacts.article51MeetsModeledRequirements ⟨[1, 2, 1, 1], 2, true, true⟩ =
    true := rfl
example : ChildNameSelectionFacts.article51MeetsModeledRequirements ⟨[1, 3], 1, true, true⟩ =
    false := rfl
example : article52AssignmentRule .usualGivenName = .usualGivenNameFromGivenNamesReceived := rfl
example : article53NameRule .noEstablishedFiliation = some .nameAssignedByRegistrar := rfl
example : article54AttorneyGeneralMayApply true 90 .oneParentsSurname = true := rfl
example : article54AttorneyGeneralMayApply true 91 .oneParentsSurname = false := rfl
example : article54MustMentionNoticeOnIssuedDocuments true true true false = true := rfl
example : article55HasRightToRespectOfName true = true := rfl
example : article56Liable true false = false := rfl
example : article56MayObjectAndSeekRedress .holdersCloseRelative = true := rfl
example : article56_1SubstitutionPath false true false true = .byWrittenNotice := rfl
example : article56_1SubstitutionPath true true true false = .changeOfNameRulesWithAdaptations := rfl
example : article56_2MayPresentNotice (.minor 13) = false := rfl
example : article56_2MayPresentNotice (.minor 14) = true := rfl
example : article56_2NotBarredForNoticeOrObjection true true false = false := rfl
example : article56_2NotBarredForNoticeOrObjection false true true = true := rfl
example : article56_3EffectiveEvent false false false = .fifteenthDayFollowingPublication := rfl
example : article56_3EffectiveEvent false false true = .alterationOfCivilStatusRegister := rfl
example : article56_4Effects = .adaptedChangeOfNameEffectsArticles68To70 := rfl

end QuebecLaw.Persons
