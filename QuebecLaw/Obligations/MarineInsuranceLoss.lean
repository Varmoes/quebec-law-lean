import QuebecLaw.Obligations.DamageInsuranceClaims

namespace QuebecLaw.Obligations

/-- Article 2575 refers the notice obligation to non-marine damage insurance. -/
def article2575MarineLossNoticeRequired (insuredAware lossPotentiallyCovered : Bool) : Bool :=
  article2470NoticeRequired insuredAware lossPotentiallyCovered

def article2575InterestedPersonMayGiveNotice (interestedPerson : Bool) : Bool :=
  article2470InterestedPersonMayGiveNotice interestedPerson

def article2575MayInvokeNoticeForfeiture
    (compliantNoticeMissing insurerInjuredByOmission policyProvidesForfeiture : Bool) : Bool :=
  article2470MayInvokeForfeiture compliantNoticeMissing insurerInjuredByOmission
    policyProvidesForfeiture

inductive Article2576LossFault where
  | insuredIntentionalFault
  | masterOrCrewFault
  | other
  deriving Repr, DecidableEq

/-- Fault alone of the master or crew does not displace the insured-peril rule. -/
def article2576LiableForDirectLoss (directlyCausedByInsuredPeril : Bool)
    (fault : Article2576LossFault) : Bool :=
  directlyCausedByInsuredPeril && decide (fault ≠ .insuredIntentionalFault)

inductive Article2577ShipOrGoodsLossCause where
  | directlyCausedByDelay
  | machineryInjuryNotDirectlyCausedByMaritimePeril
  | directlyCausedByRatsOrVermin
  | directlyCausedByOrdinaryWear
  | directlyCausedByOrdinaryLeakageOrBreakageDuringVoyage
  | directlyCausedByInherentNatureOrDefect
  | other
  deriving Repr, DecidableEq

def Article2577ShipOrGoodsLossCause.excluded (cause : Article2577ShipOrGoodsLossCause) :
    Bool :=
  match cause with
  | .other => false
  | _ => true

inductive MarineInsuredLossKind where
  | partialLoss
  | actualTotal
  | constructiveTotal
  deriving Repr, DecidableEq

/-- For art. 2578, the total-loss classification assumes an applicable basis in the subsection. -/
def MarineInsuredLossKind.isTotal (kind : MarineInsuredLossKind) : Bool :=
  match kind with
  | .partialLoss => false
  | .actualTotal | .constructiveTotal => true

/-- The contrary contractual treatment, if supplied, concerns the particular total-loss kind. -/
def article2579TotalLossInsuranceCovers (kind : MarineInsuredLossKind)
    (contraryContractualTreatment : Option Bool) : Bool :=
  kind.isTotal && contraryContractualTreatment.getD true

def article2580ActualTotalLoss (insuredIrretrievablyDeprived propertyDestroyed
    propertyCeasedToBeOfKindInsured : Bool) : Bool :=
  insuredIrretrievablyDeprived || propertyDestroyed || propertyCeasedToBeOfKindInsured

/-- Classifies availability of the presumption, without treating it as conclusive. -/
def article2580ActualTotalLossMayBePresumed (shipMissing
    noNewsForReasonableTime : Bool) : Bool :=
  shipMissing && noNewsForReasonableTime

inductive Article2581ConstructiveTotalBasis where
  | abandoned (actualTotalLossAppearedUnavoidable preventionCostExceedsValue : Bool)
  | deprivedOfPossessionByInsuredPeril (recoveryUnlikely recoveryTooCostly : Bool)
  | damaged (repairTooCostly : Bool)
  deriving Repr, DecidableEq

def Article2581ConstructiveTotalBasis.qualifies (basis : Article2581ConstructiveTotalBasis) :
    Bool :=
  match basis with
  | .abandoned unavoidable exceedsValue => unavoidable || exceedsValue
  | .deprivedOfPossessionByInsuredPeril unlikely tooCostly => unlikely || tooCostly
  | .damaged repairTooCostly => repairTooCostly

inductive Article2582ExpenseAssessment where
  | recoverOrRepair (cost valueAtExpense : Nat)
  | repairAndForwardGoods (repairCost forwardingCost valueOnArrival : Nat)
  | repairShip (cost shipValueWhenRepaired : Nat)
  deriving Repr, DecidableEq

def Article2582ExpenseAssessment.presumedTooCostly (case : Article2582ExpenseAssessment) :
    Bool :=
  match case with
  | .recoverOrRepair cost valueAtExpense => decide (valueAtExpense < cost)
  | .repairAndForwardGoods repair forwarding arrival => decide (arrival < repair + forwarding)
  | .repairShip cost valueWhenRepaired => decide (valueWhenRepaired < cost)

/-- The gross repair cost keeps contributions receivable from other interests unreduced. -/
def article2583EstimatedShipRepairCost (grossRepairCost futureSalvageExpense
    futureGeneralAverageContributionsPayable : Nat) : Nat :=
  grossRepairCost + futureSalvageExpense + futureGeneralAverageContributionsPayable

inductive Article2584ConstructiveTotalElection where
  | treatAsPartialLoss
  | abandonToInsurerAndTreatAsActualTotalLoss
  deriving Repr, DecidableEq

def article2584Elections (constructiveTotalLoss : Bool) : List Article2584ConstructiveTotalElection :=
  if constructiveTotalLoss then [.treatAsPartialLoss, .abandonToInsurerAndTreatAsActualTotalLoss]
  else []

def article2585MayRecoverPartialLoss (actionBroughtForTotalLoss evidenceProvesOnlyPartialLoss
    contractCoversPartialLoss : Bool) : Bool :=
  actionBroughtForTotalLoss && evidenceProvesOnlyPartialLoss && contractCoversPartialLoss

/-- Article 2586 limits the type of action, separate from the existence of partial-loss coverage. -/
def article2586ActionLimitedToPartialLoss (goodsReachedDestination
    goodsCannotBeIdentified : Bool) : Bool :=
  goodsReachedDestination && goodsCannotBeIdentified

end QuebecLaw.Obligations
