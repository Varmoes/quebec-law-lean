import QuebecLaw.Property.IndivisionPartitionAndDividedCoownership

namespace QuebecLaw.Property

example : article1028ManagerAppointmentPresumed true true false = false := rfl
example : article1029ManagerAuthority = .actsAloneWithSimpleAdministration := rfl
example : article1030PartitionMayBeDemanded true false = false := rfl
example : IndivisionDecisionSupport.article1031MayConvert ⟨3, 4, 90, 100⟩ true = true := rfl
example : IndivisionDecisionSupport.article1031MayConvert ⟨3, 4, 89, 100⟩ true = false := rfl
example : article1031CashApportionmentPermitted true true = true := rfl
example : cashApportionmentOutgoingShareFraction 15 40 = some (15, 40) := rfl
example : article1032CourtMayPostpone true true false = false := rfl
example : article1033ChosenApportionmentPermitted true (.inKind false) = false := rfl
example : article1034ValuationRoute false false = .courtValuationRoute := rfl
example : article1035CoOwnersCreditorMayDemandPartition false true = false := rfl
example : IndivisionDecisionSupport.article1036MayTerminate ⟨3, 5, 50, 100⟩ true = false := rfl
example : IndivisionDecisionSupport.article1036MayTerminate ⟨3, 5, 51, 100⟩ true = true := rfl
example : article1037AdaptSuccessionPartitionRules (.partition false) = true := rfl
example : article1037PartitionActAttributesOwnership (.partition true) = false := rfl
example : article1038DividedCoOwnershipEstablished true false = false := rfl
example : CoOwnershipSyndicateResponsibility.ensureNecessaryPreservationAndMaintenanceWork ∈
    article1039SyndicateResponsibilities := by decide
example : article1040MayEstablishDividedCoOwnership true false = false := rfl
example : article1040ObligationAllocation false = .syndicate := rfl
example : CoOwnershipFractionValuationFacts.article1041RequirementsMet
    ⟨true, true, true, true⟩ = false := rfl
example : article1042IsPrivatePortion false true = false := rfl
example : article1043CommonPortionRulesApply true .limitedToSomeOrOneCoOwner = true := rfl
example : article1044PresumedCommon .pipingOrWiring = true := rfl

end QuebecLaw.Property
