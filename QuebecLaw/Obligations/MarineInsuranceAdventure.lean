namespace QuebecLaw.Obligations

inductive Article2505MarineInsuranceRisk where
  | incidentToMarineAdventure
  | analogousAdventure
  | incidentalLandRisk
  | shipConstructionRepairOrLaunch
  | other
  deriving Repr, DecidableEq

/-- Whether article 2505 permits the risk to be covered, rather than actual policy coverage. -/
def Article2505MarineInsuranceRisk.mayCover (risk : Article2505MarineInsuranceRisk) : Bool :=
  risk != .other

structure Article2506MarineAdventureFacts where
  shipGoodsOrOtherMovablesExposedToMaritimePerils : Bool
  maritimePerilMayCauseLiabilityOfInterestedPerson : Bool
  perilToInsurablePropertyEndangersPecuniaryBenefitOrSecurity : Bool
  deriving Repr

/-- The enumerated routes are sufficient illustrations, not exhaustive criteria. -/
def Article2506MarineAdventureFacts.meetsListedCase (facts : Article2506MarineAdventureFacts) :
    Bool :=
  facts.shipGoodsOrOtherMovablesExposedToMaritimePerils ||
    facts.maritimePerilMayCauseLiabilityOfInterestedPerson ||
    facts.perilToInsurablePropertyEndangersPecuniaryBenefitOrSecurity

inductive Article2507MaritimePeril where
  | designatedByPolicy
  | perilOfSea
  | piracy
  | restraints
  | jettison
  | barratry
  | governmentCaptureRestraintSeizureOrDetainment
  | otherConsequentOnOrIncidentalToNavigation
  | outsideModelledPerils
  deriving Repr, DecidableEq

def Article2507MaritimePeril.qualifies (peril : Article2507MaritimePeril) : Bool :=
  peril != .outsideModelledPerils

inductive Article2508ShipItem where
  | hull
  | outfitStoresOrProvisions
  | machineryOrBoilers
  | ordinaryFittingForSpecialTrade (shipEngagedInThatTrade : Bool)
  | bunkersOrEngineStores (ownedByInsured : Bool)
  | other
  deriving Repr

def Article2508ShipItem.coveredByShipInsurance (item : Article2508ShipItem) : Bool :=
  match item with
  | .hull | .outfitStoresOrProvisions | .machineryOrBoilers => true
  | .ordinaryFittingForSpecialTrade engaged => engaged
  | .bunkersOrEngineStores owned => owned
  | .other => false

inductive Article2509FreightInterest where
  | profitFromCarryingShipownersOwnMovablesInOwnShip
  | freightPayableByThirdPerson
  | passageMoney
  | other
  deriving Repr, DecidableEq

def Article2509FreightInterest.coveredByFreightInsurance (interest : Article2509FreightInterest) :
    Bool :=
  match interest with
  | .profitFromCarryingShipownersOwnMovablesInOwnShip | .freightPayableByThirdPerson => true
  | .passageMoney | .other => false

def article2510MovablesInsuranceCovers (propertyMovable coveredByShipInsurance : Bool) :
    Bool :=
  propertyMovable && !coveredByShipInsurance

inductive Article2511InterestTiming where
  | existedAtLoss
  | acquiredOnlyAfterLoss
  | notEstablished
  deriving Repr, DecidableEq

/-- Interest does not have to exist at formation; only the lost-or-not-lost exception validates late acquisition. -/
def article2511InterestRequirementMet (timing : Article2511InterestTiming)
    (lostOrNotLostClause insuredKnewOfLossWhenContractMade : Bool) : Bool :=
  match timing with
  | .existedAtLoss => true
  | .acquiredOnlyAfterLoss => lostOrNotLostClause && !insuredKnewOfLossWhenContractMade
  | .notEstablished => false

theorem article2511_lateAcquisitionWithKnowledgeFails (clause : Bool) :
    article2511InterestRequirementMet .acquiredOnlyAfterLoss clause true = false := by
  simp [article2511InterestRequirementMet]

structure Article2512WageringFacts where
  insuredHadInsurableInterest : Bool
  expectedToAcquireInsurableInterest : Bool
  interestOrNoInterestStipulation : Bool
  proofOfInterestLimitedToPolicy : Bool
  excludesAbandonmentToInsurer : Bool
  abandonmentActuallyPossible : Bool
  deriving Repr

def Article2512WageringFacts.absolutelyNull (facts : Article2512WageringFacts) : Bool :=
  (!facts.insuredHadInsurableInterest && !facts.expectedToAcquireInsurableInterest) ||
    facts.interestOrNoInterestStipulation || facts.proofOfInterestLimitedToPolicy ||
    (facts.excludesAbandonmentToInsurer && facts.abandonmentActuallyPossible)

inductive Article2513Connection where
  | possibleLiabilityRelativeToAdventureOrProperty
  | benefitFromSafetyOrDueArrival
  | prejudiceFromDetainmentLossOrDamage
  | otherEstablishedInterestInMarineAdventure
  | none
  deriving Repr, DecidableEq

def Article2513Connection.establishesInsurableInterest (connection : Article2513Connection) :
    Bool :=
  connection != .none

inductive Article2514InsurableInterestKind where
  | subjectToAnnulment
  | contingent
  | partialInterest
  deriving Repr, DecidableEq

/-- Assumes an insurable interest classifiable in one of these three categories. -/
def Article2514InsurableInterestKind.mayBeInsured (_kind : Article2514InsurableInterestKind) :
    Bool :=
  true

end QuebecLaw.Obligations
