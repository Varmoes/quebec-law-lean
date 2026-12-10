namespace QuebecLaw.MetropolitanTransportAuthority.RemDues

/-- Section 1. Eligibility depends on the operative zone and work provisions. -/
def workSupportsRemFinancing (qualifyingWork qualifyingCoordinationZone : Prop) : Prop :=
  qualifyingWork ∧ qualifyingCoordinationZone

/-- Sections 2 and 15. The municipality issues the additional permit. -/
def bylawPermitRequired (workSubjectToDues municipalPermitRequired : Prop) : Prop :=
  workSubjectToDues ∧ ¬ municipalPermitRequired

/-- Section 3. A building that only partly lies in the qualifying zone may still trigger dues. -/
def workSubjectToDues (coveredWork buildingWhollyOrPartlyInQualifyingZone : Prop) : Prop :=
  coveredWork ∧ buildingWhollyOrPartlyInQualifyingZone

/-- The permit issuance is the valuation point in s. 3. -/
def valuationAtPermitIssuance (permitIsIssued : Prop) : Prop := permitIsIssued

inductive UseClass
  | housing | commerceServicesOfficesTourismMeetings | collectiveOrInstitutional
  | industry | parking
  deriving DecidableEq

inductive Work
  | erection
  | rebuilding (reconstructsAreaAfterRecentDisaster : Bool)
  | increaseInFloorArea
  | redevelopment (previousUse : Option UseClass) (newUse : UseClass)
  deriving DecidableEq

/-- Section 4. For a vacancy, pass the most recent use. The disaster input means
    a fire, flood or other natural disaster in the preceding 24 months. -/
def coveredWorkKind : Work → Prop
  | .erection | .increaseInFloorArea => True
  | .rebuilding disasterReconstruction => disasterReconstruction = false
  | .redevelopment prior newUse => ∃ former, prior = some former ∧ former ≠ newUse

def workThresholdsMet (value floorArea minimumValue minimumFloorArea : Nat) : Prop :=
  minimumValue < value ∧ minimumFloorArea < floorArea

/-- Section 5. Integrated fees exclude tax, industrial processes or production,
    and equipment for removing mobility barriers. -/
def assessableValue (includedIntegratedFees excavationFees backfillingFees : Nat) : Nat :=
  includedIntegratedFees + excavationFees + backfillingFees

/-- Section 6. Inputs include covered mezzanines and basements and use the
    outside surfaces of the external walls. -/
def assessableArea (coveredFloorAreas : List Nat) : Nat := coveredFloorAreas.sum

inductive OwnerCategory
  | ownershipRight | emphyteuta | usufructuary | superficiesRight
  | nonexemptOccupantOfExemptOwner | syndicateOfCoowners
  deriving DecidableEq

/-- Section 7. Owner categories describe the holder's relation to the affected immovable. -/
def ownerIsDebtor (_category : OwnerCategory) (qualifyingWorkOnImmovable : Prop) : Prop :=
  qualifyingWorkOnImmovable

/-- Section 8. A payment by another person counts on the owner's behalf. -/
def paymentAtPermitComplies (paidInFull bankDraft paidAtIssuance : Prop) : Prop :=
  paidInFull ∧ bankDraft ∧ paidAtIssuance

/-- Section 9. Calendar computation and the identifying authorization are supplied. -/
def priorAuthorizationCounted (sameOwnerAndBuilding authorizedSinceBylawCommencement
    within48MonthWindow : Prop) : Prop :=
  sameOwnerAndBuilding ∧ authorizedSinceBylawCommencement ∧ within48MonthWindow

/-- Section 10. Performing covered work without a permit still makes dues payable. -/
def duesPayableOnUnpermittedWork (workSubject workPerformed withoutPermit : Prop) : Prop :=
  workSubject ∧ workPerformed ∧ withoutPermit

inductive StationRadius
  | edouardMontpetit | gareCentrale | mcGill | otherScheduleCStation

/-- Section 11. Distances must be determined under the statutory map system. -/
def radiusMetres : StationRadius → Nat
  | .edouardMontpetit | .gareCentrale | .mcGill => 500
  | .otherScheduleCStation => 1000

def siteWithinAdjustedZone (station : StationRadius) (distanceMetres : Nat)
    (agriculturalZone inaccessibleByWatercourse : Prop) : Prop :=
  distanceMetres ≤ radiusMetres station ∧ ¬ agriculturalZone ∧ ¬ inaccessibleByWatercourse

/-- Section 12. This is additional to the Act's own exemptions. -/
def agriculturalOperationExempt (immovablePartOfSection36_2Operation : Prop) : Prop :=
  immovablePartOfSection36_2Operation

/-- Section 13. The collecting municipality collects the full dues even for a
    building only partly in the zone. -/
def cityMustCollectFullDues (zoneInMunicipality workSubjectToDues : Prop) : Prop :=
  zoneInMunicipality ∧ workSubjectToDues

/-- Section 14. Schedule E supplements the ordinary application requirements. -/
def scheduleEDocumentsRequired (permitApplicationForSection4Work : Prop) : Prop :=
  permitApplicationForSection4Work

/-- Section 15. The owner needs the local municipality's permit under the by-law. -/
def ownerNeedsBylawPermit := bylawPermitRequired

/-- Section 16. A discrepancy triggers municipal notice and a dues adjustment. -/
def adjustmentRequired (locationChanged areaChanged valueChanged : Prop) : Prop :=
  locationChanged ∨ areaChanged ∨ valueChanged

/-- Section 16.1. The municipality that collected the dues transmits the application. -/
def refundTransmissionRequirements (collectingMunicipalitySendsToAuthority
    usesScheduleFForm requestedInformationAttached : Prop) : Prop :=
  collectingMunicipalitySendsToAuthority ∧ usesScheduleFForm ∧ requestedInformationAttached

/-- Section 17. The conflicting permit requirement or permit-issuance rule has no effect. -/
def bylawPermitProvisionDisplaced (municipalBylawInForceInTerritory
    inconsistentRuleOnSameMatter : Prop) : Prop :=
  municipalBylawInForceInTerritory ∧ inconsistentRuleOnSameMatter

/-- Section 18. The Act supplies remittance dates and manner. -/
def remittanceComplies (duesAndReportsRemitted accordingToSection97_10 : Prop) : Prop :=
  duesAndReportsRemitted ∧ accordingToSection97_10

inductive Offender
  | naturalPerson | other

/-- Section 19. Bounds are inclusive additional dollar amounts, beyond the unpaid dues. -/
def fineAdditionalBounds (offender : Offender) (repeatOffence : Bool) : Nat × Nat :=
  match offender, repeatOffence with
  | .naturalPerson, false => (250, 5000)
  | .naturalPerson, true => (500, 10000)
  | .other, false => (250, 10000)
  | .other, true => (500, 20000)

def fineAmountWithinBounds (offender : Offender) (repeatOffence : Bool)
    (dues additional total : Nat) : Prop :=
  let (minimum, maximum) := fineAdditionalBounds offender repeatOffence
  minimum ≤ additional ∧ additional ≤ maximum ∧ total = dues + additional

/-- Section 19.1. The statutory payment window and transition boundary findings
    are supplied independently. -/
def potentiallyRefundableUnderTransition (paidInStatutoryWindow buildingOutsideZoneOn27Aug2020
    withinThreeYearPrescription : Prop) : Prop :=
  paidInStatutoryWindow ∧ buildingOutsideZoneOn27Aug2020 ∧ withinThreeYearPrescription

/-- Section 19.2. The caller supplies a valid calendar date in YYYYMMDD encoding. -/
def transitionRefundApplicationTimely (receivedByCollectingMunicipality
    completeScheduleFApplication : Prop) (date : Nat) : Prop :=
  receivedByCollectingMunicipality ∧ completeScheduleFApplication ∧ date ≤ 20230826

/-- Section 20. Either independently verified trigger suffices. -/
def revocationTriggered (financingTargetOf600MillionReached
    fiftyYearsSinceCommencementElapsed : Prop) : Prop :=
  financingTargetOf600MillionReached ∨ fiftyYearsSinceCommencementElapsed

end QuebecLaw.MetropolitanTransportAuthority.RemDues
