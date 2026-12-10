import QuebecLaw.HighwaySafety.ImpoundmentNoticeAndCustody

namespace QuebecLaw.HighwaySafety.ImpoundmentNoticeAndCustody

private def facts : ImpoundmentFacts := ⟨true, true, false, some 160, false, false⟩

example : initialImpoundmentDays facts = some 30 := by decide
example : initialImpoundmentDays { facts with approvedBreathAnalysis := some 159 } = none := by decide
example : initialImpoundmentDays { facts with coveredLocation := false } = none := by decide
example : initialImpoundmentDays
    { facts with priorQualifyingCancellation := true, approvedBreathAnalysis := some 80 } =
    some 90 := by decide
example : initialImpoundmentDays
    { facts with priorQualifyingCancellation := true, approvedBreathAnalysis := none, qualifyingDrugImpairmentEvaluation := true } = some 90 := by decide
example : seizureDuration (some 30) true = some 90 := rfl
example : seizureDuration none true = none := rfl
example : cancellationForImpoundment false true = true := by decide
example : seizureMinuteRecipients false true = [.driver, .custodian, .societe] := by decide
example : driverMustNotifyOwnerAndProvideMinute false = true := rfl
example : noticesComply true true false = false := by decide
example : personalPropertyMayBeRecovered true true false true false = false := by decide
example : heavyVehicleAssetMayBeRecovered true true (some .detachableAxle) = true := by decide
example : ownerTransferBarLifted false = false := rfl
example : custodianMayRetainForCharges true false = true := by decide
example : custodianMaySurrenderPossession false true false = false := by decide
example : custodianMaySurrenderPossession false true true = true := by decide

end QuebecLaw.HighwaySafety.ImpoundmentNoticeAndCustody
