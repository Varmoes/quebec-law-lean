import QuebecLaw.NaturalGasStorageAndPipelines.Provisions202To251

namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions202To251

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ recoveryCertificateMayIssue verified (.finalConfirmingDecision 29) True False := by
  simp [recoveryCertificateMayIssue, recoveryStageReady]
example : recoveryCertificateMayIssue verified (.finalConfirmingDecision 30) True False := by
  simp [recoveryCertificateMayIssue, recoveryStageReady, verified]
example : recoveryCertificateMayIssue verified .beforeOrdinaryRecoveryPoint True True := by
  simp [recoveryCertificateMayIssue, recoveryStageReady, verified]
example : prescribedFineWithinBounds verified .section203 false .second True 12000000 := by
  simp [prescribedFineWithinBounds, offenceSection, offenceMultiplier, baseFineBounds, verified]
example : ¬ prescribedFineWithinBounds verified .section203 false .second True 12000001 := by
  simp [prescribedFineWithinBounds, offenceSection, offenceMultiplier, baseFineBounds]
example : guaranteeFineAmount verified True 1000 100 := by
  simp [guaranteeFineAmount, verified]
example : pilotAuthorizationConditionsMet verified True True True True 60 24 := by
  simp [pilotAuthorizationConditionsMet, verified]
example : ¬ pilotAuthorizationConditionsMet verified True True True True 60 25 := by
  simp [pilotAuthorizationConditionsMet]
example : ¬ pilotLandAccessRequirementsMet verified True True True 5 29 := by
  simp [pilotLandAccessRequirementsMet]
example : pilotLandAccessRequirementsMet verified True True True 5 30 := by
  simp [pilotLandAccessRequirementsMet, verified]
example : ¬ protectedSubsurfaceActivityMayBeAllowed unverified True True True True := by
  simp [protectedSubsurfaceActivityMayBeAllowed, unverified]

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions202To251
