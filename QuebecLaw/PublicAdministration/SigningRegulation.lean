namespace QuebecLaw.PublicAdministration.SigningRegulation

/-- Sections 1 and 2. The document must fall within the listed office's authority,
    subject to other applicable statutory conditions. -/
def maySignAlone (historicalVersionApplies otherLegalConditionsSatisfied
    documentWithinListedOfficeAuthority holdsListedOffice
    authorizedInWritingAsActingOfficer isHierarchicalSuperior : Prop) : Prop :=
  historicalVersionApplies ∧ otherLegalConditionsSatisfied ∧ documentWithinListedOfficeAuthority ∧
    (holdsListedOffice ∨ authorizedInWritingAsActingOfficer ∨ isHierarchicalSuperior)

/-- Section 3. Inputs are the components before adding the applicable sales taxes. -/
def amountForThreshold (pretaxComponents : List Nat) : Nat :=
  pretaxComponents.sum

/-- Section 4. The rider's own amount is tested, in the same units as the ceiling. -/
def riderWithinCeiling (riderAmount ceiling : Nat) : Prop :=
  riderAmount ≤ ceiling

inductive ArchivedWording
  | french
  | english

/-- Section 5(1). The French text includes the $25,000 boundary and the English
    text excludes it. A qualifying catalogue acquisition has no ceiling. -/
def associateSupplyAmountAuthorized (wording : ArchivedWording) (qualifyingCatalogue : Prop)
    (pretaxDollars : Nat) : Prop :=
  qualifyingCatalogue ∨ match wording with
  | .french => pretaxDollars ≤ 25000
  | .english => pretaxDollars < 25000

/-- Sections 9(1) and 10(1). These ceilings concern supply contracts only. -/
def materialResourcesSupplyCeiling (qualifyingCatalogue : Bool) : Nat :=
  if qualifyingCatalogue then 250000 else 25000

def financialResourcesSupplyCeiling (qualifyingCatalogue : Bool) : Nat :=
  if qualifyingCatalogue then 25000 else 20000

/-- Regulatory scope as displayed in the archive. Later matters require
    establishing the applicable successor or transitional rule separately. -/
def archivedSigningVersionApplies (verifiedApplicableVersion : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20211113 ≤ dateYYYYMMDD ∧ dateYYYYMMDD < 20240522

inductive ServiceCategory
  | specifiedSpecialist
  | finance
  | banking
  | legal
  | travel
  | insurance
  | auxiliaryGoodsTransportOrHandling
  | other
  deriving DecidableEq

inductive SigningDocument
  | supplies (qualifyingCatalogue : Bool) (pretaxDollars : Nat)
  | services (category : ServiceCategory) (legalPersonProvider naturalPersonProvider personnelSupply : Bool)
      (pretaxDollars : Nat)
  | construction (pretaxDollars : Nat)
  | movablePropertyAlienation
  | settlementOrDischarge
  | specialFundManagement
  | debtorIncomeGarnishmentDeclaration
  | retentionSchedule (attachedClassificationPlan : Bool)

/-- Section 5. This checks documentary scope only. Use the authority and
    applicability checks in sections 1 and 2 before applying the result. -/
def associateSecretaryDocumentScope (wording : ArchivedWording) : SigningDocument → Prop
  | .supplies catalogue amount => associateSupplyAmountAuthorized wording (catalogue = true) amount
  | .services category legalPerson naturalPerson personnel amount =>
      category = .specifiedSpecialist ∨ category = .finance ∨ category = .banking ∨
      category = .legal ∨ category = .travel ∨
      (category = .other ∧ (legalPerson = true → amount ≤ 250000) ∧
        (naturalPerson = true ∨ personnel = true → amount ≤ 100000))
  | .settlementOrDischarge => True
  | _ => False

/-- Section 6. Attestation prescribed by paragraph 4 of section 8 of the directive. -/
def publicContractsSecretaryTenderAttestationScope
    (selectionCommitteeSecretaryForServiceTenders prescribedByDirective : Prop) : Prop :=
  selectionCommitteeSecretaryForServiceTenders ∧ prescribedByDirective

/-- Section 7. Attestation and recipient eligibility under the cited regulations. -/
def publicContractsSecretaryEqualOpportunityAttestationScope
    (equalOpportunityCommitment qualifyingRecipient issuedUnderSupplyOrServicesRegulation : Prop) : Prop :=
  equalOpportunityCommitment ∧ qualifyingRecipient ∧ issuedUnderSupplyOrServicesRegulation

/-- Section 8. Includes section 5 documents to the extent authorized there. -/
def administrativeDirectorGeneralDocumentScope (wording : ArchivedWording)
    (movablePropertyRulesSatisfied : Prop) (document : SigningDocument) : Prop :=
  match document with
  | .construction _ | .specialFundManagement | .debtorIncomeGarnishmentDeclaration => True
  | .movablePropertyAlienation => movablePropertyRulesSatisfied
  | .retentionSchedule attached => attached = true
  | _ => associateSecretaryDocumentScope wording document

/-- Section 9. Insurance is a separate class from capped service contracts. -/
def materialResourcesDocumentScope (movablePropertyRulesSatisfied : Prop) :
    SigningDocument → Prop
  | .supplies catalogue amount => amount ≤ materialResourcesSupplyCeiling catalogue
  | .construction amount => amount ≤ 100000
  | .services .insurance _ _ _ _ => True
  | .services category legalPerson naturalPerson personnel amount =>
      legalPerson = false ∧ category ≠ .specifiedSpecialist ∧ category ≠ .finance ∧
      category ≠ .banking ∧ category ≠ .legal ∧
      amount ≤ (if naturalPerson || personnel then 10000 else 100000)
  | .movablePropertyAlienation => movablePropertyRulesSatisfied
  | .settlementOrDischarge => True
  | .retentionSchedule attached => attached = true
  | _ => False

/-- Section 10. The reduced ceiling does not override a service exclusion. -/
def financialResourcesDocumentScope : SigningDocument → Prop
  | .supplies catalogue amount => amount ≤ financialResourcesSupplyCeiling catalogue
  | .services category legalPerson naturalPerson personnel amount =>
      legalPerson = false ∧ category ≠ .insurance ∧ category ≠ .auxiliaryGoodsTransportOrHandling ∧
      category ≠ .specifiedSpecialist ∧ amount ≤ (if naturalPerson || personnel then 10000 else 25000)
  | _ => False

/-- Section 11. The $25,000 ceiling applies also to travel services. -/
def directorGeneralOrSeniorDirectorDocumentScope : SigningDocument → Prop
  | .supplies catalogue amount => amount ≤ materialResourcesSupplyCeiling catalogue
  | .services category _ naturalPerson personnel amount =>
      category ≠ .insurance ∧ category ≠ .finance ∧ category ≠ .banking ∧
      category ≠ .auxiliaryGoodsTransportOrHandling ∧
      (if naturalPerson || personnel then amount ≤ 25000
        else if category = .travel then amount ≤ 25000 else amount ≤ 100000)
  | .settlementOrDischarge => True
  | _ => False

/-- Section 12. Incorporates section 11 and adds debtor-income declarations. -/
def humanResourcesDirectorDocumentScope (document : SigningDocument) : Prop :=
  match document with
  | .debtorIncomeGarnishmentDeclaration => True
  | _ => directorGeneralOrSeniorDirectorDocumentScope document

/-- Section 13. Services exclusions and provider or personnel ceilings are distinct. -/
def directorDocumentScope : SigningDocument → Prop
  | .supplies catalogue amount => amount ≤ financialResourcesSupplyCeiling catalogue
  | .services category _ naturalPerson personnel amount =>
      category ≠ .insurance ∧ category ≠ .finance ∧ category ≠ .banking ∧
      category ≠ .auxiliaryGoodsTransportOrHandling ∧
      amount ≤ (if naturalPerson || personnel then 10000 else 25000)
  | _ => False

/-- Section 14. The services branch is confined to the listed specialists. -/
def assistantDirectorDocumentScope : SigningDocument → Prop
  | .supplies catalogue amount => amount ≤ financialResourcesSupplyCeiling catalogue
  | .services .specifiedSpecialist _ _ _ amount => amount ≤ 25000
  | _ => False

/-- Section 15. Technology-based affixing is authorized for the chair's signature. -/
def chairSignatureMayUseInformationTechnology
    (applicableArchivedVersion signatureOfChair : Prop) : Prop :=
  applicableArchivedVersion ∧ signatureOfChair

/-- Section 16. This is the predecessor identifier the regulation replaces. -/
def replacesFormerSigningRegulation (chapter : String) (regulationNumber : Nat) : Prop :=
  chapter = "A-6.01" ∧ regulationNumber = 4

end QuebecLaw.PublicAdministration.SigningRegulation
