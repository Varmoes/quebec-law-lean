import QuebecLaw.Obligations.InsuranceClassification

namespace QuebecLaw.Obligations

example : (InsuranceContractClassificationFacts.mk true true true).article2389MeetsDefinition =
    true := rfl
example : (InsuranceContractClassificationFacts.mk false true true).article2389MeetsDefinition =
    false := rfl
example : article2390MarineInsuranceObject true = true := rfl
example : CivilCodeInsuranceKind.nonMarine .persons ≠ .nonMarine .damage := by decide
example : article2392GroupPersonCovered true .specifiedGroupParticipant = true := rfl
example : article2392GroupPersonCovered true (.familyMemberOrDependant false) = false := rfl
example : article2392GroupPersonCovered false .specifiedGroupParticipant = false := rfl
example : article2393AgreedAmountGuaranteed .death false = true := rfl
example : article2393AgreedAmountGuaranteed .survivesSpecifiedPeriod false = false := rfl
example : article2393AnnuityTreatment true .fixedTerm =
    .lifeInsuranceAndAnnuityRulesWithInsuranceUnseizabilityPriority := rfl
example : article2393AnnuityTreatment false .fixedTerm = .noAssimilationEstablished := rfl
example : article2394RulesForAccessory .life .accidentOrSickness = some .life := rfl
example : article2394RulesForAccessory .accidentOrSickness .life = some .accidentOrSickness := rfl
example : article2394RulesForAccessory .life .other = none := rfl
example : article2395DamageInsuranceObject false = false := rfl
example : article2396DamageInsuranceKind .indemnityForMaterialLoss = .property := rfl
example : article2396DamageInsuranceKind .protectionFromPecuniaryConsequencesOfReparationToAnother =
    .liability := rfl
example : article2397ReinsuranceContractHasEffectFor .reinsurer = true := rfl
example : article2397ReinsuranceContractHasEffectFor .other = false := rfl

end QuebecLaw.Obligations
