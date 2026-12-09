import QuebecLaw.Property.TrustPurposesAndBeneficiaries

namespace QuebecLaw.Property

example : article1266TrustNamePermitted .personal .objectOfTrust true = false := rfl
example : article1266TrustNamePermitted .socialUtility .objectOfTrust true = true := rfl
example : article1266TrustNamePermitted .privateUtility .grantor false = false := rfl
example : article1267QualifiesAsPersonalTrust false true = false := rfl
example : article1268QualifiesAsPrivateTrust .useOfPropertyAppropriatedToSpecificUse true =
    true := rfl
example : article1269QualifiesAsPrivateTrust true .investmentProfit = true := rfl
example : article1270QualifiesAsSocialTrust true true false = false := rfl
example : article1270QualifiesAsSocialTrust true false false = true := rfl
example : article1271RankEffectiveUnderPersonalSuccessiveTrust (.fruitsAndRevenues 2) =
    true := rfl
example : article1271RankEffectiveUnderPersonalSuccessiveTrust (.fruitsAndRevenues 3) =
    false := rfl
example : article1271RankEffectiveUnderPersonalSuccessiveTrust .capital = true := rfl
example : article1271SameRankFruitsAndRevenuesAccretion true true = true := rfl
example : article1272FirstRankOpeningDate 150 110 = 110 := rfl
example : article1272SubsequentRankOpeningConditionMet true false = false := rfl
example : article1272LegalPersonBeneficiaryEndDate 150 100 = 100 := rfl
example : article1273MayBePerpetualUnderThisArticle .privateUtility = true := rfl
example : article1274EligibleAsTrustee (.legalPerson false) = false := rfl
example : article1275JointActionRequirementMet true true = true := rfl
example : article1275JointActionRequirementMet true false = false := rfl
example : article1276SettlorMayProvide .provideReplacementMethod = true := rfl
example : article1277CourtMayAppointTrustee true false true false = false := rfl
example : article1277CourtMayAppointTrustee true true false true = true := rfl
example : article1277CourtMayAddTrustees true = true := rfl
example : article1278AuthorityRecognized .fullAdministrationOfPropertyOfOthers = true := rfl
example : article1279GratuitousTrustBeneficiaryEligible false true true true = true := rfl
example : article1279GratuitousTrustBeneficiaryEligible false true true false = false := rfl
example : article1280MayReceive false = false := rfl
example : article1281ReservationPermitted (.capital true) = true := rfl
example : article1282PowerAvailable .socialUtility .trustee .determineShares false false =
    true := rfl
example : article1282PowerAvailable .privateUtility .thirdPerson .appointBeneficiaries true false =
    false := rfl
example : article1282PowerAvailable .privateUtility .settlor .appointBeneficiaries true false =
    true := rfl
example : article1283ExercisePermitted true true .initialDecision = false := rfl
example : article1283ExercisePermitted true false (.changeOrRevoke false) = false := rfl
example : article1284MayDemand true true .fruitsRevenuesAndCapital = true := rfl
example : article1284MayDemand false true .grantedBenefit = false := rfl

end QuebecLaw.Property
