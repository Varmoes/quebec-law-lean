import QuebecLaw.Obligations.LimitedPartnershipRights

namespace QuebecLaw.Obligations

example : article2241WithdrawalPermitted true true = true := rfl
example : article2241WithdrawalPermitted true false = false := rfl
example : article2242MayReceiveProfitShare true false = false := rfl
example : article2242MayReceiveProfitShare false false = true := rfl
example : article2242DeficitRemittanceWithInterest true true 25 = some 25 := rfl
example : article2242DeficitRemittanceWithInterest true false 25 = none := rfl
example : article2243TransferorRemainsLiable true = true := rfl
example : Article2244SpecialPartnerConduct.liabilityScope .advisoryOpinion true =
    .noGeneralPartnerLiabilityUnderThisArticle := rfl
example : Article2244SpecialPartnerConduct.liabilityScope .actsAsMandataryOrAgent false =
    .resultingObligations := rfl
example : Article2244SpecialPartnerConduct.liabilityScope .allowsNameInPartnershipAct true =
    .potentiallyAllObligations := rfl
example : article2245SimpleAdministrationPermitted true true = true := rfl
example : article2245PartnershipDissolved true false false = false := rfl
example : article2245PartnershipDissolved true true false = true := rfl
example : article2245PartnershipDissolved true true true = false := rfl
example : article2246GeneralPartnersSolidarilyLiable true = true := rfl
example : article2246SpecialPartnerContributionLimit true 80 = some 80 := rfl
example : article2246ExcessDebtStipulationWithoutEffect true = true := rfl
example : article2247LiableLikeGeneralPartner true true = false := rfl
example : article2247LiableLikeGeneralPartner true false = true := rfl
example : article2248CreditorClaimBarred true false = true := rfl
example : article2248CreditorClaimBarred true true = false := rfl
example : article2249AdaptedGeneralPartnershipRulesApply false = true := rfl
example : article2249AdaptedGeneralPartnershipRulesApply true = false := rfl

end QuebecLaw.Obligations
