import QuebecLaw.HighwaySafety.LicenceConditions

namespace QuebecLaw.HighwaySafety.LicenceConditions

example : mustRefuseLicence ⟨False, True, True, False, False, False⟩ True :=
  Or.inr (Or.inr (Or.inl trivial))

example : ¬ visitingLicenceRequirementsMet True True True True := by
  unfold visitingLicenceRequirementsMet
  decide

example : ¬ ordinaryNonresidentRoute True False True := by
  unfold ordinaryNonresidentRoute
  decide

example : ¬ internationalPermitRoute True True False := by
  unfold internationalPermitRoute
  decide

example : domesticSpecialClass .motorcycle = false := rfl
example : foreignSpecialClassRequiresExam .motorcycle = true := rfl
example : domesticLicenceRoute True True True .expiredLessThanThreeYears :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ foreignVerifiedLicenceRoute True True False .valid := by
  unfold foreignVerifiedLicenceRoute
  decide

example : ¬ assignmentLicenceDutyExemption True True := by
  unfold assignmentLicenceDutyExemption
  decide

example : ¬ exchangedLicenceMustBeProbationary .other True := by
  unfold exchangedLicenceMustBeProbationary
  decide

example : ¬ drivingBarredAfterPaymentDefault True True False True False := by
  unfold drivingBarredAfterPaymentDefault
  decide

example : ¬ quebecSameClassHoldingsComply 1 1 0 := by
  unfold quebecSameClassHoldingsComply
  decide

example : ¬ multipleLicenceHoldingsProhibited 19881231 False True True 1 0 1 := by
  unfold multipleLicenceHoldingsProhibited
  decide

example : multipleLicenceHoldingsProhibited 19890101 False True True 1 0 1 := by
  unfold multipleLicenceHoldingsProhibited
  decide

example : ¬ multipleLicenceHoldingsProhibited 20260101 True True True 1 0 1 := by
  unfold multipleLicenceHoldingsProhibited
  decide

example : mustCarryLicence False True := Or.inr trivial

end QuebecLaw.HighwaySafety.LicenceConditions
