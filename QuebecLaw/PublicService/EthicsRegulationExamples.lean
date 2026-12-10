import QuebecLaw.PublicService.EthicsRegulation

open QuebecLaw.PublicService.EthicsRegulation

example : obtainingInformationProhibited True False True := by simp [obtainingInformationProhibited]
example : ¬ mayAcceptBenefit True False := by simp [mayAcceptBenefit]
example : privateUseProhibited True True := by simp [privateUseProhibited]
example : priorPermissionRequired True True := by simp [priorPermissionRequired]
example : ¬ formerOfficerActingProhibited True True False := by simp [formerOfficerActingProhibited]
example : provisionalSuspensionNoticeComplies True True 2 := by simp [provisionalSuspensionNoticeComplies]
example : ¬ provisionalSuspensionNoticeComplies True True 3 := by simp [provisionalSuspensionNoticeComplies]
