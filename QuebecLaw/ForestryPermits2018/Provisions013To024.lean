import Std.Internal.Rat

namespace QuebecLaw.ForestryPermits2018.Provisions013To024

open Std.Internal (Rat)

/-- Date is a verified YYYYMMDD calendar date. Applicability also depends
    on which edition governs the facts after commencement. -/
structure OriginalEditionContext where
  date : Nat
  verifiedOriginalEdition : Prop

def OriginalEditionContext.applies (context : OriginalEditionContext) : Prop :=
  20180816 ≤ context.date ∧ context.verifiedOriginalEdition

inductive PermitDisposition where
  | suspended | cancelled | nonrenewalForPublicUtility | otherNonrenewal
  deriving DecidableEq, Repr

def adverseDisposition : PermitDisposition → Prop
  | .nonrenewalForPublicUtility => False
  | _ => True

/-- M.O. 2018-006, s. 13. The history covers sugar-bush permits held in
    the five years preceding the application. -/
def sugarBushHistoryEligible (context : OriginalEditionContext)
    (relevantHistory : List PermitDisposition) : Prop :=
  context.applies ∧ ∀ outcome ∈ relevantHistory, ¬ adverseDisposition outcome

/-- M.O. 2018-006, s. 14. Core written application and attachments. -/
def sugarBushApplicationCore (context : OriginalEditionContext)
    (writtenToMinister applicantDetails bushInventoryAndLocation infrastructureAndLocation
      activityDetails quotaOrWorkerDetailsIfApplicable : Prop) : Prop :=
  context.applies ∧ writtenToMinister ∧ applicantDetails ∧ bushInventoryAndLocation ∧
    infrastructureAndLocation ∧ activityDetails ∧ quotaOrWorkerDetailsIfApplicable

/-- M.O. 2018-006, s. 15. Discretion based on adverse history for any s. 73
    forestry permit. This provision has no express five-year limit. -/
def ministerialRefusalGround (context : OriginalEditionContext)
    (heldSection73Permit : Prop) (outcome : PermitDisposition) : Prop :=
  context.applies ∧ heldSection73Permit ∧ adverseDisposition outcome

/-- M.O. 2018-006, s. 16. Core permit fields, including conditional dues. -/
def sugarBushPermitCore (context : OriginalEditionContext)
    (permitNumberAndTerm holderDetails bushDetails authorizedActivities conditions
      noScalingRequired timberDuesStated : Prop) : Prop :=
  context.applies ∧ permitNumberAndTerm ∧ holderDetails ∧ bushDetails ∧
    authorizedActivities ∧ conditions ∧ (noScalingRequired → timberDuesStated)

/-- M.O. 2018-006, s. 17. Rate is the indexed, applicable Schedule 1
    unit rate. Area and amounts use rational values in hectares and dollars. -/
def annualBushDues (context : OriginalEditionContext)
    (areaHectares indexedZoneRate dues : Rat) : Prop :=
  context.applies ∧ 0 ≤ areaHectares ∧ 0 ≤ indexedZoneRate ∧
    dues = areaHectares * indexedZoneRate

/-- M.O. 2018-006, s. 18. The due dates are the applicable January 31
    and July 31 following receipt, as supplied by the caller. -/
def bushInstalmentsCompliant (context : OriginalEditionContext)
    (first second total : Rat) (meetsJanuaryDeadline meetsJulyDeadline : Prop) : Prop :=
  context.applies ∧ 0 ≤ first ∧ first = second ∧ first + second = total ∧
    meetsJanuaryDeadline ∧ meetsJulyDeadline

/-- M.O. 2018-006, s. 19. Due date and non-refundability for the assessed
    non-acericultural volume branch where scaling is not required. -/
def unscaledTimberDuesRule (context : OriginalEditionContext)
    (timberOutsideAcericulture scalingRequired : Prop) : Prop :=
  context.applies ∧ timberOutsideAcericulture ∧ ¬ scalingRequired

/-- M.O. 2018-006, s. 20. Timing and preservation of boundary marking. -/
def markingDutySatisfied (context : OriginalEditionContext)
    (bySixCalendarMonths visiblyMarked noTreeDamage staysVisibleUntilExpiry : Prop) : Prop :=
  context.applies ∧ bySixCalendarMonths ∧ visiblyMarked ∧ noTreeDamage ∧ staysVisibleUntilExpiry

/-- M.O. 2018-006, s. 21. Installation and use of sap infrastructure. -/
def infrastructureUseCompliant (context : OriginalEditionContext)
    (exclusiveSapPurpose confinedToNecessaryUse permitExpiredOrCancelled removed : Prop) : Prop :=
  context.applies ∧ exclusiveSapPurpose ∧ confinedToNecessaryUse ∧
    (permitExpiredOrCancelled → removed)

/-- M.O. 2018-006, s. 22. Sap waste prevention duty. -/
def sapWasteDutySatisfied (context : OriginalEditionContext)
    (harvestAndProcessingAvoidWaste : Prop) : Prop :=
  context.applies ∧ harvestAndProcessingAvoidWaste

/-- M.O. 2018-006, s. 23. Recovery and disposal of materials. -/
def materialDisposalDutySatisfied (context : OriginalEditionContext)
    (wornAndUnusedMaterialRecovered disposedSoBushRemainsClean : Prop) : Prop :=
  context.applies ∧ wornAndUnusedMaterialRecovered ∧ disposedSoBushRemainsClean

/-- M.O. 2018-006, s. 24(1)–(3) and the temporary reading in s. 58. Diameter is recorded in whole
    millimetres at the legally specified point. The date and yearly
    tapping facts must already be verified. -/
def mapleTappingQuantityCompliant (context : OriginalEditionContext)
    (withinJanuaryThroughApril soleAnnualTapping : Prop)
    (diameterMm tapholes : Nat) : Prop :=
  context.applies ∧ withinJanuaryThroughApril ∧ soleAnnualTapping ∧
    if context.date ≤ 20221231 then
      191 ≤ diameterMm ∧
        tapholes ≤ (if diameterMm < 391 then 1 else if diameterMm < 591 then 2
          else if diameterMm < 791 then 3 else 4)
    else
      231 ≤ diameterMm ∧ tapholes ≤ (if diameterMm < 391 then 1 else 2)

end QuebecLaw.ForestryPermits2018.Provisions013To024
