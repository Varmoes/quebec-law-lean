namespace QuebecLaw.LabourStandards

structure LabourStandardsFineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq, Repr

inductive RequiredRecordBreach where
  | failsNeglectsOrRefusesToKeep
  | destroysAltersOrFalsifies
  | other
  deriving DecidableEq, Repr

private def ordinaryPenalRange (naturalPerson : Bool) : LabourStandardsFineRange :=
  if naturalPerson then ⟨1000, 10000⟩ else ⟨2000, 20000⟩

def section139RecordFine
    (employer requiredRecordUnderActOrRegulation naturalPerson : Bool)
    (breach : RequiredRecordBreach) : Option LabourStandardsFineRange :=
  if employer && requiredRecordUnderActOrRegulation && breach != .other then
    some (ordinaryPenalRange naturalPerson)
  else none

inductive CommissionInterferenceOrBreach where
  | hindersCommissionOrAuthorizedPersonInFunctions
  | deceivesCommissionByConcealmentOrFalseDeclaration
  | refusesInformationOrDocumentCommissionEntitledToObtain
  | concealsInquiryRelatedDocumentOrProperty
  | partyToBelowStandardAgreement
  | otherContravention (coveredByStatutoryException : Bool)
  deriving DecidableEq, Repr

def section140OffenceEstablished : CommissionInterferenceOrBreach → Bool
  | .otherContravention exempt => !exempt
  | _ => true

def section140Fine
    (ground : CommissionInterferenceOrBreach) (naturalPerson : Bool) :
    Option LabourStandardsFineRange :=
  if section140OffenceEstablished ground then some (ordinaryPenalRange naturalPerson) else none

inductive SpecificLabourStandardsDuty where
  | harassmentSections81_19To81_20_1
  | childWorkSections84_2To84_7
  | agencySections92_5And92_6
  | other
  deriving DecidableEq, Repr

def section140_1Fine (duty : SpecificLabourStandardsDuty)
    (contravened naturalPerson : Bool) : Option LabourStandardsFineRange :=
  if contravened && duty != .other then
    some (if naturalPerson then ⟨1000, 25000⟩ else ⟨2000, 50000⟩)
  else none

end QuebecLaw.LabourStandards
