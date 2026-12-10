namespace QuebecLaw.HighwaySafety.ProceedingsAndResponsibilities

/-- Section 543.3.1. Issuance depends on the mechanic assignment, qualifying examination
and regulatory class. -/
def mechanicCompetencyCertificateRequired (assignedPreventiveMaintenance passedRecognizedExam
    regulatoryCase : Prop) : Prop :=
  assignedPreventiveMaintenance ∧ passedRecognizedExam ∧ regulatoryCase

/-- Section 543.3.2. A filed application permits exemptions within the Société's discretion. -/
def mechanicStandardsExemptionMayBeConsidered (applicationUnder543_2 : Prop) : Prop :=
  applicationUnder543_2

def mechanicStandardsExemptionMayBeRefused (applicationUnder543_2
    societeFindsQualificationsNotEquivalent : Prop) : Prop :=
  applicationUnder543_2 ∧ societeFindsQualificationsNotEquivalent

/-- Sections 543.4–543.6. Program certification, owner sticker duty and exclusive authority. -/
def ownerProgramCertificateRequired (societeFindsMinimumStandardsMet : Prop) : Prop :=
  societeFindsMinimumStandardsMet

def ownerStickerDuty (coveredByProgram : Prop) : Prop := coveredByProgram

def personMayAffixProgramSticker (holdsSocieteCertificate : Prop) : Prop :=
  holdsSocieteCertificate

/-- Section 543.7. Records must meet the prescribed form, content and retention requirements. -/
def maintenanceRecordsConform (recordsKept prescribedForm prescribedContent
    heldForRequiredPeriod : Prop) : Prop :=
  recordsKept ∧ prescribedForm ∧ prescribedContent ∧ heldForRequiredPeriod

/-- Sections 543.8 and 543.9. Third-party performance leaves owner duties in effect. -/
def ownerMaintenanceDutiesMet (minimumRegulatoryStandards safeOperatingOrder
    otherProgramStandards : Prop) : Prop :=
  minimumRegulatoryStandards ∧ safeOperatingOrder ∧ otherProgramStandards

def thirdPartyMaintenancePermitted (regulatoryConditionsMet : Prop) : Prop :=
  regulatoryConditionsMet

theorem thirdPartyWorkDoesNotDischargeOwner (regulatoryConditionsMet minimumStandards
    safeOperatingOrder programStandards : Prop)
    (facts : thirdPartyMaintenancePermitted regulatoryConditionsMet ∧
      ownerMaintenanceDutiesMet minimumStandards safeOperatingOrder programStandards) :
    ownerMaintenanceDutiesMet minimumStandards safeOperatingOrder programStandards :=
  facts.2

/-- Sections 543.10 and 543.11. Distinguish cancellation and a fresh application. -/
def cancellationAuthorized (regulatoryCase regulatoryConditionsMet : Prop) : Prop :=
  regulatoryCase ∧ regulatoryConditionsMet

def freshCertificationApplicationAllowed (certificationCancelled conditionsUnder543_3Met
    otherApplicableSocieteConditionsMet : Prop) : Prop :=
  certificationCancelled ∧ conditionsUnder543_3Met ∧ otherApplicableSocieteConditionsMet

/-- Section 543.12. Preventive-maintenance mechanic may supply proof of conformity in
the specified case of a minor defect and 48-hour notice. -/
def mechanicConformityProofAllowed (chapterApplies certificateShowsMinorDefect
    controllerIssued48HourNotice assignedPreventiveMaintenance : Prop) : Prop :=
  chapterApplies ∧ certificateShowsMinorDefect ∧ controllerIssued48HourNotice ∧
    assignedPreventiveMaintenance

/-- Section 543.13. The Société designates qualified personnel for the stated oversight scope. -/
def maintenanceInspectorDesignationAuthorized (societePersonnel requiredQualifications
    withinStatutoryOversightScope : Prop) : Prop :=
  societePersonnel ∧ requiredQualifications ∧ withinStatutoryOversightScope

/-- Section 543.14. Entry is limited to a designated inspector, a reasonable time and
a legally covered location. -/
def inspectionEntryAuthorized (designatedInspector reasonableTime coveredPlace : Prop) : Prop :=
  designatedInspector ∧ reasonableTime ∧ coveredPlace

def inspectionRecordsMustBeMadeAvailable (designatedInspector requestedCoveredRecords
    custodyPossessionOrControl : Prop) : Prop :=
  designatedInspector ∧ requestedCoveredRecords ∧ custodyPossessionOrControl

/-- Section 543.15. Identification and certificate on request. -/
def inspectorIdentificationRequirementMet (requested identified showedSocieteCertificate :
    Prop) : Prop :=
  requested → identified ∧ showedSocieteCertificate

abbrev FineBounds := Nat × Nat

/-- Sections 544 and 545. The latter applies a range to each discovered defect. -/
def section544Fine : FineBounds := (30, 60)

def section545Fine (defectsDiscovered : Nat) : FineBounds :=
  (100 * defectsDiscovered, 200 * defectsDiscovered)

inductive DefectSeverity where
  | minor | major
  deriving DecidableEq

/-- Section 545.1. Both editions show the section awaiting commencement. -/
def section545_1Fine (verifiedCommencement violationOf543_1 : Bool)
    (defect : DefectSeverity) : Option FineBounds :=
  if verifiedCommencement && violationOf543_1 then
    some (if defect == .minor then (60, 100) else (100, 200))
  else none

def section545_2Fine : FineBounds := (250, 750)

/-- Section 546. The special heavy driver range only covers the specified provisions. -/
def section546Fine (heavyVehicleDriverSpecialGround : Bool) : FineBounds :=
  if heavyVehicleDriverSpecialGround then (350, 1050) else (300, 600)

inductive PreventiveMaintenanceRegulatoryFineClass where
  | lower | higher

/-- Section 546.0.1. The regulation supplies the fine class and Title VIII.1 changes each range. -/
def section546_0_1Fine (titleVIII_1Applies : Bool) :
    PreventiveMaintenanceRegulatoryFineClass → FineBounds
  | .lower => if titleVIII_1Applies then (350, 1050) else (100, 200)
  | .higher => if titleVIII_1Applies then (700, 2100) else (300, 600)

def section546_0_2Fine (titleVIII_1Applies : Bool) : FineBounds :=
  if titleVIII_1Applies then (350, 1050) else (100, 200)

def section546_0_3Fine (heavyVehicleOwner : Bool) : FineBounds :=
  if heavyVehicleOwner then (700, 2100) else (300, 600)

/-- Section 546.0.4. The operative reference used here is the second paragraph of section
543.14. The other referenced section, 543.16, is repealed in both snapshots. -/
def section546_0_4Fine (contravened543_14SecondParagraph : Bool) : Option FineBounds :=
  if contravened543_14SecondParagraph then some (700, 2100) else none

/-- Section 546.1. Exclusive Société function exercisable by an authorized appointee. -/
def rebuiltVehicleAppraisalAuthorized (bySociete appointedToActForSociete
    appraisalConditionsMet : Prop) : Prop :=
  bySociete ∨ (appointedToActForSociete ∧ appraisalConditionsMet)

def rebuiltVehicleCertificateAuthorized (bySociete authorizedToIssueForSociete
    issuanceConditionsMet : Prop) : Prop :=
  bySociete ∨ (authorizedToIssueForSociete ∧ issuanceConditionsMet)

/-- Section 546.1.1. Registrar designation prevents rebuilding; notice binds the Société. -/
def vehicleMustNotBeRebuilt (registrarAssignedUnrebuildable : Prop) : Prop :=
  registrarAssignedUnrebuildable

def societeMustProhibitOperation (registrarAssignedUnrebuildable societeInformed : Prop) :
    Prop :=
  registrarAssignedUnrebuildable ∧ societeInformed

/-- Section 546.2. Insurer notification on payment for the two classified types of damage. -/
def insurerMustNotifyVehicleCondition (paysCompensation cannotBeRebuilt needsRebuilding
    compensationUsedForRepairs : Prop) : Prop :=
  paysCompensation ∧ (cannotBeRebuilt ∨ (needsRebuilding ∧ ¬ compensationUsedForRepairs))

def exemptOwnerMustNotifyOnTransfer (insuranceExemption ownershipTransferred
    vehicleCannotBeOrHasNotBeenRebuilt : Prop) : Prop :=
  insuranceExemption ∧ ownershipTransferred ∧ vehicleCannotBeOrHasNotBeenRebuilt

end QuebecLaw.HighwaySafety.ProceedingsAndResponsibilities
