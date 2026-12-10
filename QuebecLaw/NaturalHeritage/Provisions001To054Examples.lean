import QuebecLaw.NaturalHeritage.Provisions001To054

open QuebecLaw.NaturalHeritage.Provisions001To054

example : ¬ protectedAreaRegisterEntryComplies True True True False True := by
  simp [protectedAreaRegisterEntryComplies]

example : ¬ setAsideGrantProhibited .commercialForestry True True False := by
  simp [setAsideGrantProhibited]

example : ¬ section13_1Applies True True False := by simp [section13_1Applies]

example : ¬ designatedActivityComplies True True True True := by simp [designatedActivityComplies]

example : designationMayFollowNotice 30 := by simp [designationMayFollowNotice]

example : ¬ designationMayFollowNotice 29 := by simp [designationMayFollowNotice]

example : ¬ preDecisionNoticeComplies True 14 := by simp [preDecisionNoticeComplies]

example : tribunalContestationTimely .refusal 30 := by simp [tribunalContestationTimely]

example : ¬ suspendsDecisionPendingContestation False True := by
  simp [suspendsDecisionPendingContestation]
