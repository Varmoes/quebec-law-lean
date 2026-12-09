import QuebecLaw.Family.ParentalProjects

namespace QuebecLaw.Family

example : ¬ thirdPersonProjectFormedArt538 .solePerson True True False := by
  simp [thirdPersonProjectFormedArt538]
example : ¬ projectPreservesChildrenTogetherArt538 True False := by
  simp [projectPreservesChildrenTogetherArt538]

example : birthEstablishesFiliationArt538_1 True True := ⟨trivial, trivial⟩
example : uninterruptedPossessionOfStatusArt538_1 True True False False 24 := by
  simp [uninterruptedPossessionOfStatusArt538_1]
example : ¬ uninterruptedPossessionOfStatusArt538_1 True True True True 24 := by
  simp [uninterruptedPossessionOfStatusArt538_1]
example : otherParentFiliationArt538_1 True True False False True := by
  simp [otherParentFiliationArt538_1]

example : thirdPersonFiliationClaimBarredArt538_2 True True := ⟨trivial, trivial⟩

private def formerUnionAtDay300 : SpousalFiliationPresumptionFacts where
  childBornOfSpousesThirdPersonProject := True
  bornDuringUnion := False
  daysAfterUnionEnded := some 300
  subsequentUnionBeforeBirth := False
  daysAfterJudgmentOfSeparationFromBedAndBoard := none
  voluntarilyResumedCommunityOfLifeBeforeBirth := False
  childBornOfAssistedActivityAfterSpouseDeath := False

example : otherParentPresumedArt538_3 formerUnionAtDay300 := by
  simp [otherParentPresumedArt538_3, formerUnionAtDay300]
example : ¬ otherParentPresumedArt538_3
    { formerUnionAtDay300 with subsequentUnionBeforeBirth := True } := by
  simp [otherParentPresumedArt538_3, formerUnionAtDay300]
example : ¬ otherParentPresumedArt538_3
    { formerUnionAtDay300 with daysAfterUnionEnded := some 301 } := by
  simp [otherParentPresumedArt538_3, formerUnionAtDay300]

example : ¬ fallbackFiliationAvailableArt539 True True True False := by
  simp [fallbackFiliationAvailableArt539]
example : paternalRulesAssignedArt539_1 True True True := ⟨trivial, trivial, trivial⟩

example : surrogacyProjectFormedArt541_1 .spouses True True True := ⟨trivial, trivial, trivial⟩
example : agreementEligibilityArt541_2 True True True 21 := by simp [agreementEligibilityArt541_2]
example : ¬ agreementEligibilityArt541_2 True True True 20 := by simp [agreementEligibilityArt541_2]

example : expenseOrIncomeEntitlementArt541_3 False True True := Or.inr ⟨trivial, trivial⟩
example : reimbursementClaimBarredArt541_3 True True := ⟨trivial, trivial⟩

example : ¬ completionConsentArt541_4 True False True := by simp [completionConsentArt541_4]
example : termWithoutEffectArt541_5 .penaltyAimedAtObstructingFreeAndEnlightenedConsent := trivial

example : childClaimBarredArt541_6 True := trivial
example : ¬ birthParentClaimBarredArt541_6 True False := by simp [birthParentClaimBarredArt541_6]

example : quebecDomicileGateArt541_7 1 1 := by simp [quebecDomicileGateArt541_7]
example : ¬ quebecDomicileGateArt541_7 1 0 := by simp [quebecDomicileGateArt541_7]

example : unilateralTerminationArt541_8 True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : terminationWithoutFormalityArt541_8 True := trivial

example : ¬ consentMeetsRequirementsArt541_9 .notarialActEnMinute True True False False True := by
  simp [consentMeetsRequirementsArt541_9, consentFormAcceptedArt541_9]
example : consentMeetsRequirementsArt541_9 (.privateWriting True True True) True True False True True := by
  simp [consentMeetsRequirementsArt541_9, consentFormAcceptedArt541_9]

example : surrogacyPaymentExemptArt541_10 .expenseReimbursement True := trivial
example : ¬ surrogacyPaymentExemptArt541_10 .workIncomeLossCompensation True := by
  simp [surrogacyPaymentExemptArt541_10]

end QuebecLaw.Family
