import QuebecLaw.Family.ParentalAuthority

namespace QuebecLaw.Family

example : respectOwedArt597 True 45 := trivial
example : ¬ childSubjectToParentalAuthorityArt598 False True := by
  simp [childSubjectToParentalAuthorityArt598]
example : ¬ exerciseViolenceFreeArt599 True True := by simp [exerciseViolenceFreeArt599]
example : exerciseArrangementArt600 (some .unableToExpressWill) = .byRemainingParent := rfl
example : delegationPermittedArt601 True .education := trivial
example : ¬ leavingDomicileBarredArt602 True False True := by simp [leavingDomicileBarredArt602]
example : ¬ consentPresumedArt603 True False := by simp [consentPresumedArt603]
example : ¬ servicesMayBeRequestedWithoutOtherConsentArt603_1 True True True False := by
  simp [servicesMayBeRequestedWithoutOtherConsentArt603_1]
example : authorityDecisionMeetsArt604 True True := ⟨trivial, trivial⟩
example : parentalSupervisionAndProportionalContributionArt605 True True := ⟨trivial, trivial⟩

example : deprivationRequiredArt606 False True False := by simp [deprivationRequiredArt606]
example : ¬ deprivationRequiredArt606 True False True := by simp [deprivationRequiredArt606]
example : narrowerWithdrawalAvailableArt606 False True := by simp [narrowerWithdrawalAvailableArt606]
example : ¬ tutorAppointmentArt607 True False := by simp [tutorAppointmentArt607]
example : ¬ deprivationExtendsToChildArt608 True False False := by
  simp [deprivationExtendsToChildArt608]
example : ¬ supportExemptionMayBeLiftedArt609 True False True := by
  simp [supportExemptionMayBeLiftedArt609]
example : ¬ restorationGateArt610 True True False := by simp [restorationGateArt610]

example : ¬ relationWithinArt611 (.parentsFormerSpouse True) .develop := id
example : defaultConsentGateArt611 9 False False := by simp [defaultConsentGateArt611]
example : ¬ defaultConsentGateArt611 14 False True := by simp [defaultConsentGateArt611]
example : courtMayMaintainOrDevelopArt611 13 True True False False := by
  simp [courtMayMaintainOrDevelopArt611, courtDeterminesRelationsArt611]
example : ¬ courtMayMaintainOrDevelopArt611 14 True True False True := by
  simp [courtMayMaintainOrDevelopArt611, courtDeterminesRelationsArt611]
example : ¬ writtenTermsGateArt611 (.child 13) True True := by simp [writtenTermsGateArt611]
example : childMayEndRelationsArt611 14 True := by simp [childMayEndRelationsArt611]

example : decisionMayBeReviewedArt612 True True := ⟨trivial, trivial⟩

end QuebecLaw.Family
