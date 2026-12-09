import QuebecLaw.Family.MarriageEffects

namespace QuebecLaw.Family

example : article391DerogationBarApplies true = true := rfl
example : article392EqualRightsAndObligations true = true := rfl
example : article392DutyOwed true .communityOfLife = true := rfl
example : article393NameForCivilRights "Own name" = "Own name" := rfl
example : article394SpousesShareResponsibility true .exerciseParentalAuthority = true := rfl
example : article395FamilyResidence (some "Chosen place") (some "Other place") =
    some (.expresslyChosenTogether "Chosen place") := rfl
example : article395FamilyResidence none (some "Principal activities") =
    some (.presumedFromFamilyLifeAndPrincipalActivities "Principal activities") := rfl
example : article396ExpenseShare 120 2 1 = some ⟨240, 3⟩ := rfl
example : article396ExpenseShare 120 0 0 = none := rfl
example : article396MayContributeByActivitiesAtHome true = true := rfl
example : article397OtherSpouseBoundForWhole true false false = true := rfl
example : article397OtherSpouseBoundForWhole true false true = false := rfl
example : article397OtherSpouseBoundForWhole true true false = false := rfl
example : article398FamilyMandateEffect true true true = .granted := rfl
example : article398FamilyMandateEffect true false true = .presumed := rfl
example : article398FamilyMandateEffect false false true = .notEstablishedUnderThisArticle := rfl
example : article399CourtMayAuthorizeActAlone true true false = true := rfl
example : article399CourtMayAuthorizeActAlone true false true = true := rfl
example : article399CourtMayAuthorizeActAlone false true true = false := rfl
example : article399AuthorizationRequirementsMet true false = false := rfl
example : article399AuthorizationMayBeAmendedOrRevoked true = true := rfl
example : article400EitherOrBothSpousesMayApply true = true := rfl
example : article400DecisionRequirementsMet false true = false := rfl
example : article400DecisionRequirementsMet true true = true := rfl

end QuebecLaw.Family
