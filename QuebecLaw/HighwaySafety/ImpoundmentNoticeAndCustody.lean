namespace QuebecLaw.HighwaySafety.ImpoundmentNoticeAndCustody

structure ImpoundmentFacts where
  coveredLocation : Bool
  drivingOrInControl : Bool
  priorQualifyingCancellation : Bool
  approvedBreathAnalysis : Option Nat
  unexcusedRefusalOfQualifyingDemand : Bool
  qualifyingDrugImpairmentEvaluation : Bool

/-- Sections 209.2.1 and 209.2.1.1. Blood alcohol values are mg per 100 ml. -/
def initialImpoundmentDays (facts : ImpoundmentFacts) : Option Nat :=
  if !(facts.coveredLocation && facts.drivingOrInControl) then none
  else if facts.priorQualifyingCancellation then
    if (facts.approvedBreathAnalysis.any (fun level => decide (80 ≤ level))) ||
        facts.unexcusedRefusalOfQualifyingDemand || facts.qualifyingDrugImpairmentEvaluation then
      some 90
    else none
  else if facts.approvedBreathAnalysis.any (fun level => decide (160 ≤ level)) || facts.unexcusedRefusalOfQualifyingDemand then
    some 30
  else none

/-- Section 209.2.1.2 changes the duration of a qualifying Code seizure. -/
def seizureDuration (initialDays : Option Nat) (measureUnder202_0_1WithinTenYears : Bool) :
    Option Nat :=
  initialDays.map fun n => if measureUnder202_0_1WithinTenYears then 90 else n

/-- Section 209.2.1.3 extends cancellation to the specified suspension of the right to obtain. -/
def cancellationForImpoundment (qualifyingCancellation qualifyingSection180Suspension : Bool) :
    Bool :=
  qualifyingCancellation || qualifyingSection180Suspension

inductive Recipient
  | driver | owner | custodian | societe
  deriving DecidableEq

def seizureMinuteRecipients (ownerPresent societeRequested : Bool) : List Recipient :=
  [.driver, .custodian] ++ (if ownerPresent then [.owner] else []) ++
    (if societeRequested then [.societe] else [])

def driverMustNotifyOwnerAndProvideMinute (driverIsOwner : Bool) : Bool := !driverIsOwner

def noticesComply (officerMetSocieteDeadline officerUsedSocieteMethod
    societeUsedSection550Method : Bool) : Bool :=
  officerMetSocieteDeadline && officerUsedSocieteMethod && societeUsedSection550Method

def personalPropertyMayBeRecovered (ownerOrDriver presentInVehicle radarWarningDevice
    attachedOrIncorporated connectedWithOperation : Bool) : Bool :=
  ownerOrDriver && presentInVehicle && !radarWarningDevice && !attachedOrIncorporated &&
    !connectedWithOperation

inductive RecoverableAsset
  | merchandise | trailer | semiTrailer | detachableAxle | singleAxleTowingDolly

def heavyVehicleAssetMayBeRecovered (eligibleClaimant seizedVehicleOrCombination : Bool)
    (asset : Option RecoverableAsset) : Bool :=
  eligibleClaimant && seizedVehicleOrCombination && asset.isSome

def ownerTransferBarLifted (societeAuthorizedRecoveryUnder209_15 : Bool) : Bool :=
  societeAuthorizedRecoveryUnder209_15

def custodianMayRetainForCharges (towingPaid impoundingPaid : Bool) : Bool :=
  !towingPaid || !impoundingPaid

def custodianMaySurrenderPossession (section209_15ConditionsSatisfied
    section209_17PeriodExpired societePermission : Bool) : Bool :=
  section209_15ConditionsSatisfied || (section209_17PeriodExpired && societePermission)

end QuebecLaw.HighwaySafety.ImpoundmentNoticeAndCustody
