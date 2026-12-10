import QuebecLaw.CivilServiceSuperannuation.Provisions093To184

namespace QuebecLaw.CivilServiceSuperannuation.Provisions093To184

private def established : Applicability := ⟨True, True⟩
private def unknownPlanScope : Applicability := ⟨True, False⟩

example : annualizedSalaryBeforeLimit established 40000 2000 1 2 84000 := by
  simp [annualizedSalaryBeforeLimit, Applicability.verified, established]
example : ¬ annualizedSalaryBeforeLimit established 0 0 0 2 0 := by
  simp [annualizedSalaryBeforeLimit, Applicability.verified, established]
example : contributoryPeriod260Day established 130 1 2 := by
  simp [contributoryPeriod260Day, Applicability.verified, established]
example : ¬ averageSalaryFloor established 699999 := by
  simp [averageSalaryFloor, Applicability.verified, established]
example : averageSalaryFloor established 700000 := by
  simp [averageSalaryFloor, Applicability.verified, established]
example : ¬ averageSalaryFloor unknownPlanScope 700000 := by
  simp [averageSalaryFloor, Applicability.verified, unknownPlanScope]
example : childAgeAndStudyGate established 20 True True True := by
  simp [childAgeAndStudyGate, Applicability.verified, established]
example : ¬ childAgeAndStudyGate established 21 True True True := by
  simp [childAgeAndStudyGate, Applicability.verified, established]
example : ¬ validSpouseWaiverOrRevocation established True False True := by
  simp [validSpouseWaiverOrRevocation, Applicability.verified, established]

end QuebecLaw.CivilServiceSuperannuation.Provisions093To184
