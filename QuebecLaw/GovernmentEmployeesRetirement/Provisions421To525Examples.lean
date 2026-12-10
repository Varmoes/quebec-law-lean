import QuebecLaw.GovernmentEmployeesRetirement.Provisions421To525

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions421To525

example : judgePensionTransferAmount 250 400 = 400 := rfl

example : ¬ pensionCommitteeQuorum True 6 8 := by
  simp [pensionCommitteeQuorum]

example : pensionCommitteeQuorum True 7 7 := by
  simp [pensionCommitteeQuorum]

example : ¬ pensionCommitteeChairVote True True := by
  simp [pensionCommitteeChairVote]

example : ¬ arbitrationApplicationDeadline 91 := by
  simp [arbitrationApplicationDeadline]

example : deferredSalaryAgreementGate True True 54 := by
  simp [deferredSalaryAgreementGate]

example : ¬ teachingPreRetirementCoverage True True 499 1000 := by
  simp [teachingPreRetirementCoverage]

example : ¬ inApplicableEdition False (arbitrationApplicationDeadline 90) := by
  simp [inApplicableEdition]

end QuebecLaw.GovernmentEmployeesRetirement.Provisions421To525
