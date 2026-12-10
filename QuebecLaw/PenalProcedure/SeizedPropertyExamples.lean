import QuebecLaw.PenalProcedure.SeizedProperty

namespace QuebecLaw.PenalProcedure.SeizedProperty

example : ¬ confidentialityApplicationNoticeCompliant 16 1 True True True := by
  simp [confidentialityApplicationNoticeCompliant]

example : ¬ confidentialityOrderDispositionCompliant .someConfidential true .prosecutor False := by
  simp [confidentialityOrderDispositionCompliant, confidentialityDisposition,
    recipientByProceedingStatus]

example : ¬ confidentialityDecisionExecutable 14 False := by simp [confidentialityDecisionExecutable]

example : returnOrForfeitureOrderExecutable 10 True := by simp [returnOrForfeitureOrderExecutable]

example : ¬ originalRetentionAllowed 91 False False := by simp [originalRetentionAllowed]

example : ¬ furtherRetentionExtensionEligible True False True True := by
  simp [furtherRetentionExtensionEligible]

example : unknownRecipientTransferDestination true = .financeMinister := by decide

end QuebecLaw.PenalProcedure.SeizedProperty
