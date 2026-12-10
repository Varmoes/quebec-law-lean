namespace QuebecLaw.HighwaySafety.SeizureReviewAndRelease

inductive ProceedsClass where
  | saleCosts
  | towingAndImpounding
  | societeCharges
  | lessorOrReserveOfOwnership
  | priorClaims
  | hypothecaryClaims
  | finesAndCosts
  | ownerResidual

def proceedsPriority : ProceedsClass → Nat
  | .saleCosts => 0
  | .towingAndImpounding => 1
  | .societeCharges => 2
  | .lessorOrReserveOfOwnership => 3
  | .priorClaims => 4
  | .hypothecaryClaims => 5
  | .finesAndCosts => 6
  | .ownerResidual => 7

private def statutoryImpoundFine (fineDollars : Nat) : Prop :=
  600 ≤ fineDollars ∧ fineDollars ≤ 2000

/-- Section 209.11. Three owner-not-driving grounds and separate unaware owner-driver route for judicial release. -/
def judicialEarlyReleaseGround
    (ownerWasDriver ownerDriverUnawareOfDisqualification otherDriverUnawareAfterReasonableVerification possessionWithoutConsent qualifyingOffenceNotReasonablyForeseeable : Prop) : Prop :=
  (ownerWasDriver ∧ ownerDriverUnawareOfDisqualification) ∨ (¬ ownerWasDriver ∧ (otherDriverUnawareAfterReasonableVerification ∨ possessionWithoutConsent ∨ qualifyingOffenceNotReasonablyForeseeable))

/-- Section 209.11 requires service on the Société with the seizure minute.
    The normalized clear-day count excludes Saturday and Sunday. -/
def releaseApplicationServiceSatisfied (eligibleClearDays : Nat)
    (societeServed seizureMinuteAttached : Prop) : Prop :=
  2 ≤ eligibleClearDays ∧ societeServed ∧ seizureMinuteAttached

/-- Section 209.11.1. Multiple seizure grounds require proof of all applicable release conditions. -/
def multiGroundReleaseAvailable
    (multipleGrounds eachApplicableReleaseConditionProved : Prop) : Prop :=
  multipleGrounds ∧ eachApplicableReleaseConditionProved

/-- Section 209.12. Before presentation, Société may oppose all or part on law or facts. -/
def societeOppositionAvailable
    (applicationServed beforePresentation legalOrFactualGround : Prop) : Prop :=
  applicationServed ∧ beforePresentation ∧ legalOrFactualGround

/-- Section 209.13. Attested officer record or authorized certified copy may stand in lieu of testimony. -/
def seizureMinuteMayReplaceTestimony
    (officerAttestsPersonalAscertainment originalMinute authorizedCertifiedCopy : Prop) : Prop :=
  officerAttestsPersonalAscertainment ∧ (originalMinute ∨ authorizedCertifiedCopy)

/-- Section 209.14. Société may authorize owner recovery upon proof and payment. -/
def societeEarlyReleaseAvailable
    (ownerProvesSection209Point11Conditions towingAndImpoundCostsPaid : Prop) : Prop :=
  ownerProvesSection209Point11Conditions ∧ towingAndImpoundCostsPaid

/-- Section 209.15. End-of-period recovery requires towing and impound payments and authorization presentation. -/
def endOfSeizureRecoveryAllowed
    (seizurePeriodEnded towingAndImpoundCostsPaid societeOrDesigneeAuthorizationPresented : Prop) : Prop :=
  seizurePeriodEnded ∧ towingAndImpoundCostsPaid ∧ societeOrDesigneeAuthorizationPresented

/-- Section 209.17. Disposal after vehicle remains unclaimed ten days from seizure end. -/
def unclaimedVehicleDisposalRequired
    (tenDayClaimWindowExpired vehicleUnclaimed : Prop) : Prop :=
  tenDayClaimWindowExpired ∧ vehicleUnclaimed

/-- Section 209.18. Above-threshold sale with minimum ten-day party and newspaper notices. -/
def aboveThresholdSaleAvailable
    (valueCents thresholdCents ownerAndRightsholdersNoticeDays publicationNoticeDays : Nat) (noticeToAllRecipients localPublication specifiedContents : Prop) : Prop :=
  500000 ≤ thresholdCents ∧ thresholdCents < valueCents ∧ 10 ≤ ownerAndRightsholdersNoticeDays ∧ 10 ≤ publicationNoticeDays ∧ noticeToAllRecipients ∧ localPublication ∧ specifiedContents

/-- Section 209.19. At-or-below threshold disposal requires at least five days of notice to owner and registered rights holders. -/
def atOrBelowThresholdDisposalAvailable
    (valueCents thresholdCents noticeDays : Nat) (noticeToAllRecipients specifiedContents : Prop) : Prop :=
  500000 ≤ thresholdCents ∧ valueCents ≤ thresholdCents ∧ 5 ≤ noticeDays ∧ noticeToAllRecipients ∧ specifiedContents

/-- Section 209.20. Covered guide-price vehicle is valued at current wholesale less necessary repair costs. -/
def guideValueAfterRepairs
    (wholesaleCents repairCostCents : Nat) (reportedValueCents : Nat) : Prop :=
  repairCostCents ≤ wholesaleCents ∧ reportedValueCents = wholesaleCents - repairCostCents

/-- Section 209.21. Lawful disposal extinguishes listed encumbrances. -/
def vehicleChargesExtinguished
    (lawfulDisposalUnderDivision : Prop) : Prop :=
  lawfulDisposalUnderDivision

/-- Section 209.22. Priority ordering of sale proceeds, including residual to owner at seizure. -/
def allocationPrecedes
    (first second : ProceedsClass) : Prop :=
  proceedsPriority first < proceedsPriority second

/-- Section 209.22.1. Société still pays costs of sale and custodian claim when proceeds insufficient. -/
def societeMustPayPriorityCostsDespiteShortfall
    (vehicleSold insufficientProceeds : Prop) : Prop :=
  vehicleSold ∧ insufficientProceeds

/-- Section 209.22.3. Custodian supplies Title IX inspection certificate on resale for operation. -/
def custodianInspectionCertificateRequired
    (acquiredInPayment purchaserWillPutBackIntoOperation : Prop) : Prop :=
  acquiredInPayment ∧ purchaserWillPutBackIntoOperation

/-- Section 209.23. Société compensates damage resulting from wrongful seizure. -/
def societeLiableForWrongfulSeizure
    (wrongfulSeizure causallyRelatedDamage : Prop) : Prop :=
  wrongfulSeizure ∧ causallyRelatedDamage

/-- Section 209.24. Contravention of section 209.10 carries $600–$2,000 fine. -/
def contravention209Point10FineWithinRange
    (contravened209Point10 : Prop) (fineDollars : Nat) : Prop :=
  contravened209Point10 ∧ statutoryImpoundFine fineDollars

/-- Section 209.25. Demand above regulated charges carries $600–$2,000 fine. -/
def excessChargeFineWithinRange
    (requestedChargesExceedRegulatoryLimit : Prop) (fineDollars : Nat) : Prop :=
  requestedChargesExceedRegulatoryLimit ∧ statutoryImpoundFine fineDollars

/-- Section 209.26. Driving vehicle impounded under named provisions carries $600–$2,000 fine. -/
def impoundedVehicleDrivingFineWithinRange
    (droveCoveredImpoundedVehicle : Prop) (fineDollars : Nat) : Prop :=
  droveCoveredImpoundedVehicle ∧ statutoryImpoundFine fineDollars

/-- Section 210. Vehicle or bicycle identification number requirement with low-mass trailer and detachable-axle exceptions. -/
def identificationNumberRequired
    (coveredRoadVehicleOrBicycle detachableAxle trailerOrSemitrailer : Prop) (netMassKg : Nat) : Prop :=
  coveredRoadVehicleOrBicycle ∧ ¬ detachableAxle ∧ ¬ (trailerOrSemitrailer ∧ netMassKg ≤ 900)

/-- Section 210.1. Owner must request authorized identification assignment for vehicle without number. -/
def ownerMustRequestIdentificationNumber
    (vehicleLacksRequiredNumber : Prop) : Prop :=
  vehicleLacksRequiredNumber

/-- Section 211. Prohibits alteration, removal and other interference with identification absent prior approval. -/
def identificationChangeProhibited
    (coveredIdentificationAlteration priorSocieteApproval : Prop) : Prop :=
  coveredIdentificationAlteration ∧ ¬ priorSocieteApproval

/-- Section 211.1. New regulated road vehicle requires mark or compliance label, and power-assisted bicycle requires prescribed label. -/
def newVehicleTransactionLabelSatisfied
    (forValueSaleLeaseProvisionOrOffer newCoveredMotorVehicle safetyMarkOrComplianceLabel newPowerAssistedBicycle prescribedBicycleLabel : Prop) : Prop :=
  forValueSaleLeaseProvisionOrOffer → ((newCoveredMotorVehicle → safetyMarkOrComplianceLabel) ∧ (newPowerAssistedBicycle → prescribedBicycleLabel))

/-- Section 212. Road vehicles and bicycles must carry other legally required manufacturer-installed equipment. -/
def additionalManufacturerEquipmentRequired
    (roadVehicleOrBicycle manufacturerInstallationRequiredByQuebecLaw : Prop) : Prop :=
  roadVehicleOrBicycle ∧ manufacturerInstallationRequiredByQuebecLaw

/-- Section 212.1. Société may require removal, repair or modification of risk-creating non-original equipment. -/
def societeEquipmentRemedyAvailable
    (roadVehicleEquipment notInstalledByManufacturer risksRoadUsers : Prop) : Prop :=
  roadVehicleEquipment ∧ notInstalledByManufacturer ∧ risksRoadUsers

/-- Section 213. Prescribed equipment must be in working order in listed areas. -/
def requiredEquipmentWorkingOrderDuty
    (withinCoveredTrafficArea codePrescribesEquipment equipmentWorking : Prop) : Prop :=
  (withinCoveredTrafficArea ∧ codePrescribesEquipment) → equipmentWorking

end QuebecLaw.HighwaySafety.SeizureReviewAndRelease
