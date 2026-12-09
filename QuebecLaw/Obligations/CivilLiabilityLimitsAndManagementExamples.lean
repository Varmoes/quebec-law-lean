import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

example : Article1473SafetyDefectProof.establishesDefense ⟨true, false, false, false⟩ =
    true := rfl
example : Article1473SafetyDefectProof.establishesDefense ⟨false, true, false, false⟩ =
    true := rfl
example : Article1473SafetyDefectProof.establishesDefense ⟨false, false, true, false⟩ =
    false := rfl
example : Article1473SafetyDefectProof.establishesDefense ⟨false, false, false, true⟩ =
    false := rfl
example : Article1473SafetyDefectProof.establishesDefense ⟨false, false, true, true⟩ =
    true := rfl

example : article1474BarsLimitation .material .intentional = true := rfl
example : article1474BarsLimitation .material .gross = true := rfl
example : article1474BarsLimitation .material .neitherIntentionalNorGross = false := rfl
example : article1474BarsLimitation .bodily .neitherIntentionalNorGross = true := rfl
example : article1474BarsLimitation .moral .neitherIntentionalNorGross = true := rfl

example : article1475NoticeKnowledgeCondition false = false := rfl
example : article1475NoticeKnowledgeCondition true = true := rfl

example : article1476ThirdPersonNoticeEffect false = .noExclusionOrLimitation := rfl
example : article1476ThirdPersonNoticeEffect true = .noExclusionOrLimitationButDisclosesDanger :=
  rfl
example : article1477RiskAssumptionWaivesRecourse = false := rfl

example : article1478ProportionalShare 4 [3, 1] = some ⟨4, 8⟩ := by decide
example : article1478ProportionalShare 0 [0, 0] = none := by decide

example : article1479ReparableInjuryInCents 9500 1500 = 8000 := by decide
example : article1479ReparableInjuryInCents 9500 0 = 9500 := by decide

example : article1480SolidaryLiability .severalParticipantsInInjuriousCollectiveWrong true =
    true := rfl
example : article1480SolidaryLiability .separateFaultsBySeveralPersonsEachPossiblyCausal true =
    true := rfl
example : article1480SolidaryLiability .severalParticipantsInInjuriousCollectiveWrong false =
    false := rfl
example : article1480SolidaryLiability .other true = false := rfl

example : article1481ExtraShareInCents 1000 3 true = some ⟨1000, 3⟩ := by decide
example : article1481ExtraShareInCents 1000 0 true = none := by decide
example : article1481ExtraShareInCents 1000 3 false = none := by decide

example : Article1482ManagementFacts.qualifies ⟨true, true, true, true, true, .unawareOfManagement⟩ =
    true := rfl
example : Article1482ManagementFacts.qualifies
    ⟨true, true, true, true, true, .knewButUnableToAppointMandataryOrOtherwiseProvide⟩ =
    true := rfl
example : Article1482ManagementFacts.qualifies ⟨true, true, true, true, true, .knewAndAbleToProvide⟩ =
    false := rfl
example : Article1482ManagementFacts.qualifies ⟨true, true, false, true, true, .unawareOfManagement⟩ =
    false := rfl
example : Article1482ManagementFacts.qualifies ⟨true, true, true, true, false, .unawareOfManagement⟩ =
    false := rfl

end QuebecLaw.Obligations
