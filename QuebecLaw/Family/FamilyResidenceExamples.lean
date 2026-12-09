import QuebecLaw.Family.FamilyResidence

namespace QuebecLaw.Family

example : article401HouseholdMovable .decorationOrArtwork true = true := rfl
example : article401HouseholdMovable .collection true = false := rfl
example : article402MaySeekAnnulment true false false true true = false := rfl
example : article403LesseeWrittenConsentRequired true false true = false := rfl
example : article403MaySeekAnnulment true false false = true := rfl
example : article404WrittenConsentRequired true 4 .chargeWithRealRight = true := rfl
example : article404WrittenConsentRequired true 5 .alienation = false := rfl
example : article404MaySeekAnnulment true false false false = false := rfl
example : article405WrittenConsentRequired true 5 .chargeWithRealRight = false := rfl
example : article405WrittenConsentRequired true 5 .alienation = true := rfl
example : article405MayRequireLeaseFromAcquirer true true false true = true := rfl
example : article405MayRequireLeaseFromAcquirer true true false false = false := rfl
example : article405MaySeekAnnulmentOfLease true true false true = false := rfl
example : article406ImmovableRulesApply .emphyteusis = true := rfl
example : article406OtherTitleDisposalBarred .otherTitleConferringUse false = true := rfl
example : article407DeclarationRouteRecognized false true = true := rfl
example : article408DamagesRoute true false = false := rfl
example : article409CourtMayAwardLease true true true = true := rfl
example : article409AwardBindsLessorAndReleasesOriginalLesseeProspectively true false =
    false := rfl
example : article410CourtMayAwardResidenceUse true false = false := rfl
example : article410UserExemptFromSecurityAndInventory true false = true := rfl
example : article411CourtSetsAwardConditions true = false := rfl
example : article411CourtSetsInstalmentSecurityAndTerms true = true := rfl
example : article412SaleRulesApply false = false := rfl
example : article413JudgmentEquivalentToTitle true = true := rfl

end QuebecLaw.Family
