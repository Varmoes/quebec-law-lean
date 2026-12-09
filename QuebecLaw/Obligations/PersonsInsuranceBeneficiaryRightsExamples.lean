import QuebecLaw.Obligations.PersonsInsuranceBeneficiaryRights

namespace QuebecLaw.Obligations

example : personsInsuranceFormsPartOfSuccession .sumPayableToBeneficiary = false := rfl
example : personsInsuranceFormsPartOfSuccession .contractTransferredToSubrogatedPolicyholder =
    false := rfl
example : personsInsuranceFormsPartOfSuccession .insuranceStipulatedPayableToSuccessionOrLegalSuccessors =
    true := rfl
example : article2456SuccessionRuleApplies .representationOfHeirs = false := rfl
example : article2456SuccessionRuleApplies .accretionAmongSubrogatedCoPolicyholders = true := rfl
example : article2457RightsExemptFromSeizure .descendant false = true := rfl
example : article2457RightsExemptFromSeizure .descendant true = false := rfl
example : article2458IrrevocabilityBindsPolicyholder true = true := rfl
example : article2458RightsExemptFromSeizure false = false := rfl
example : article2459DesignationEffect (.separationFromBedAndBoard none) = .preserved := rfl
example : article2459DesignationEffect (.separationFromBedAndBoard (some .revocable)) =
    .revocable := rfl
example : article2459DesignationEffect .civilUnionDissolutionOrNullity = .lapsed := rfl
example : article2460DispositionPermitted false = false := rfl
example : article2461OpposabilityEstablished false = false := rfl
example : article2461Priority (some 12) (some 10) = .second := rfl
example : article2461Priority (some 10) (some 10) = .undetermined := rfl
example : article2462GrantedExtent .assignment = .entire := rfl
example : article2462RevocationExtent .assignment .irrevocableBeneficiary = none := rfl
example : article2462RevocationExtent (.hypothec 15 2 1) .subrogatedPolicyholder =
    some (.cappedAt 18) := rfl

end QuebecLaw.Obligations
