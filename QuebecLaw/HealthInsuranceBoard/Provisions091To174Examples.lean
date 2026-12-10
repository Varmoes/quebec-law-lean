import QuebecLaw.HealthInsuranceBoard.Provisions091To174

namespace QuebecLaw.HealthInsuranceBoard.Provisions091To174

example : pre2021EmployerPayrollRefundGate True True True 2020 499 500 := by
  simp [pre2021EmployerPayrollRefundGate]

example : ¬ pre2021EmployerPayrollRefundGate True True True 2021 499 500 := by
  simp [pre2021EmployerPayrollRefundGate]

example : ¬ pre2021EmployerPayrollRefundGate True True True 2020 500 500 := by
  simp [pre2021EmployerPayrollRefundGate]

example : drugInsurancePremiumLesserAmount True 700 650 650 := by
  unfold drugInsurancePremiumLesserAmount
  decide

example : spouseElectionTransfersPremium True True 565 565 0 := by
  simp [spouseElectionTransfersPremium]

example : ¬ informationDemandExcludesMedicalData True True True := by
  simp [informationDemandExcludesMedicalData]

example : prescriptionFundSupplementBounded True 80 20 100 20 := by
  simp [prescriptionFundSupplementBounded]

example : ¬ prescriptionFundSupplementBounded True 80 20 100 19 := by
  simp [prescriptionFundSupplementBounded]

end QuebecLaw.HealthInsuranceBoard.Provisions091To174
