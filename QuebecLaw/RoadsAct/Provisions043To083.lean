namespace QuebecLaw.RoadsAct.Provisions043To083

/-- V-9 s. 40. Definition regardless of intended sale or recycling.. -/
def roadsideScrapyardDefinition (placeScrappedObjectsDeposited motorVehicleGraveyard : Prop) : Prop :=
  placeScrappedObjectsDeposited ∨ motorVehicleGraveyard

/-- V-9 s. 41. Ordinary 150-metre setback and separate regulated highway graveyard distance.. -/
def roadsideScrapyardSetbackComplies
    (distanceMetres regulatedGraveyardDistanceMetres : Nat)
      (graveyardAlongAutorouteOrConnectingHighway : Bool) : Prop :=
  if graveyardAlongAutorouteOrConnectingHighway then regulatedGraveyardDistanceMetres ≤
    distanceMetres else 150 ≤ distanceMetres

/-- V-9 s. 42. Fencing duty for visible scrapyard. -/
def visibleScrapyardFenceDutyComplies
    (ownerLesseeOrOccupant scrapyardVisibleFromRoad surroundedByRegulationCompliantFence : Prop) :
      Prop :=
  (ownerLesseeOrOccupant ∧ scrapyardVisibleFromRoad) → surroundedByRegulationCompliantFence

/-- V-9 s. 43. Four topics of authority. -/
def roadRegulatorySubjectAuthorized
    (tollRates tollExemptions highwayGraveyardDistance visibleScrapyardFenceStandards : Prop) : Prop
      :=
  tollRates ∨ tollExemptions ∨ highwayGraveyardDistance ∨ visibleScrapyardFenceStandards

/-- V-9 s. 44. Offence trigger and fine bounds.. -/
def scrapyardOffenceGround (ownerLesseeOrOccupant violatesSetbackOrFenceDuty : Prop) : Prop :=
  ownerLesseeOrOccupant ∧ violatesSetbackOrFenceDuty

/-- V-9 s. 44.1. Offence and fine bounds. -/
def roadRightOfWayEncroachmentFineWithinBounds
    (dollars : Nat) (contravenesSection38ByEncroachment : Prop) : Prop :=
  contravenesSection38ByEncroachment ∧ 300 ≤ dollars ∧ dollars ≤ 600

/-- V-9 s. 45. Eight-day remediation and separate statutory execution power.. -/
def scrapRemovalOrderCompliance
    (daysAfterSentence : Nat) (section41Sentence removedOrDestroyedScrap : Prop) : Prop :=
  section41Sentence → daysAfterSentence ≤ 8 ∧ removedOrDestroyedScrap

/-- V-9 s. 46. Transfer without indemnity on order publication.. -/
def stateAutorouteMunicipalTransferEffective
    (stateAutoroutePart inLocalMunicipality orderDeclaresTransfer orderPublishedInGazette : Prop) :
      Prop :=
  stateAutoroutePart ∧ inLocalMunicipality ∧ orderDeclaresTransfer ∧ orderPublishedInGazette

/-- V-9 s. 47. Post-March 1993 continuation power. -/
def historicalRoadWorkAcquisitionMayContinue
    (acquisitionForWork roadBecameMunicipalResponsibilityApril1_1993 : Prop) : Prop :=
  acquisitionForWork ∧ roadBecameMunicipalResponsibilityApril1_1993

/-- V-9 s. 48. Historical agreement priority rule and ministerial exception.. -/
def roadsActTakesPrecedenceOverLegacyAgreement
    (agreementBeforeApril1_1993 betweenTransportMinisterAndLocalMunicipality
      coversRoadWorkOrMaintenance ministerDecidedOtherwise : Prop) : Prop :=
  agreementBeforeApril1_1993 ∧ betweenTransportMinisterAndLocalMunicipality ∧
    coversRoadWorkOrMaintenance ∧ ¬ ministerDecidedOtherwise

/-- V-9 s. 50. Technical and administrative support on request.. -/
def ministerBridgeSupportMayBeProvided
    (municipalityRequested facilitatesMunicipalBridgeManagement : Prop) : Prop :=
  municipalityRequested ∧ facilitatesMunicipalBridgeManagement

/-- V-9 s. 51. April 1, 1993 transfer, excluding State-domain land.. -/
def maintainedLegacyColonizationRoadBecomesMunicipal
    (maintainedByMinisterOrMunicipalityAtTransition situatedInMunicipality onStateDomainLand : Prop)
      : Prop :=
  maintainedByMinisterOrMunicipalityAtTransition ∧ situatedInMunicipality ∧ ¬ onStateDomainLand

/-- V-9 s. 52. Reverts on April 1, 1993. -/
def unusedLegacyRoadLandReverts
    (unmaintainedByMinisterAndMunicipality merelyProjectedOrLaidOutOrUnused : Prop) : Prop :=
  unmaintainedByMinisterAndMunicipality ∧ merelyProjectedOrLaidOutOrUnused

/-- V-9 s. 53. Rights and obligations transition on April 1, 1993.. -/
def municipalitySucceedsToRailwayCrossingAndViaductObligations
    (roadUnderMunicipalManagement crossingOrViaductOverOrUnderRoad statutoryTransitionDateReached :
      Prop) : Prop :=
  roadUnderMunicipalManagement ∧ crossingOrViaductOverOrUnderRoad ∧ statutoryTransitionDateReached

/-- V-9 s. 54. April 1, 1994 tourist information sign transition. -/
def municipalitySucceedsToTouristSignProgram
    (roadTransferredToMunicipalityApril1_1993 onOrAfterApril1_1994 : Prop) : Prop :=
  roadTransferredToMunicipalityApril1_1993 ∧ onOrAfterApril1_1994

/-- V-9 s. 55. Responsible Minister.. -/
def roadsActAdministrationAssigned (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

/-- V-9 s. 56. C-13 repeal with saved total or partial transfer. -/
def formerColonizationRoadSavedTransferPermitted
    (declaredNoLongerColonizationRoadBeforeApril1_1993 ministerHadNotTransferredOwnership
      afterOrOnApril1_1993 : Prop) : Prop :=
  declaredNoLongerColonizationRoadBeforeApril1_1993 ∧ ministerHadNotTransferredOwnership ∧
    afterOrOnApril1_1993

/-- V-9 s. 76. Continues qualifying V-8 regulations other than toll regulations until replacement or repeal.. -/
def predecessorRoadRegulationContinues
    (underFormerRoadsAct tollRegulation replacedOrRepealedUnderCurrentAct : Prop) : Prop :=
  underFormerRoadsAct ∧ ¬ tollRegulation ∧ ¬ replacedOrRepealedUnderCurrentAct

/-- V-9 s. 78. Reference redirects to corresponding current Roads Act provision.. -/
def predecessorRoadsActReferenceRedirected
    (listedInstrument refersToFormerRoadsActProvision : Prop) : Prop :=
  listedInstrument ∧ refersToFormerRoadsActProvision

/-- V-9 s. 44. Fine for covered scrapyard offences. -/
def scrapyardOffenceFineWithinBounds (dollars : Nat) : Prop :=
  300 ≤ dollars ∧ dollars ≤ 600

/-- V-9 s. 45. The Minister may execute the court's order if the offender defaults. -/
def ministerMayExecuteScrapRemovalOrderAtOffenderExpense
    (courtMadeSection45Order offenderFailedToComply : Prop) : Prop :=
  courtMadeSection45Order ∧ offenderFailedToComply

end QuebecLaw.RoadsAct.Provisions043To083
