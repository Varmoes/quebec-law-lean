import QuebecLaw.Obligations.ProtectionMandateFormation

namespace QuebecLaw.Obligations

example : article2166Formation true true true .notarialActEnMinute = false := rfl
example : article2166Formation true true false .witnessedActSatisfyingArticle2167 = true := rfl
example : (ProtectionMandateActivationFacts.mk true true false true true).article2166MayPerform =
    false := rfl
example : article2166_1MedicalDirectivePrevails true = true := rfl
example : article2166_1AccountsSpecified true 3 = true := rfl
example : article2166_1AccountsSpecified true 4 = false := rfl
example : article2166_1CourtMayDesignate .unableToAct = true := rfl
example : WitnessedProtectionMandateFacts.article2167MeetsModeledFormalities
    (WitnessedProtectionMandateFacts.mk true .priorSignatureAcknowledged true) = true := rfl
example : article2167_1InterimOrderPermitted false true false true = false := rfl
example : article2167_1InterimOrderPermitted true false false true = true := rfl
example : article2167_1ExistingAdministrationContinues true false = true := rfl
example : ProtectionMandateDecisionFacts.article2167_2MeetsModeledDuties
    (ProtectionMandateDecisionFacts.mk true true true true false false) = true := rfl
example : ProtectionMandateDecisionFacts.article2167_2MeetsModeledDuties
    (ProtectionMandateDecisionFacts.mk true true true true true false) = false := rfl
example : ProtectionMandateInvolvementFacts.article2167_3MeetsModeledDuties
    (ProtectionMandateInvolvementFacts.mk true true true true false false false) = false := rfl
example : article2167_4InventoryTimely 59 60 = true := rfl
example : article2167_4InventoryTimely 60 61 = false := rfl
example : article2167_5SuccessorInventoryExempt true true true = false := rfl
example : article2167_5SuccessorInventoryExempt true true false = true := rfl

end QuebecLaw.Obligations
