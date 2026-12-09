import QuebecLaw.CharterRights.TribunalEnforcementAndFinalProvisions

namespace QuebecLaw.CharterRights

example : section130MoneyDecisionEnforceableFrom true (.courtOfQuebecFiling 7) = some 7 := rfl
example : section130HomologationDistrictEligible .principalBusinessEstablishment true true =
    false := rfl
example : section130OtherFinalDecisionEnforceableFrom 20 10 (some .uponNotification) = 10 := rfl
example : section130OtherDecisionExecutable true true = false := rfl
example : section131OrdinaryContemptGround true true true = false := rfl
example : section131SanctionWithinCaps .section121DisclosurePublicationOrReleaseBreach 5001 true =
    false := by decide
example : section131SanctionWithinCaps .ordinaryNoncompliance 50000 false = false := by decide
example : section132AppealAvailable true false = false := rfl
example : section133CivilProcedureAppealRulesApply true true = false := rfl
example : section134OffenceGroundRecognized .reprisalsOrAttemptUnderSection82 = true := rfl
example : section135DeemedPartyToOffence .employee .authorized true false = true := rfl
example : section136CostsBelongToCommission false true = false := rfl
example : section138MinisterOfJusticeAdministersCharter = true := rfl

example : scheduleOneOathCommitmentsSatisfied ⟨true, true, false, true⟩ = false := rfl
example : scheduleTwoOathCommitmentsSatisfied ⟨true, true, true, true⟩ = true := rfl
example : repealScheduleRepealsFormerProvision true true 95 = false := by decide
example : repealScheduleRepealsFormerProvision true true 96 = true := by decide
example : repealScheduleRepealsFormerProvision true false 96 = false := rfl

end QuebecLaw.CharterRights
