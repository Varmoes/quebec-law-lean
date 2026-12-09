import QuebecLaw.Family.AcquestAdministrationAndDissolution

namespace QuebecLaw.Family

example : acquestPropertyPowerArt461 True .privateProperty .enjoy := trivial

private def refusedAcquestGift : GratuitousAcquestDisposal where
  estate := .acquests
  interVivos := True
  gratuitous := True
  smallValue := False
  customaryPresent := False
  otherSpouseConsents := False
  consentCannotBeObtained := False
  refusalUnjustifiedInFamilyInterest := True
  courtAuthorized := False

example : ¬ gratuitousDisposalPassesArt462 refusedAcquestGift := by
  simp [gratuitousDisposalPassesArt462, refusedAcquestGift]

example : gratuitousDisposalPassesArt462
    { refusedAcquestGift with courtAuthorized := True } := by
  simp [gratuitousDisposalPassesArt462, refusedAcquestGift]

example : ¬ designationPreservedArt463 .retirementPension .beneficiary False := id
example : noPremiumCompensationArt463 True True := ⟨trivial, trivial⟩

example : ownDebtBindsEstateArt464 True .acquests := trivial
example : ¬ otherSpouseDebtExcludedArt464 True True True := by
  simp [otherSpouseDebtExcludedArt464]

example : dissolutionEffectsDateArt465 .divorceJudgment 20 10 true = 10 := rfl
example : dissolutionEffectsDateArt465 .divorceJudgment 20 10 false = 20 := rfl
example : dissolutionEffectsDateArt465 .death 20 10 true = 20 := rfl

example : ¬ cessationDateCanApplyArt466 True True True False := by
  simp [cessationDateCanApplyArt466]

example : retainsPrivatePropertyArt467 True ∧ electionAvailableArt467 True .renounce :=
  ⟨trivial, trivial⟩

example : acceptanceFormRecognizedArt468 .tacit := trivial
example : ¬ interferenceBlocksReceiptArt468 True True False := by
  simp [interferenceBlocksReceiptArt468]
example : interferenceBlocksReceiptArt468 True False False := by
  simp [interferenceBlocksReceiptArt468]

example : renunciationRecordedInTimeArt469 .notarialActEnMinute (some 366) 366 :=
  ⟨366, rfl, Nat.le_refl _⟩
example : deemedAcceptanceArt469 367 366 none := by
  simp [deemedAcceptanceArt469]

example : creditorMayApplyArt470 True True := ⟨trivial, trivial⟩
example : ¬ creditorAcceptanceWithinLimitsArt470 True True True 51 50 := by
  simp [creditorAcceptanceWithinLimitsArt470]

example : shareForfeitedArt471 False True False False := by
  simp [shareForfeitedArt471]

example : electionIrrevocableArt472 .renounce ∧ renunciationMayBeAnnulledArt472 True False :=
  ⟨trivial, Or.inl trivial⟩

example : heirsMayElectArt473 True True := ⟨trivial, trivial⟩
example : ¬ liquidationRuleAppliesToHeirsArt473 True True := by
  simp [liquidationRuleAppliesToHeirsArt473]
example : ¬ soleAcceptingHeirShareWithinLimitArt473 31 30 := by
  simp [soleAcceptingHeirShareWithinLimitArt473]
example : survivorRenunciationOpposableArt473 True True True := ⟨trivial, trivial, trivial⟩

example : heirsRenunciationTimelyArt474 True 10 375 375 := by
  simp [heirsRenunciationTimelyArt474]
example : ¬ heirsRenunciationTimelyArt474 True 10 376 375 := by
  simp [heirsRenunciationTimelyArt474]

end QuebecLaw.Family
