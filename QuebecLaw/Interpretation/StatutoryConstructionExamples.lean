import QuebecLaw.Interpretation.StatutoryConstruction

namespace QuebecLaw.Interpretation

example : section38OtherRuleNotExcludedForOmission true false = false := rfl
example : section39StatuteClass false = .publicStatute := rfl
example : section39Consequence .privateStatute = .mustBePleaded := rfl
example : section40PreambleIncludedAndInformsPurportAndObject true = true := rfl
example : section40FrenchStatusCondition true true = false := rfl
example : section40_1FrenchLanguageRightRespected true true = false := rfl
example : section40_2PresumedToPermitFrenchAlone true = true := rfl
example : section40_3FrenchPromotingConstruction false = false := rfl
example : Section41DeemedPurpose.remedyInjustice ∈ section41DeemedPurposes := by decide
example : section41ConstructionCompliant ⟨true, true, false⟩ = false := rfl
example : section41_1WholeActConstructionCompliant true false = false := rfl
example : section41_2GroundCannotJustifyRefusal .obscurity = true := rfl
example : section41_3NullityFollows true false = true := rfl
example : section41_4ContractualDerogationInvalid true true = true := rfl
example : section42StateRightsAffected true false = false := rfl
example : section42ThirdPersonRightsProtected true true = false := rfl
example : section43SectionReferenceIsInternal true true false = true := rfl
example : section44SectionWithinReferencedRange .eq .lt = true := rfl
example : section44SectionWithinReferencedRange .gt .eq = true := rfl
example : section44SectionWithinReferencedRange .gt .gt = false := rfl
example : section45NullificationBarApplies true true .validating = true := rfl

end QuebecLaw.Interpretation
