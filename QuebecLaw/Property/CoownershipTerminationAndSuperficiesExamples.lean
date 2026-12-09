import QuebecLaw.Property.CoownershipTerminationAndSuperficies

namespace QuebecLaw.Property

example : article1098DecisionApproved .changeDestination ⟨3, 4, 90, 100⟩ = true := by decide
example : article1098DecisionApproved .changeDestination ⟨3, 4, 89, 100⟩ = false := by decide
example : article1098DecisionApproved .changeDestination ⟨2, 4, 90, 100⟩ = false := by decide
example : article1099AdjustedVoteTotal 100 10 = some 90 := by decide
example : article1100AlterationWithoutGeneralMeeting ⟨true, true, true, true, false⟩ = false := rfl
example : article1101StipulationDeemedUnwritten true = true := rfl
example : article1102DecisionWithoutEffect false true true = false := rfl
example : article1102_1RecordSentOnTime .minutes true 30 = true := by decide
example : article1102_1RecordSentOnTime .writtenResolution true 31 = false := by decide
example : article1103ChallengeAvailable true .voteCountingError 91 = false := by decide
example : article1103_1CourtOrderAvailable true true false = false := rfl
example : article1104BoardCallTimely true true 90 = true := by decide
example : article1104CoownerMayCall true true true 91 = true := by decide
example : article1105AuditRequired true 40 100 = true := by decide
example : article1105AuditRequired true 39 100 = false := by decide
example : article1106AccountantMayRequireInformation true false = false := rfl
example : article1106_1DeliverySatisfiesRequirements true 30 ⟨true, false, false, true, true, true, true⟩
    = true := by decide
example : article1106_1DeliverySatisfiesRequirements true 30 ⟨true, true, false, true, true, true, true⟩
    = false := by decide
example : article1107NewBoardMayTerminateWithoutPenalty true true true true 61 = false := by decide
example : article1108TerminationDecisionRequirements ⟨3, 4, 90, 100⟩ true true true false
    = false := by decide
example : article1109LiquidatorSeized .coownersObligationsInImmovable true = true := rfl

example : article1110OriginRecognized .transferOfRightOfAccession = true := rfl
example : article1111NecessaryServitudeApplies true true false = false := rfl
example : article1112PartyBearsCharge true = true := rfl
example : article1113DurationRecognized .perpetual = true := rfl
example : article1114SuperficiesTerminated true true false false = false := rfl
example : article1115TotalLossTerminates .divisionOfOwnershipSubject true = true := by decide
example : article1115TotalLossTerminates .transferOfRightOfAccession true = false := by decide
example : article1115ExpropriationTerminates .subsoil = false := rfl
example : article1116SuperficiaryMayElect true 500 500 = true := by decide
example : article1116SuperficiaryMayElect true 499 500 = false := by decide
example : article1117SubsoilOwnerRetainsImprovements true (some 90) 91 = false := by decide
example : article1117SubsoilOwnerRetainsImprovements true none 91 = true := by decide
example : article1118JudgmentHasEffectOfTitle true = true := rfl

end QuebecLaw.Property
