import QuebecLaw.CollectiveAgreementDecrees.CommitteeOversight

namespace QuebecLaw.CollectiveAgreementDecrees

example : complaintMustBeHeardAndConsidered True True False True := by
  simp [complaintMustBeHeardAndConsidered]

example : ¬ disclosureOfEmployeeIdentityProhibited True True := by
  simp [disclosureOfEmployeeIdentityProhibited]

example : ¬ verificationEntryAllowed True False True := by simp [verificationEntryAllowed]

example : ¬ investigatorMayUseCommissionerPower True True True := by
  simp [investigatorMayUseCommissionerPower]

example : correctiveMeasureConditions .acceptUndertaking True False True := by
  simp [correctiveMeasureConditions]

example : ¬ suspensionAndProvisionalAppointmentAllowed 121
    ⟨True, False, False, False, False⟩ True True := by
  simp [suspensionAndProvisionalAppointmentAllowed]

example : provisionalReportComplied 70 100 True True := by simp [provisionalReportComplied]

example : ¬ discretionaryProvisionalDecisionAllowed (.renew 91) True True True := by
  simp [discretionaryProvisionalDecisionAllowed]

example : immediateTerminationRequired True False := by simp [immediateTerminationRequired]

example : ¬ finalAccountComplied True True True False := by simp [finalAccountComplied]

example : provisionalRecourseBar .judicialReview True := by simp [provisionalRecourseBar]

example : ¬ annualReportAccountComplied True True False := by simp [annualReportAccountComplied]

end QuebecLaw.CollectiveAgreementDecrees
