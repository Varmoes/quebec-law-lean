import QuebecLaw.Property.ServitudeExtinctionAndEmphyteusis

namespace QuebecLaw.Property

example : article1191_servitudeExtinguished False False False False True :=
  Or.inr (Or.inr (Or.inr (Or.inr trivial)))

example : article1192_prescriptionStart (some 5) (some 7) .continuous = some 7 := rfl

example : article1193_modePrescribedOnSameBasis True := trivial

example : article1194_changeInLandDoesNotStopPrescription True True := trivial

example : article1195_emphyteusisRequirements .will True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ article1196_coEmphyteusisRules True False := fun rules => rules.2

example : article1197_effectiveTerm (some 9) = none := rfl

example : article1197_effectiveTerm (some 10) = some 10 := rfl

example : article1197_effectiveTerm (some 101) = some 100 := rfl

example : article1198_renewalWithoutNewImprovementsBeyondUsefulDisbursements False True :=
  Or.inr trivial

example : ¬ article1199_creditorMaySeizeAndSellDebtorRights True False .ofOwner := id

example : ¬ article1200_emphyteutaMayExerciseOwnershipRight True False True :=
  fun right => right.2.2 trivial

example : article1201_statementDuty True False False False := fun notExempted => (notExempted trivial).elim

example : ¬ article1202_fullPriceRemainsPayableOnPartialLoss True 10 9 :=
  fun price => (by decide : (9 : Nat) ≠ 10) (price trivial)

example : ¬ article1203_repairDuty True True False := fun duty => duty trivial

example : article1204_courtRemedyGround True True .additionalSecurity := ⟨trivial, trivial⟩

example : ¬ article1205_propertyChargeDuty True False := fun duty => duty trivial

example : article1206_ownerOwesSellerObligations (fun _ : Unit => True) (fun _ => True) :=
  fun _ => Iff.rfl

example : article1207_nonPaymentResiliationApplicationAvailable True True False False 90 :=
  ⟨trivial, trivial, Nat.le_refl _, id, id⟩

example : ¬ article1207_nonPaymentResiliationApplicationAvailable True True False True 90 :=
  fun meets => meets.2.2.2.2 trivial

example : article1208_emphyteusisTerminates .totalExpropriation := trivial

example : ¬ article1209_ownerRecoversFreeOfRightsAndChargesGrantedByEmphyteuta .agreedResiliation :=
  id

example : article1210_returnRequirements True True False := ⟨trivial, fun noLoss => noLoss trivial⟩

example : ¬ article1211_abandonmentAvailable False True False := fun available => available.2.2

end QuebecLaw.Property
