import QuebecLaw.Obligations.Sequestration

namespace QuebecLaw.Obligations

example : (Article2305SequestrationFacts.mk true true true).isSequestration = true := rfl
example : (Article2305SequestrationFacts.mk false true true).isSequestration = false := rfl
example : (Article2305SequestrationFacts.mk true true false).isSequestration = false := rfl

example : (Article2306SequestrationDelivery.movable true).deliveryEstablished = true := rfl
example : (Article2306SequestrationDelivery.immovable true).deliveryEstablished = true := rfl
example : (Article2306SequestrationDelivery.immovable false).deliveryEstablished = false := rfl

example : article2307SelectionEffective true = true := rfl
example : article2307MayAskCourtToDecide true = true := rfl

example : Article2308AdministrationAct.simpleAdministrationWithoutDisbursement.authorized
    false false = true := rfl
example : Article2308AdministrationAct.disbursementOrOtherAct.authorized false false =
    false := rfl
example : Article2308AdministrationAct.disbursementOrOtherAct.authorized true false =
    true := rfl
example : Article2308AdministrationAct.disbursementOrOtherAct.authorized false true =
    true := rfl
example : article2308MayAlienate true false true = true := rfl
example : article2308MayAlienate true false false = false := rfl
example : article2308MayAlienate false true true = false := rfl

example : article2309DischargedAfterDispute true false = false := rfl
example : article2309DischargedAfterDispute true true = true := rfl
example : article2309MayDischargeAndRestoreEarly true false false = true := rfl
example : article2309MayDischargeAndRestoreEarly false true false = false := rfl
example : article2309MayDischargeAndRestoreEarly false true true = true := rfl
example : article2309MayDischargeAndRestoreEarly false false true = false := rfl

example : article2310AccountingDue true false false = true := rfl
example : article2310AccountingDue false true false = true := rfl
example : article2310AccountingDue false false true = true := rfl
example : article2310AccountingDue false false false = false := rfl

example : article2311CivilProcedureApplies true = true := rfl
example : article2311DepositChapterRuleAppliesToJudicialSequestrator false = false := rfl
example : article2311DepositChapterRuleAppliesToJudicialSequestrator true = true := rfl

end QuebecLaw.Obligations
