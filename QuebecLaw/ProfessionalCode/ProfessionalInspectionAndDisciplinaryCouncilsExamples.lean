import QuebecLaw.ProfessionalCode.ProfessionalInspectionAndDisciplinaryCouncils

namespace QuebecLaw.ProfessionalCode.ProfessionalInspectionAndDisciplinaryCouncils

example : inspectionCommitteeQuorumMet 3 none True := by simp [inspectionCommitteeQuorumMet]
example : ¬ inspectionCommitteeQuorumMet 3 (some 4) True := by
  change ¬ (max 3 4 ≤ 3 ∧ True)
  decide
example : ¬ inspectionCommitteeQuorumMet 4 (some 4) False := by simp [inspectionCommitteeQuorumMet]
example : ¬ chairEligible 9 True True := by simp [chairEligible]
example : ¬ disciplinaryComplaintAdmissible True True False True := by
  simp [disciplinaryComplaintAdmissible]
example : councilMemberHoldoverApplies True False := by simp [councilMemberHoldoverApplies]
example : ¬ remainingPanelMayProceed True True False := by simp [remainingPanelMayProceed]

end QuebecLaw.ProfessionalCode.ProfessionalInspectionAndDisciplinaryCouncils
