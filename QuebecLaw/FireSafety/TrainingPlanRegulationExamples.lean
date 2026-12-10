import QuebecLaw.FireSafety.TrainingPlanRegulation

namespace QuebecLaw.FireSafety.TrainingPlanRegulation

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : certificateConditionsMet verified .officierI False True False True False False := by
  simp [certificateConditionsMet, schoolOfferedCertificate, verified]

example : ¬ certificateConditionsMet verified .officierI True False False True False False := by
  simp [certificateConditionsMet, schoolOfferedCertificate]

example : ¬ pompierIProgramMinimumMet verified True 254 := by
  simp [pompierIProgramMinimumMet]

example : pompierIExamCountsMet verified 8 3 := by
  simp [pompierIExamCountsMet, verified]

example : ¬ pompierIExamCountsMet verified 9 3 := by
  simp [pompierIExamCountsMet]

example : ¬ pompierIIAcademicAdmissionMet verified ⟨False, True, False, True, False⟩ := by
  simp [pompierIIAcademicAdmissionMet]

example : officierNonUrbainAcademicAdmissionMet verified ⟨False, True, False, True, False⟩ := by
  simp [officierNonUrbainAcademicAdmissionMet, verified]

example : ¬ schoolCoursePassingRequirementsMet verified .autosauvetage True False [] [100] := by
  simp [schoolCoursePassingRequirementsMet]

example : examinationReviewApplicationTimely verified True True 60 := by
  simp [examinationReviewApplicationTimely, verified]

example : ¬ examinationReviewApplicationTimely verified True True 61 := by
  simp [examinationReviewApplicationTimely]

example : ¬ renewedApprovalApplicationAllowed verified True False 2 := by
  simp [renewedApprovalApplicationAllowed]

example : renewedApprovalApplicationAllowed verified True True 2 := by
  simp [renewedApprovalApplicationAllowed, verified]

example : ¬ equivalenceDecisionNoticeTimely verified True True False 90 := by
  simp [equivalenceDecisionNoticeTimely]

example : ¬ approvalDecisionNotificationTimely unverified True 120 := by
  simp [approvalDecisionNotificationTimely, unverified]

end QuebecLaw.FireSafety.TrainingPlanRegulation
