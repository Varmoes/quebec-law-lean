import QuebecLaw.EnvironmentQuality.Batch136To180

namespace QuebecLaw.EnvironmentQuality.Batch136To180

example : ¬ attestationNotice31_33 True True 14 := by simp [attestationNotice31_33]
example : differentStandardGate31_37 True False True True True 15 := by simp [differentStandardGate31_37]
example : ¬ rehabilitationOrderGround31_43 True False False True True := by
  simp [rehabilitationOrderGround31_43]
example : rehabilitationOrderGround31_43 True False True True True := by
  simp [rehabilitationOrderGround31_43]
example : knownMinimumRetentionYear31_47_1 2025 (some 2029) = 2034 := rfl
example : ¬ workCompletionReport31_48 True True True True 91 := by simp [workCompletionReport31_48]
example : ¬ authorizationGate31_54_1 True True False := by simp [authorizationGate31_54_1]
example : requiredPublicProcess31_55 True True True True 10 := by simp [requiredPublicProcess31_55]
example : ¬ contaminationNoticeRequired31_58 True True True := by simp [contaminationNoticeRequired31_58]

end QuebecLaw.EnvironmentQuality.Batch136To180
