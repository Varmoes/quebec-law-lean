namespace QuebecLaw.MunicipalContracts.TerritorialQualification2026

inductive ContractKind where
  | supply | construction | services | partnership
  deriving DecidableEq

inductive DocumentKind where
  | openTender | writtenInvitationTender | goodsCertification | enterpriseQualification
  deriving DecidableEq

inductive OriginRestriction where
  | quebecOrOntario | canada | cetaTerritory
  deriving DecidableEq

/-- Section 14. Dates are validated YYYYMMDD civil dates. -/
def commencedOn (date : Nat) : Prop :=
  20260401 ≤ date

/-- Section 1. Qualification and certification must relate to a covered award. -/
def documentWithinScope (date : Nat) (publishedOrSentByMunicipalBody
    section22ProcessForCoveredAward : Prop) (document : DocumentKind) : Prop :=
  commencedOn date ∧ publishedOrSentByMunicipalBody ∧
    match document with
    | .openTender | .writtenInvitationTender => True
    | .goodsCertification | .enterpriseQualification => section22ProcessForCoveredAward

/-- Section 1. For the regulation's agreement rules, a body outside the direct scope
of an intergovernmental agreement is treated as a local municipality. -/
def deemedLocalMunicipalityForAgreementRules (municipalBody directlySubjectToAgreement :
    Prop) : Prop :=
  municipalBody ∧ ¬ directlySubjectToAgreement

/-- Section 2. The CETA services classification comes from the companion threshold
and time periods regulation made on 27 January 2026. -/
def servicesCoveredByCeta (kind : ContractKind) (meetsCompanionRegulationDefinition : Prop) :
    Prop :=
  kind = .services ∧ meetsCompanionRegulationDefinition

/-- Sections 3–5. Certification is expressly available here only for supply or
partnership contracts. Enterprise qualification applies to all four kinds. -/
def originDocumentEligible (kind : ContractKind) : DocumentKind → Prop
  | .openTender | .enterpriseQualification => True
  | .goodsCertification => kind = .supply ∨ kind = .partnership
  | .writtenInvitationTender => False

/-- Sections 3–5. The applicable agreement thresholds and contract coverage are inputs.
The construction permissions are stated independently because the source predicates
can overlap. A permission is not a requirement to impose a territorial restriction. -/
def enterpriseOriginRestrictionAllowed (date : Nat) (kind : ContractKind)
    (document : DocumentKind) (restriction : OriginRestriction)
    (expenditure cftaThreshold cetaThreshold : Nat) (cetaCoveredServices : Prop) : Prop :=
  commencedOn date ∧ originDocumentEligible kind document ∧
    match kind, restriction with
    | .construction, .quebecOrOntario => expenditure < cftaThreshold
    | .services, .canada => expenditure < cetaThreshold ∨ ¬ cetaCoveredServices
    | .services, .cetaTerritory => cetaCoveredServices ∧ cetaThreshold ≤ expenditure
    | _, .canada => expenditure < cetaThreshold
    | _, .cetaTerritory => cetaThreshold ≤ expenditure
    | _, .quebecOrOntario => False

/-- Section 6. This condition concerns the origin of inputs or participating
enterprises, rather than the establishment of the tenderer itself. -/
def canadianContentRequirementAllowed (date : Nat) (kind : ContractKind)
    (document : DocumentKind) (expenditure cetaThreshold : Nat)
    (cetaCoveredServices : Prop) : Prop :=
  commencedOn date ∧
    match kind with
    | .services =>
      (document = .openTender ∨ document = .enterpriseQualification) ∧
        (expenditure < cetaThreshold ∨ ¬ cetaCoveredServices)
    | _ => document ≠ .writtenInvitationTender ∧ expenditure < cetaThreshold

inductive OpenEvaluationMethod where
  | overallCriteria | deferredPrice | adaptedProject | other
  deriving DecidableEq

/-- Section 7. For the tender route, only the listed evaluation methods qualify.
The certification and qualification publication route is separate. -/
def canadianContentCriterionAllowed (sectionSixEligible : Prop) (document : DocumentKind)
    (method : OpenEvaluationMethod) (criterionMaxPoints totalPoints : Nat) : Prop :=
  sectionSixEligible ∧ 0 < totalPoints ∧ 10 * criterionMaxPoints ≤ totalPoints ∧
    match document with
    | .openTender => method ≠ .other
    | .goodsCertification | .enterpriseQualification => True
    | .writtenInvitationTender => False

/-- Section 8. Canadian assembly suffices for the section 6–7 deeming rule. -/
def goodsDeemedCanadianForContent (assembledInCanada : Prop) : Prop :=
  assembledInCanada

/-- Section 9. Single design-build contract for transportation infrastructure. -/
def canadianEngineeringProviderConditionAllowed (date : Nat) (openProcedure
    singleDesignBuildTransportInfrastructureContract relatedEngineeringServices : Prop) : Prop :=
  commencedOn date ∧ openProcedure ∧ singleDesignBuildTransportInfrastructureContract ∧
    relatedEngineeringServices

/-- Section 10. Services for the public in an operating contract. -/
def canadianPublicServiceProviderConditionAllowed (date : Nat) (openProcedure
    equipmentOrInfrastructureOperatingContract serviceIntendedForPublic : Prop) : Prop :=
  commencedOn date ∧ openProcedure ∧ equipmentOrInfrastructureOperatingContract ∧
    serviceIntendedForPublic

/-- Section 11. The mandatory share is capped at 25% and includes statutory final assembly.
The second paragraph's constituent work is verified as an input. -/
def canadianVehicleSubcontractRequirementAllowed (date : Nat) (openProcedure
    massTransitVehicleAcquisition finalAssemblyIncluded : Prop)
    (requiredCanadianSubcontractValue totalContractValue : Nat) : Prop :=
  commencedOn date ∧ openProcedure ∧ massTransitVehicleAcquisition ∧ finalAssemblyIncluded ∧
    0 < totalContractValue ∧ 4 * requiredCanadianSubcontractValue ≤ totalContractValue

/-- Section 12. A territorial criterion may be provided in written invitation
tender documents, subject to applicable higher-level rules. -/
def writtenInvitationTerritorialCriterionAllowed (date : Nat)
    (writtenInvitationTenderDocuments : Prop) : Prop :=
  commencedOn date ∧ writtenInvitationTenderDocuments

/-- Section 13. The revoked sequence consists of sections 3 through 4.3, with inserts. -/
def legacyRegulationProvisionRevoked (date : Nat) (provision : Nat × Nat) : Prop :=
  commencedOn date ∧
    (provision.1 = 3 ∨ (provision.1 = 4 ∧ provision.2 ≤ 3))

end QuebecLaw.MunicipalContracts.TerritorialQualification2026
