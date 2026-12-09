import QuebecLaw.Successions.LegacyEffectsAndRevocation

namespace QuebecLaw.Successions

example : witnessLegacyAmountWithoutEffect (.testamentaryLiquidatorOrAdministrator 40)
    true 100 = 60 := rfl
example : witnessLegacyAmountWithoutEffect .other true 100 = 100 := rfl
example : otherWillProvisionsUnaffectedByWitnessLegacy = true := rfl
example : legacyWithoutEffectUnderCareSettingRule .coveredCareOrLodgingRole true false true =
    false := rfl
example : legacyWithoutEffectUnderCareSettingRule .memberOfFosterFamily false true true =
    true := rfl
example : legacyOfAnothersPropertyWithoutEffect true true = false := rfl
example : premadeSpousalLegacyRevoked (.marriageOrCivilUnionDeclaredNull false) true false =
    false := rfl
example : premadeSpousalLegacyRevoked .divorce true false = true := rfl
example : spousalLiquidatorDesignationRevokedWithLegacy true true = true := rfl
example : subsequentWillExpresslyRevokes true true = true := rfl
example : earlierAndLaterWillMustHaveSameFormForRevocation = false := rfl
example : physicalInterferenceRevokesWill .notarial .destruction true = false := rfl
example : physicalInterferenceRevokesWill .holograph .destruction true = true := rfl
example : erasureRevokesLegacy .witnessed true false = false := rfl
example : knownDestructionOrLossRevokesWill true false = false := rfl
example : subsequentProvisionTacitlyRevokesInconsistentPart true true = true := rfl
example : alienatedBequestRevoked (.forced true) false false false = false := rfl
example : alienatedBequestRevoked .exchange false true false = true := rfl
example : originalTestamentaryProvisionRevives .tacit true false true = true := rfl
example : originalTestamentaryProvisionRevives .express true false false = false := rfl
example : LegacyChargeCourtReview.courtMayRevokeOrModify
    ⟨true, true, true, false, true, true, true⟩ = false := rfl
example : LegacyChargeCourtReview.courtMayRevokeOrModify
    ⟨true, true, true, true, true, true, true⟩ = true := rfl

end QuebecLaw.Successions
