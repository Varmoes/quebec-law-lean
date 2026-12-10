namespace QuebecLaw.MunicipalAffairsMinistry.SigningRegulation

/-- Use the archived text only after verifying its historical application to the document. -/
structure HistoricalScope where
  archivedVersionApplies : Prop

/-- §§1–2. Classified coverage and definition of a public body. -/
def signingRegulationCovers (scope : HistoricalScope)
    (ministryPublicServant coveredExternalPublicServant : Prop) : Prop :=
  scope.archivedVersionApplies ∧ (ministryPublicServant ∨ coveredExternalPublicServant)

def publicBodyWithinRegulation (scope : HistoricalScope) (withinAccessActSection3 : Prop) : Prop :=
  scope.archivedVersionApplies ∧ withinAccessActSection3

/-- §3. Thresholds apply to the expenditure exclusive of the listed sales taxes. -/
def signingExpenditureDollars (gross listedTaxes : Nat) : Option Nat :=
  if listedTaxes ≤ gross then some (gross - listedTaxes) else none

/-- §4. Ministerial attribution of a signature given in accordance with the regulation. -/
def signatureBindsMinister (scope : HistoricalScope) (signedInAccordance : Prop) : Prop :=
  scope.archivedVersionApplies ∧ signedInAccordance

/-- §5. Superior's derivative authority and special threshold for an
assistant or associate deputy minister. -/
def superiorSigningAuthority (scope : HistoricalScope)
    (hierarchicalSuperior subordinateOtherwiseAuthorized subordinateMaySignAtAmount
      superiorAssistantOrAssociateDeputyMinister : Prop) (netDollars : Nat) : Prop :=
  scope.archivedVersionApplies ∧ hierarchicalSuperior ∧ subordinateOtherwiseAuthorized ∧
    (subordinateMaySignAtAmount ∨
      (superiorAssistantOrAssociateDeputyMinister ∧ netDollars ≤ 100000))

/-- §6. Acting appointment or temporary replacement can qualify. -/
def temporarySigningAuthority (scope : HistoricalScope)
    (positionOtherwiseAuthorized actingHolder temporarilyReplacingAssistantOrAssociate : Prop) :
    Prop :=
  scope.archivedVersionApplies ∧ positionOtherwiseAuthorized ∧
    (actingHolder ∨ temporarilyReplacingAssistantOrAssociate)

inductive DocumentClass where
  | tenderDocument
  | services
  | supplies
  | construction
  | publicBodyService
  | infrastructureApplicationOrCommitment
  | approvedProgramSubsidyDocument
  | outsideProgramSubsidyDocument
  | outsideProgramSubsidyAgreement
  | approvedProgramSubsidyAgreement
  | listedIndustrialAuthorization
  | listedMunicipalPowersDocument
  | listedElectionsDocument
  | listedPlanningOpinion
  | listedDevelopmentAgreement
  | municipalTaxation264Document
  | planningExtension
  | landUseOpinionRequest
  | montrealMetropolitanOpinionRequest
  | borrowingOrSurplus
  | security
  | reserveBylaw
  | territorialOrganizationExtension
  | housingApproval
  deriving DecidableEq, Repr

inductive SigningProvision where
  | s7 | s10 | s11 | s12 | s12_1 | s13 | s14 | s14_1 | s15
  | s17 | s18 | s19 | s20 | s20_1 | s20_2 | s20_3
  | s21 | s22 | s23 | s23_1 | s24 | s25
  deriving DecidableEq, Repr

open DocumentClass

/-- A documentary rule describes a covered class and, where applicable, a
ceiling in dollars net of the taxes excluded under §3. -/
structure DocumentRule where
  classes : List DocumentClass
  ceiling : Option Nat

private def basicProcurement : List DocumentClass :=
  [.tenderDocument, .services, .supplies, .publicBodyService]

private def branchProcurement : List DocumentClass :=
  basicProcurement ++ [.outsideProgramSubsidyAgreement]

private def serviceOfficeDocuments : List DocumentClass :=
  branchProcurement ++ [.approvedProgramSubsidyAgreement]

private def municipalFinanceApprovals : List DocumentClass :=
  [.borrowingOrSurplus, .security, .reserveBylaw]

private def capped (classes : List DocumentClass) (dollars : Nat) : DocumentRule :=
  ⟨classes, some dollars⟩

private def unqualifiedAmount (classes : List DocumentClass) : DocumentRule :=
  ⟨classes, none⟩

/-- Direct additions under each provision, with general authorizations under
other provisions applied separately. Role and responsibility are classified
from the statute and organizational facts. -/
def directDocumentRules : SigningProvision → List DocumentRule
  | .s7 => [capped (basicProcurement ++ [.outsideProgramSubsidyDocument]) 50000]
  | .s10 =>
      [unqualifiedAmount [.approvedProgramSubsidyDocument, .outsideProgramSubsidyDocument,
        .listedIndustrialAuthorization, .listedMunicipalPowersDocument, .listedElectionsDocument,
        .listedPlanningOpinion, .listedDevelopmentAgreement]]
  | .s11 => [unqualifiedAmount [.approvedProgramSubsidyDocument], capped branchProcurement 50000]
  | .s12 =>
      [unqualifiedAmount [.supplies, .construction, .infrastructureApplicationOrCommitment,
        .publicBodyService, .outsideProgramSubsidyAgreement],
        capped [.tenderDocument, .services] 100000]
  | .s12_1 => [capped basicProcurement 100000]
  | .s13 => [unqualifiedAmount [.outsideProgramSubsidyDocument]]
  | .s14 => [unqualifiedAmount [.municipalTaxation264Document]]
  | .s14_1 | .s15 =>
      [unqualifiedAmount [.approvedProgramSubsidyDocument], capped branchProcurement 25000]
  | .s17 => [unqualifiedAmount [.listedPlanningOpinion, .planningExtension, .landUseOpinionRequest]]
  | .s18 =>
      [unqualifiedAmount [.listedPlanningOpinion, .planningExtension, .montrealMetropolitanOpinionRequest]]
  | .s19 | .s23_1 => [unqualifiedAmount municipalFinanceApprovals]
  | .s20 => [unqualifiedAmount [.planningExtension, .territorialOrganizationExtension]]
  | .s20_1 => [unqualifiedAmount [.approvedProgramSubsidyDocument], capped branchProcurement 50000]
  | .s20_2 => [unqualifiedAmount [.housingApproval]]
  | .s20_3 =>
      [capped (branchProcurement ++ [.construction, .infrastructureApplicationOrCommitment]) 100000]
  | .s21 | .s22 => [capped serviceOfficeDocuments 10000]
  | .s23 => [capped serviceOfficeDocuments 25000]
  | .s24 => [capped (basicProcurement ++ [.construction, .infrastructureApplicationOrCommitment]) 25000]
  | .s25 => [capped [.services, .supplies, .construction] 5000]

def directSigningAuthority (scope : HistoricalScope) (holdsRoleWithRelevantResponsibilities : Prop)
    (provision : SigningProvision) (document : DocumentClass) (netDollars : Nat) : Prop :=
  scope.archivedVersionApplies ∧ holdsRoleWithRelevantResponsibilities ∧
    ∃ rule ∈ directDocumentRules provision,
      document ∈ rule.classes ∧ ∀ ceiling ∈ rule.ceiling.toList, netDollars ≤ ceiling

/-- §26. The applicable original regulation replaced the instrument numbered r. 2. -/
def replacesFormerSigningRegulation (scope : HistoricalScope) (regulationNumber : Nat) : Prop :=
  scope.archivedVersionApplies ∧ regulationNumber = 2

end QuebecLaw.MunicipalAffairsMinistry.SigningRegulation
