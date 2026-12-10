import QuebecLaw.FinancialCooperatives.GroupInterventionAndWindingUp

open QuebecLaw.FinancialCooperatives.GroupInterventionAndWindingUp

example : ¬ federationInterventionNoticeComplies 23 True := by
  simp [federationInterventionNoticeComplies]

example : federationInterventionNoticeComplies 24 True := by
  simp [federationInterventionNoticeComplies]

example : ¬ groupCooperativeDissolutionRouteAvailable False True True False := by
  simp [groupCooperativeDissolutionRouteAvailable]

example : jointWindingUpApprovalThresholdsMet 3 4 75 100 := by
  simp [jointWindingUpApprovalThresholdsMet]

example : ¬ jointWindingUpApprovalThresholdsMet 3 4 74 100 := by
  simp [jointWindingUpApprovalThresholdsMet]

example : ¬ liquidatorForfeitsOffice False False True := by
  simp [liquidatorForfeitsOffice]
