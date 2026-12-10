namespace QuebecLaw.MunicipalContracts.ProcurementThresholds2026

inductive AwardProcedure where
  | openProcedure
  | writtenInvitation
  | requestForQuotationToQualifiedEnterprises
  deriving DecidableEq, Repr

inductive DeadlineStartEvent where
  | electronicTenderNoticePublication
  | transmissionOfInvitations
  deriving DecidableEq, Repr

/-- Section 1 distinguishes the notice and invitation start events. -/
def ordinaryDeadlineStart : AwardProcedure → Option DeadlineStartEvent
  | .openProcedure => some .electronicTenderNoticePublication
  | .writtenInvitation => some .transmissionOfInvitations
  | .requestForQuotationToQualifiedEnterprises => none

def treatAsLocalMunicipality (subjectToIntergovernmentalAgreement : Prop) : Prop :=
  ¬ subjectToIntergovernmentalAgreement

/-- Section 2 classes, with the two express exceptions classified separately. -/
inductive ServiceClass where
  | courierOrMail | fax | realEstate | computer | officeEquipmentMaintenanceOrRepair
  | managementConsulting | engineering | architecture | landUseAndPlanning
  | testingAnalysisOrInspectionForQualityControl | buildingCleaning | machineryOrEquipmentRepair
  | purification | garbageRemoval | road
  | hrArbitrationMediationOrConciliation | engineeringForSingleTransportDesignAndConstruction
  | other
  deriving DecidableEq, Repr

def serviceCoveredByCeta : ServiceClass → Bool
  | .hrArbitrationMediationOrConciliation | .engineeringForSingleTransportDesignAndConstruction
  | .other => false
  | _ => true

/-- Section 3 uses the lowest applicable agreement threshold in a common currency unit. -/
def openProcedureThreshold (applicableAgreementThresholds : List Nat) : Option Nat :=
  match applicableAgreementThresholds with
  | [] => none
  | threshold :: remaining => some (remaining.foldl min threshold)

def meetsOpenProcedureThreshold (expenditure : Nat) (applicableAgreementThresholds : List Nat) :
    Prop :=
  ∃ threshold, openProcedureThreshold applicableAgreementThresholds = some threshold ∧
    threshold ≤ expenditure

/-- Section 4. The CETA amount is supplied for the relevant municipal body and contract. -/
def openSupplyConstructionOrPartnershipDays
    (expenditure cetaThreshold : Nat) (electronicSubmission : Bool) : Nat :=
  if expenditure < cetaThreshold then 15
  else if electronicSubmission then 25
  else 30

/-- Section 5. Services outside the CETA definition always take the 15-day branch. -/
def openServicesDays (service : ServiceClass) (expenditure cetaThreshold : Nat)
    (electronicSubmission : Bool) : Nat :=
  if serviceCoveredByCeta service then
    openSupplyConstructionOrPartnershipDays expenditure cetaThreshold electronicSubmission
  else
    15

/-- Section 6 applies to ordinary written invitations. -/
def writtenInvitationDays : Nat := 8

/-- Section 7. A supplied override is verified against the published s. 22 document. -/
def qualifiedQuotationDays (publishedQualificationDays : Option Nat) : Nat :=
  min 10 (publishedQualificationDays.getD 10)

/-- Section 8 names these C-19, r. 5 provisions. -/
def revokedC19R5Sections : List Nat := [1, 2]

/-- Section 9, encoded as YYYYMMDD. -/
def regulationCommencementDate : Nat := 20260401

end QuebecLaw.MunicipalContracts.ProcurementThresholds2026
