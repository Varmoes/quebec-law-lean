import QuebecLaw.PrivacyRegulations.ConfidentialityIncidents

namespace QuebecLaw.PrivacyRegulations.ConfidentialityIncidents

example : appliesOn ⟨.enterpriseOperator, true⟩ 20221228 = false := by decide
example : appliesOn ⟨.enterpriseOperator, true⟩ 20221229 = true := by decide
example : appliesOn ⟨.independentCandidate, true⟩ 20230921 = false := by decide
example : appliesOn ⟨.independentCandidate, true⟩ 20230922 = true := by decide
example : appliesOn ⟨.professionalOrder, false⟩ 20230922 = false := by decide
example : supplementRequired4 true true = true := by decide
example : supplementRequired4 false true = false := by decide
example : noticeRoute6 false false true true = .publicInsteadOfDirect := by decide
example : noticeRoute6 false false false true = .publicForUrgentHarmReductionThenDirect := by decide
example : noticeDeliverySufficient6 .publicForUrgentHarmReductionThenDirect false false true =
    false := by decide
example : noticeDeliverySufficient6 .publicInsteadOfDirect false false true = true := by decide

private def incident : IncidentDescription := ⟨false, false, true, true, false, false, true⟩

private def entry : IncidentRegisterEntry :=
  ⟨incident, true, true, true, false, false, false, true⟩

example : registerEntrySufficient7 entry = true := by decide
example : registerEntrySufficient7 { entry with seriousHarmRisk := true } = false := by decide
example : registerMinimumYears8 = 5 := rfl
example : registerMaintenanceSufficient8 false true = false := by decide

end QuebecLaw.PrivacyRegulations.ConfidentialityIncidents
