namespace QuebecLaw.Obligations

structure Article2001AffreightmentFacts where
  agreedToPlaceAllOrPartOfShipAtCharterersDisposal : Bool
  forNavigation : Bool
  forFreight : Bool
  deriving Repr

def Article2001AffreightmentFacts.isAffreightment (facts : Article2001AffreightmentFacts) : Bool :=
  facts.agreedToPlaceAllOrPartOfShipAtCharterersDisposal && facts.forNavigation && facts.forFreight

structure Article2001CharterpartyFacts where
  namesParties : Bool
  statesUndertakings : Bool
  identifiesShip : Bool
  deriving Repr

/-- Article 2001 sets the contents of the charterparty for a contract made in writing. -/
def Article2001CharterpartyFacts.checkContents (facts : Article2001CharterpartyFacts) : Bool :=
  facts.namesParties && facts.statesUndertakings && facts.identifiesShip

structure AffreightmentConclusion (Place Time : Type) where
  place : Place
  time : Time
  deriving Repr, DecidableEq

/--
The charterer owes the agreed freight, or, absent an agreed amount,
freight assessed at the market conditions at contract conclusion.
-/
def article2002FreightDue {Place Time Price : Type} (agreedFreight : Option Price)
    (conclusion : AffreightmentConclusion Place Time)
    (marketFreightAt : Place → Time → Price) : Price :=
  agreedFreight.getD (marketFreightAt conclusion.place conclusion.time)

def article2003MayRetainCargo (lessorUnpaidAtDischarge allSecuredAmountsPaid : Bool) : Bool :=
  lessorUnpaidAtDischarge && !allSecuredAmountsPaid

/-- Assessed amounts secured by retention, in a common monetary unit. -/
def article2003AmountSecured (amountDue reasonableRetentionExpenses
    injuryResultingFromRetention : Nat) : Nat :=
  amountDue + reasonableRetentionExpenses + injuryResultingFromRetention

/-- Apply the conventional maritime rules and customs assessed at contract conclusion. -/
def article2004GeneralAverageRules {Place Time Rules : Type}
    (conclusion : AffreightmentConclusion Place Time)
    (conventionalMaritimeRulesAndCustomsAt : Place → Time → Rules) : Rules :=
  conventionalMaritimeRulesAndCustomsAt conclusion.place conclusion.time

inductive Article2005ChartererUse where
  | subcharter (lessorConsented : Bool)
  | carriageUnderBillsOfLading
  deriving Repr, DecidableEq

def Article2005ChartererUse.permitted (use : Article2005ChartererUse) : Bool :=
  match use with
  | .subcharter consented => consented
  | .carriageUnderBillsOfLading => true

/-- Neither recognized use releases the charterer's obligations to the lessor. -/
def Article2005ChartererUse.chartererRemainsLiable (_use : Article2005ChartererUse) : Bool := true

/-- Direct freight claim, bounded by both the subfreight and what the charterer owes. -/
def article2005DirectFreightClaim (freightDueFromSubcharterer amountDueFromCharterer : Nat) :
    Nat :=
  min freightDueFromSubcharterer amountDueFromCharterer

theorem article2005_directFreightClaim_le_amountDue (subfreight due : Nat) :
    article2005DirectFreightClaim subfreight due ≤ due :=
  Nat.min_le_right _ _

def article2005SubcharterCreatesOtherDirectRelationship : Bool := false

inductive AffreightmentCharterKind where
  | bareboat
  | time
  | voyage
  deriving Repr, DecidableEq

inductive Article2006PrescriptionEvent where
  | expiryOfContractTerm
  | permanentInterruptionOfPerformance
  | completionOfDischarge
  | eventEndingVoyage
  deriving Repr, DecidableEq

/-- Check the classified triggering event for charter and subcharter claims alike. -/
def article2006IsPrescriptionTrigger (kind : AffreightmentCharterKind)
    (event : Article2006PrescriptionEvent) : Bool :=
  match kind, event with
  | .bareboat, .expiryOfContractTerm | .bareboat, .permanentInterruptionOfPerformance
  | .time, .expiryOfContractTerm | .time, .permanentInterruptionOfPerformance
  | .voyage, .completionOfDischarge | .voyage, .eventEndingVoyage => true
  | _, _ => false

inductive BareboatShipProvisioning where
  | unmannedAndUnequipped
  | incompletelyMannedAndEquipped
  | other
  deriving Repr, DecidableEq

structure Article2007BareboatFacts where
  isAffreightment : Bool
  shipPlacedAtDisposalForFixedTime : Bool
  provisioning : BareboatShipProvisioning
  nauticalManagementTransferred : Bool
  commercialManagementTransferred : Bool
  deriving Repr

def Article2007BareboatFacts.isBareboatCharter (facts : Article2007BareboatFacts) : Bool :=
  facts.isAffreightment && facts.shipPlacedAtDisposalForFixedTime &&
    (decide (facts.provisioning ≠ .other)) &&
    facts.nauticalManagementTransferred && facts.commercialManagementTransferred

structure Article2008DeliveryFacts where
  shipSeaworthy : Bool
  shipFitForIntendedService : Bool
  deliveredAtAgreedPlace : Bool
  deliveredAtAgreedTime : Bool
  deriving Repr

def Article2008DeliveryFacts.complies (facts : Article2008DeliveryFacts) : Bool :=
  facts.shipSeaworthy && facts.shipFitForIntendedService &&
    facts.deliveredAtAgreedPlace && facts.deliveredAtAgreedTime

def article2009BareboatUsePermitted (consistentWithNormalDestination
    conflictsWithContractualRestriction : Bool) : Bool :=
  consistentWithNormalDestination && !conflictsWithContractualRestriction

def article2010ChartererMayUseShipsStoresAndEquipment : Bool := true

structure Article2010ChartererFacts where
  insuredShip : Bool
  boreAllOperatingCosts : Bool
  hiredCrew : Bool
  boreCrewMaintenanceExpenses : Bool
  deriving Repr

def Article2010ChartererFacts.complies (facts : Article2010ChartererFacts) : Bool :=
  facts.insuredShip && facts.boreAllOperatingCosts && facts.hiredCrew &&
    facts.boreCrewMaintenanceExpenses

end QuebecLaw.Obligations
