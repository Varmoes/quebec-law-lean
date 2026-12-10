import QuebecLaw.HealthInformation.ApplicationSafeguards

namespace QuebecLaw.HealthInformation.ApplicationSafeguards

example : technologyEntryComplete10 ⟨true, true, true, false, false, true, false⟩ =
    false := by decide
example : supplementRequired12 true true = true := by decide
example : supplementSufficient12 true false true = false := by decide
example : noticeRoute14 false true true = .publicOnly := by decide
example : noticeRoute14 false false true = .urgentPublicThenDirect := by decide
example : noticeDeliverySufficient14 .urgentPublicThenDirect false false true = false := by decide

private def incident : IncidentDescription := ⟨false, false, true, true, false, false, true⟩
private def entry : IncidentRegisterEntry := ⟨incident, true, true, true, false, false, false, true⟩

example : incidentEntryComplete15 entry = true := by decide
example : incidentEntryComplete15 {entry with seriousInjuryRisk := true} = false := by decide
example : minimumRetentionYears16 = 5 := rfl
example : transitionalScheduleIStatus17 20240630 false true true = false := by decide
example : transitionalScheduleIStatus17 20240701 true true true = false := by decide
example : temporaryPersonnelCategory18 20241130 false true = true := by decide
example : temporaryPersonnelCategory18 20241201 true true = false := by decide

end QuebecLaw.HealthInformation.ApplicationSafeguards
