namespace QuebecLaw.HighwaySafety.RebuiltVehicleCompliance

structure RebuildingRecord where
  societeForm : Bool
  partiesAndClaimIdentified : Bool
  vehicleIdentified : Bool
  componentProvenance : Bool
  repairEstimate : Bool
  invoices : Bool
  requiredColourPhotographs : Bool
  attestationOfTruth : Bool
  otherRegulatedMaterial : Bool

def rebuildingRecordComplies (record : RebuildingRecord) : Bool :=
  record.societeForm && record.partiesAndClaimIdentified && record.vehicleIdentified &&
    record.componentProvenance && record.repairEstimate && record.invoices &&
    record.requiredColourPhotographs && record.attestationOfTruth && record.otherRegulatedMaterial

def recordDeliveryRequired (rebuildingComplete : Bool) : Bool := rebuildingComplete

def technicalCertificateRequired (authorizedAppraiser rebuiltVehicleMeetsIndustryStandards
    recordComplies recordLegible : Bool) : Bool :=
  authorizedAppraiser && rebuiltVehicleMeetsIndustryStandards && recordComplies && recordLegible

def ownerOrDriverMustBeAdvised (technicalAppraisalComplete : Bool) : Bool :=
  technicalAppraisalComplete

def promptlyForwardAppraisal (authorizedForSociete appraisalComplete : Bool) : Bool :=
  authorizedForSociete && appraisalComplete

def rebuildingRecordRequiredAtAppraisal (damagedRebuiltAndRegisteredOutsideQuebec
    societeRequiresExistingRecord existingRecord : Bool) : Bool :=
  !damagedRebuiltAndRegisteredOutsideQuebec || (societeRequiresExistingRecord && existingRecord)

inductive Edition
  | french | english

structure Certificates where
  technicalConformity : Bool
  technicalInspection : Bool
  mechanicalInspection : Bool

/-- Section 546.6 names different second certificates in the two archived editions. -/
def returnAfterRebuildAuthorized (edition : Edition) (appraised recordRequired recordSubmitted :
    Bool) (certificates : Certificates) : Bool :=
  appraised && (!recordRequired || recordSubmitted) && certificates.technicalConformity &&
    (match edition with
     | .french => certificates.mechanicalInspection
     | .english => certificates.technicalInspection)

inductive DamageGround
  | mustRebuild | cannotRebuild | rebuiltWithoutAppraisal
  deriving DecidableEq

def societeMayProhibitReturn (reasonableGrounds : Bool) (ground : Option DamageGround) : Bool :=
  reasonableGrounds && ground.isSome

/-- Section 546.6.0.1 uses different first certificate names across editions. -/
def discretionaryProhibitionMayBeLifted (edition : Edition) (ground : DamageGround)
    (proofSatisfiesSociete appraisalComplete : Bool) (certificates : Certificates) : Bool :=
  ground != .cannotRebuild && proofSatisfiesSociete && appraisalComplete &&
    certificates.mechanicalInspection &&
    (match edition with
     | .french => certificates.technicalConformity
     | .english => certificates.technicalInspection)

inductive IdentifyingParty
  | owner | compensatingInsurer | otherAdministrativeAuthority | peaceOfficer

def societeMustProhibitIdentifiedVehicle (identifyingParty : Option IdentifyingParty)
    (ground : DamageGround) : Bool :=
  identifyingParty.isSome && ground != .rebuiltWithoutAppraisal

def mandatoryProhibitionMayBeLifted (ground : DamageGround) (appraisalProven : Bool)
    (certificates : Certificates) : Bool :=
  ground == .mustRebuild && appraisalProven &&
    certificates.technicalConformity && certificates.mechanicalInspection

def vehicleConditionMustBeRegistered (societeProhibitedReturn : Bool) : Bool :=
  societeProhibitedReturn

def recalibrationExceptionApplies (appraisalRequired solelyForDynamicRecalibration
    temporaryRegistrationForRecalibration : Bool) : Bool :=
  appraisalRequired && solelyForDynamicRecalibration && temporaryRegistrationForRecalibration

def forwardingOrNoticeFine (coveredInsurerOrExemptOwner violated546_2 violated546_5_1 : Bool) :
    Option (Nat × Nat) :=
  if (coveredInsurerOrExemptOwner && violated546_2) || violated546_5_1 then
    some (100, 200)
  else none

def unauthorizedReturnFine (violatedCoveredRebuildRestriction : Bool) : Option (Nat × Nat) :=
  if violatedCoveredRebuildRestriction then some (300, 600) else none

def falseAppraisalFine (certificateIssuedContraryTo546_5 forwardedFalseOrInaccurateResult :
    Bool) : Option (Nat × Nat) :=
  unauthorizedReturnFine (certificateIssuedContraryTo546_5 || forwardedFalseOrInaccurateResult)

def societeMayAdmitEvidence (relevant mayServeInterestsOfJustice : Bool) : Bool :=
  relevant && mayServeInterestsOfJustice

end QuebecLaw.HighwaySafety.RebuiltVehicleCompliance
