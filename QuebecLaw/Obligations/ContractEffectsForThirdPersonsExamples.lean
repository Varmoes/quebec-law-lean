import QuebecLaw.Obligations.ContractEffectsForThirdPersons

namespace QuebecLaw.Obligations

example : article1441TransmitsToHeirs true true = true := rfl
example : article1441TransmitsToHeirs true false = false := rfl
example : article1441TransmitsToHeirs false true = false := rfl

example : article1442RightsPassWithProperty true true false = true := rfl
example : article1442RightsPassWithProperty true false true = true := rfl
example : article1442RightsPassWithProperty true false false = false := rfl

example : OwnNameContractPerson.partyHeir.withinArticle1443PersonalScope = true := rfl
example : OwnNameContractPerson.thirdPerson.withinArticle1443PersonalScope = false := rfl
example : article1443PromisorLiable true true true = true := rfl
example : article1443PromisorLiable true false true = false := rfl
example : article1443PromisorLiable true true false = false := rfl

example : article1444BeneficiaryHasDirectRight true = true := rfl
example : article1445BeneficiaryRequirementsMet true true = true := rfl
example : article1445BeneficiaryRequirementsMet false true = false := rfl
example : article1445BeneficiaryRequirementsMet true false = false := rfl

example : article1446AcceptanceDoesNotYetBarRevocation false false = true := rfl
example : article1446AcceptanceDoesNotYetBarRevocation true false = false := rfl
example : article1446AcceptanceDoesNotYetBarRevocation false true = false := rfl

example : StipulationRevocationActor.stipulator.meetsArticle1447Requirements true false =
    false := rfl
example : StipulationRevocationActor.stipulator.meetsArticle1447Requirements true true =
    true := rfl
example : StipulationRevocationActor.stipulator.meetsArticle1447Requirements false false =
    true := rfl
example : StipulationRevocationActor.heirOfStipulator.meetsArticle1447Requirements false true =
    false := rfl
example : StipulationRevocationActor.creditorOfStipulator.meetsArticle1447Requirements
    false true = false := rfl

example : (StipulationRevocationForm.ordinary false).effectiveUnderArticle1448 = false := rfl
example : (StipulationRevocationForm.ordinary true).effectiveUnderArticle1448 = true := rfl
example : (StipulationRevocationForm.testamentary false).effectiveUnderArticle1448 = false := rfl
example : (StipulationRevocationForm.testamentary true).effectiveUnderArticle1448 = true := rfl
example : article1448BenefitAfterRevocation false = .stipulatorOrHeirs := rfl
example : article1448BenefitAfterRevocation true = .newlyDesignatedBeneficiary := rfl

example : StipulationAcceptanceActor.beneficiary.mayAcceptUnderArticle1449 true = true := rfl
example : StipulationAcceptanceActor.beneficiaryHeir.mayAcceptUnderArticle1449 true = true := rfl
example : StipulationAcceptanceActor.beneficiaryHeir.mayAcceptUnderArticle1449 false = false := rfl
example : StipulationAcceptanceActor.other.mayAcceptUnderArticle1449 true = false := rfl

example : article1450PromisorMayRaiseDefense true = true := rfl
example : article1450PromisorMayRaiseDefense false = false := rfl

end QuebecLaw.Obligations
