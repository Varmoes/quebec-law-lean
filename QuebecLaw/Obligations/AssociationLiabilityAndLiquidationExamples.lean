import QuebecLaw.Obligations.AssociationLiabilityAndLiquidation

namespace QuebecLaw.Obligations

example : (AssociationAdministratorLiabilityFacts.mk true true true true).article2274 =
    .solidary := rfl
example : (AssociationAdministratorLiabilityFacts.mk true true true false).article2274 =
    .joint := rfl
example : (AssociationAdministratorLiabilityFacts.mk true true false true).article2274 =
    .noneUnderArticle2274 := rfl
example : article2274AdministratorPropertyApplicable .joint false = false := rfl
example : article2275NonAdministeringMemberLimit false 30 5 = some 35 := rfl
example : article2275NonAdministeringMemberLimit true 30 5 = none := rfl
example : article2276WithdrawalPermitted true = true := rfl
example : article2276SumOwedOnWithdrawal true 30 5 = some 35 := rfl
example : article2276ExclusionAuthorized true = true := rfl
example : article2277AssociationTerminated (some .objectImpossible) = true := rfl
example : article2278LiquidatorAppointer false true = none := rfl
example : article2278LiquidatorAppointer true false = some .court := rfl
example : article2279Devolution false (.ordinary true) = none := rfl
example : article2279Devolution true (.ordinary true) = some .underAssociationContract := rfl
example : article2279Devolution true (.ordinary false) = some .equalSharesToMembers := rfl
example : article2279Devolution true (.derivedFromThirdPersons true true) =
    some .similarObjectivesRecipient := rfl
example : article2279Devolution true (.derivedFromThirdPersons false true) =
    some .equalSharesToMembers := rfl
example : article2279Devolution true (.derivedFromThirdPersons false false) =
    some .stateAdministeredAsOwnerlessProperty := rfl

end QuebecLaw.Obligations
