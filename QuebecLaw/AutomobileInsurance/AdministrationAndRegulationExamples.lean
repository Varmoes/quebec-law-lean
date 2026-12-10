import QuebecLaw.AutomobileInsurance.AdministrationAndRegulation

namespace QuebecLaw.AutomobileInsurance.AdministrationAndRegulation

example : ¬ groupementBoardComplies True 14 := by simp [groupementBoardComplies]

example : ¬ groupementQuorumMet 12 6 := by simp [groupementQuorumMet]

example : assessmentShareComplies 20 100 25000 5000 := by simp [assessmentShareComplies]

example : directAgreementBindsInsurers True 50 100 30 := by
  simp [directAgreementBindsInsurers]

example : ¬ directAgreementBindsInsurers True 49 100 30 := by
  simp [directAgreementBindsInsurers]

end QuebecLaw.AutomobileInsurance.AdministrationAndRegulation
