import QuebecLaw.HealthSystemGovernance.Schedules

namespace QuebecLaw.HealthSystemGovernance

example : 737 ∈ oathReferences := by decide

example : ¬ oathDutyStandard True False True := by simp [oathDutyStandard]

example : oathBarsDisclosure True True False := by simp [oathBarsDisclosure]

example : ¬ oathBarsDisclosure True True True := by simp [oathBarsDisclosure]

example : scheduleIIInstitutions.length = 17 := by decide

example : scheduleIILists "HÔPITAL MONT‑SINAÏ" := by
  unfold scheduleIILists scheduleIIInstitutions
  decide

end QuebecLaw.HealthSystemGovernance
