import QuebecLaw.Property.CommonWallsAndOwnershipModalities

open QuebecLaw.Property

example : article1001RightOfWayExtinguished false = true := rfl
example : article1001FutureIndemnityPaymentsEnd true false = false := rfl
example : article1002OwnerMayFenceAtOwnExpense true true = true := rfl
example : article1002OwnerMayRequireBoundaryFence true false true true = false := rfl
example : article1003FencePresumedCommon true = true := rfl
example : article1003WallPortionPresumedCommon true false = false := rfl
example : article1004PrivateWallMayBecomeCommon true true (5 / 2) 4 1 = true := by decide
example : article1005ConstructionRoute false true = .mayApplyToCourt := rfl
example : article1006ProportionalExpense 12 (1 / 4) = 3 := by decide
example : article1006RenunciationEffective true true false = false := rfl
example : article1007HeighteningRoute (some false) =
    .rebuildAtOwnExpenseWithAddedThicknessOnOwnSide := rfl
example : article1007HeighteningIndemnity 5 = 5 / 6 := rfl
example : article1008HeightenedPartBelongsToBuilder true = true := rfl
example : article1008MayAcquireCommonRightInHeightenedPart true false (7 / 2) 3 2 1 = true := by
  decide
example : PrincipalOwnershipModality.coOwnership ≠ .superficies := by decide
example : article1010CoOwnershipForm true false false = some .undivided := rfl
example : article1010CoOwnershipForm true true true = some .divided := rfl
example : article1010CoOwnershipForm true true false = none := rfl
