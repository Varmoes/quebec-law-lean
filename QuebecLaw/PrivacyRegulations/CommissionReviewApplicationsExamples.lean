import QuebecLaw.PrivacyRegulations.CommissionReviewApplications

namespace QuebecLaw.PrivacyRegulations.CommissionReviewApplications

example : deadlineExtended True False True := by simp [deadlineExtended]

example : ¬ deadlineExtended False False True := by simp [deadlineExtended]

example : reviewApplicationSupportComplies True (.failureToRespond True True True) := by
  simp [reviewApplicationSupportComplies]

example : ¬ reviewSignatureComplies True False True False := by simp [reviewSignatureComplies]

example : ¬ receiptNotificationsComply True True True True True False := by
  simp [receiptNotificationsComply]

end QuebecLaw.PrivacyRegulations.CommissionReviewApplications
