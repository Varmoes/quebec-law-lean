import Std.Internal.Rat

open Std.Internal

namespace QuebecLaw.Property

def article1001RightOfWayExtinguished (stillNecessary : Bool) : Bool :=
  !stillNecessary

def article1001FutureIndemnityPaymentsEnd
    (rightOfWayExtinguished periodicIndemnityPayments : Bool) : Bool :=
  rightOfWayExtinguished && periodicIndemnityPayments

def article1002OwnerMayFenceAtOwnExpense (owner bearsExpense : Bool) : Bool :=
  owner && bearsExpense

def article1002OwnerMayRequireBoundaryFence
    (owner onDividingLine equalPortionsOrCommonExpense suitableToLocationAndUse : Bool) : Bool :=
  owner && onDividingLine && equalPortionsOrCommonExpense && suitableToLocationAndUse

def article1003FencePresumedCommon (onDividingLine : Bool) : Bool :=
  onDividingLine

def article1003WallPortionPresumedCommon
    (supportsBuildingsOnBothSides withinPointOfDisjunction : Bool) : Bool :=
  supportsBuildingsOnBothSides && withinPointOfDisjunction

/-- Monetary inputs are exact values in a common unit. An absent land cost is zero. -/
def article1004PrivateWallMayBecomeCommon
    (privateWall directlyAdjacentToDividingLine : Bool)
    (payment sectionCostAtAcquisition groundValue : Rat) : Bool :=
  privateWall && directlyAdjacentToDividingLine &&
    decide (payment = (sectionCostAtAcquisition + groundValue) / 2)

inductive CommonWallConstructionRoute where
  | proceedByAgreement
  | mayApplyToCourt
  | agreementRequired
  deriving DecidableEq, Repr

def article1005ConstructionRoute (agreedOnMethod disagreedOnMethod : Bool) :
    CommonWallConstructionRoute :=
  if agreedOnMethod then .proceedByAgreement
  else if disagreedOnMethod then .mayApplyToCourt
  else .agreementRequired

def article1006ProportionalExpense (expense shareOfRight : Rat) : Rat :=
  expense * shareOfRight

def article1006RenunciationEffective
    (doesNotUseWall filedNoticeAtLandRegistry sentCopyWithoutDelayToOtherOwners : Bool) : Bool :=
  doesNotUseWall && filedNoticeAtLandRegistry && sentCopyWithoutDelayToOtherOwners

inductive WallHeighteningRoute where
  | expertAssessmentRequired
  | heighteningAtOwnExpense
  | rebuildAtOwnExpenseWithAddedThicknessOnOwnSide
  deriving DecidableEq, Repr

def article1007HeighteningRoute (expertAssessmentCanSupport : Option Bool) : WallHeighteningRoute :=
  match expertAssessmentCanSupport with
  | none => .expertAssessmentRequired
  | some true => .heighteningAtOwnExpense
  | some false => .rebuildAtOwnExpenseWithAddedThicknessOnOwnSide

def article1007HeighteningIndemnity (heighteningCost : Rat) : Rat :=
  heighteningCost / 6

def article1008HeightenedPartBelongsToBuilder (builtHeightenedPart : Bool) : Bool :=
  builtHeightenedPart

def article1008MayAcquireCommonRightInHeightenedPart
    (isNeighbour contributedToHeightening : Bool)
    (payment heighteningOrRebuildingCost additionalGroundValue indemnityReceived : Rat) : Bool :=
  isNeighbour && !contributedToHeightening &&
    decide (payment = (heighteningOrRebuildingCost + additionalGroundValue) / 2 + indemnityReceived)

/-- Article 1009 names these principal modalities. -/
inductive PrincipalOwnershipModality where
  | coOwnership
  | superficies
  deriving DecidableEq, Repr

inductive CoOwnershipForm where
  | undivided
  | divided
  deriving DecidableEq, Repr

def article1010CoOwnershipForm
    (concurrentOwnersEachWithShare physicalDivision privateAndCommonFractions : Bool) :
    Option CoOwnershipForm :=
  if !concurrentOwnersEachWithShare then none
  else if !physicalDivision then some .undivided
  else if privateAndCommonFractions then some .divided
  else none

end QuebecLaw.Property
