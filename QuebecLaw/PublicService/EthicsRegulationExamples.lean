import QuebecLaw.PublicService.EthicsRegulation

open QuebecLaw.PublicService.EthicsRegulation

example : obtainingInformationProhibited True False True := by simp [obtainingInformationProhibited]
example : ¬ mayAcceptBenefit True False := by simp [mayAcceptBenefit]
example : privateUseProhibited True True := by simp [privateUseProhibited]
example : priorPermissionRequired True True := by simp [priorPermissionRequired]
example : ¬ formerOfficerActingProhibited True True False := by simp [formerOfficerActingProhibited]
example : provisionalSuspensionNoticeComplies True True 2 := by simp [provisionalSuspensionNoticeComplies]
example : ¬ provisionalSuspensionNoticeComplies True True 3 := by simp [provisionalSuspensionNoticeComplies]

example :
    conflictDisclosureRecipient true true = some .executiveCouncilSecretaryGeneral := rfl

example : receivedBenefitDispositionComplies True False False True := by
  simp [receivedBenefitDispositionComplies]

example : ¬ outsidePositionPermitted True False True := by simp [outsidePositionPermitted]

example : formerServantDisclosureOrAdviceProhibited True True False False False := by
  simp [formerServantDisclosureOrAdviceProhibited]

example : ¬ formerSeniorOfficerEngagementProhibited True True True True True := by
  simp [formerSeniorOfficerEngagementProhibited]

example : formerSeniorOfficerInterventionProhibited True True True False False True := by
  simp [formerSeniorOfficerInterventionProhibited]

example : mustReportPostEmploymentViolation .french True False := by
  simp [mustReportPostEmploymentViolation]

example : ¬ mustReportPostEmploymentViolation .english True False := by
  simp [mustReportPostEmploymentViolation]

example : provisionalSuspensionNoticeSentOrGivenComplies True False True 2 := by
  simp [provisionalSuspensionNoticeSentOrGivenComplies, provisionalSuspensionNoticeComplies]

example : ordinaryStateAdministratorSuspensionAuthority true = .executiveCouncilSecretaryGeneral :=
  rfl

example : immediateUnpaidSuspensionAuthorized .executiveCouncilSecretaryGeneral True True True 30 :=
  by simp [immediateUnpaidSuspensionAuthorized]

example : ¬ immediateUnpaidSuspensionAuthorized .executiveCouncilSecretaryGeneral True True True 31 :=
  by simp [immediateUnpaidSuspensionAuthorized]

example : ¬ disciplinaryNoticeComplies True True True False True := by
  simp [disciplinaryNoticeComplies]

example : listedInSection13Schedule
    ⟨False, False, False, False, False, False, False, False, False, True, False, False⟩ := by
  simp [listedInSection13Schedule]
