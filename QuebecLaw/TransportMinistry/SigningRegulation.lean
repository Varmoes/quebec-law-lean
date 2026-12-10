namespace QuebecLaw.TransportMinistry.SigningRegulation

/-- Section 1. Qualification and other legal conditions for signing alone. -/
def maySignAlone
    (holdsListedOffice hasWrittenInterimOrTemporaryAuthority
      documentWithinAuthority otherLegalConditionsMet : Prop) : Prop :=
  (holdsListedOffice ∨ hasWrittenInterimOrTemporaryAuthority) ∧
    documentWithinAuthority ∧ otherLegalConditionsMet

/-- Section 2. A hierarchical superior can sign a document within the subordinate's authority. -/
def hierarchicalSuperiorMaySign
    (isHierarchicalSuperior subordinateMaySign : Prop) : Prop :=
  isHierarchicalSuperior ∧ subordinateMaySign

/-- Section 3. All amounts use the same monetary unit. Gross includes both stated taxes. -/
def taxExclusiveAmount (gross qst federalSalesTax : Nat) (net : Nat) : Prop :=
  net + qst + federalSalesTax = gross

/-- Section 4. A rider within sections 5–11 is tested at its own amount. -/
def signingAmountForRider (riderAmount : Nat) : Nat :=
  riderAmount

/-- Contract classes used in the signing limits below. -/
inductive ContractClass where
  | legalServices
  | ordinaryServices
  | technicalServices
  | ordinarySupply
  | granularMaterials
  | naturalMaterialRemoval
  | construction
  | movablePropertyDisposal
  | concession
  | servicesAndEquipmentLease
  | subsidy

/-- Section 5. Financial exceptions for an associate or assistant deputy minister,
    applied to the modeled classes in the signer's sector. -/
def associateOrAssistantDeputyMinisterMaySign
    (inSector : Prop) (kind : ContractClass) (dollars : Nat) : Prop :=
  inSector ∧
    match kind with
    | .ordinaryServices | .technicalServices => dollars ≤ 15000000
    | .ordinarySupply | .granularMaterials | .naturalMaterialRemoval | .construction =>
      dollars ≤ 25000000
    | _ => True

/-- Section 6. Listed contract limits for senior directors general, directors general and their
    assistants. -/
def directorGeneralContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .legalServices => True
  | .ordinaryServices | .technicalServices => dollars ≤ 3000000
  | .ordinarySupply | .granularMaterials | .naturalMaterialRemoval |
    .movablePropertyDisposal | .concession | .servicesAndEquipmentLease => dollars ≤ 2000000
  | .construction => dollars ≤ 15000000
  | .subsidy => dollars ≤ 5000000

/-- Section 7. Listed contract limits for directors. -/
def directorContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .legalServices => True
  | .construction => dollars ≤ 10000000
  | _ => dollars ≤ 1000000

/-- Section 8. Selected contract limits for assistant directors, service heads and division heads. -/
def assistantDirectorContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .technicalServices => dollars ≤ 1000000
  | .granularMaterials => dollars ≤ 200000
  | .ordinaryServices | .ordinarySupply | .naturalMaterialRemoval | .construction |
    .movablePropertyDisposal | .servicesAndEquipmentLease => dollars ≤ 100000
  | .legalServices | .concession | .subsidy => False

/-- Section 8(10.1). Authority for the two specified notices under E-25, s. 38. -/
def assistantDirectorMaySignExpropriationNotice
    (inSector transferNotice intentionToRegisterTransferNotice : Prop) : Prop :=
  inSector ∧ (transferNotice ∨ intentionToRegisterTransferNotice)

/-- Section 9. Selected contract limits for heads of operations. -/
def headOfOperationsContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .technicalServices => dollars ≤ 1000000
  | .granularMaterials => dollars ≤ 200000
  | .naturalMaterialRemoval | .construction => dollars ≤ 100000
  | .ordinaryServices | .ordinarySupply | .movablePropertyDisposal |
    .servicesAndEquipmentLease => dollars ≤ 25000
  | .legalServices | .concession | .subsidy => False

/-- Section 10. Listed contract limits for the specified rolling stock centre managers. -/
def rollingStockManagerContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .ordinaryServices | .technicalServices | .ordinarySupply | .granularMaterials |
    .naturalMaterialRemoval | .construction | .movablePropertyDisposal |
    .servicesAndEquipmentLease => dollars ≤ 25000
  | .legalServices | .concession | .subsidy => False

/-- Section 11. Listed contract limits for supplies personnel and specified centre personnel. -/
def suppliesOrMachineShopContractWithinLimit (kind : ContractClass) (dollars : Nat) : Prop :=
  match kind with
  | .technicalServices | .ordinarySupply | .granularMaterials | .naturalMaterialRemoval =>
    dollars ≤ 5000
  | _ => False

/-- Section 12. Permit classes eligible for automatic signature or specified facsimile. -/
def eligibleSpecialPermit (highwaySafetyCodeSection : Nat) : Prop :=
  highwaySafetyCodeSection = 463 ∨ highwaySafetyCodeSection = 633

/-- Section 13. Prior regulation replaced by the signing regulation. -/
def replacesFormerSigningRegulation (chapter : String) (regulationNumber : Nat) : Prop :=
  chapter = "M-28" ∧ regulationNumber = 5

end QuebecLaw.TransportMinistry.SigningRegulation
