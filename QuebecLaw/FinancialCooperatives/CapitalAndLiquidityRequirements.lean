namespace QuebecLaw.FinancialCooperatives.CapitalAndLiquidityRequirements

/-- Section 440.1. Network sustainability criterion and additional federation sustainability criterion. -/
def NetworkCapitalPracticeSatisfied
    (providesAdequateNetworkCapital federation providesAdequateOwnCapital : Prop) : Prop :=
  providesAdequateNetworkCapital ∧ (federation → providesAdequateOwnCapital)

/-- Section 441. Network capital assurance and three standard-setting subjects. -/
def FederationCapitalOversightSatisfied
    (networkCapitalAdequate standardsForAdequacy standardsForElements standardsForProportions : Prop) : Prop :=
  networkCapitalAdequate ∧ standardsForAdequacy ∧ standardsForElements ∧ standardsForProportions

/-- Section 443. Network capital finding, notice and observations gate for ordering a program. -/
def NetworkProgramOrderAvailable
    (authorityConsidersNetworkCapitalInadequate federationNotified opportunityForObservations : Prop) : Prop :=
  authorityConsidersNetworkCapitalInadequate ∧ federationNotified ∧ opportunityForObservations

/-- Section 444. Program contains federation measures and implementation limits. -/
def NetworkProgramSpecificationSatisfied
    (measuresDescribed timeLimitsIndicated : Prop) : Prop :=
  measuresDescribed ∧ timeLimitsIndicated

/-- Section 445. Adoption triggers submission for Authority approval. -/
def FederationProgramSubmissionSatisfied
    (adopted submittedForAuthorityApproval : Prop) : Prop :=
  adopted → submittedForAuthorityApproval

/-- Section 446. Joint implementation and federation oversight of credit unions. -/
def ApprovedNetworkProgramDutiesSatisfied
    (approved implementedByFederation implementedByCreditUnions federationEnsuresImplementation : Prop) : Prop :=
  approved → implementedByFederation ∧ implementedByCreditUnions ∧ federationEnsuresImplementation

/-- Section 447. Reporting triggered by an Authority requirement. -/
def NetworkImplementationReportSatisfied
    (authorityRequiresReport furnishedAtRequiredIntervals formAndTenorSatisfied : Prop) : Prop :=
  authorityRequiresReport → furnishedAtRequiredIntervals ∧ formAndTenorSatisfied

/-- Section 448. Authority exercises section 402.1 powers during program after advice. -/
def AuthorityMayExerciseProgramPowers
    (federationRequiredToImplementUnder443 programInEffect federationAdviceObtained : Prop) : Prop :=
  federationRequiredToImplementUnder443 ∧ programInEffect ∧ federationAdviceObtained

/-- Section 449. Authority implementation power on neglect. -/
def AuthorityMayImplementFederationProgram
    (federationNeglectedImplementation : Prop) : Prop :=
  federationNeglectedImplementation

/-- Section 449.1. Trigger for sections 443–449 to apply to federation apart from network credit unions. -/
def FederationOnlyProgramRulesApply
    (authorityConsidersFederationCapitalInadequate : Prop) : Prop :=
  authorityConsidersFederationCapitalInadequate

/-- Section 450. Independent credit-union division scope gate. -/
def IndependentCapitalDivisionApplies
    (creditUnion memberOfFederation : Prop) : Prop :=
  creditUnion ∧ ¬ memberOfFederation

/-- Section 451. Sustainability capital obligation within section 450 scope. -/
def IndependentCreditUnionCapitalSatisfied
    (capitalAdequateForSustainability : Prop) : Prop :=
  capitalAdequateForSustainability

/-- Section 453. Authority finding, notice and observations before independent program order. -/
def IndependentProgramOrderAvailable
    (authorityConsidersCapitalInadequate creditUnionNotified opportunityForObservations : Prop) : Prop :=
  authorityConsidersCapitalInadequate ∧ creditUnionNotified ∧ opportunityForObservations

/-- Section 454. Program describes credit-union measures and deadlines. -/
def IndependentProgramSpecificationSatisfied
    (measuresDescribed timeLimitsIndicated : Prop) : Prop :=
  measuresDescribed ∧ timeLimitsIndicated

/-- Section 455. Adopted program must be submitted for approval. -/
def IndependentProgramSubmissionSatisfied
    (adopted submittedForAuthorityApproval : Prop) : Prop :=
  adopted → submittedForAuthorityApproval

/-- Section 456. Authority program-setting power upon noncompliance. -/
def AuthorityMayEstablishIndependentProgram
    (creditUnionFailedToComplyWithOrder : Prop) : Prop :=
  creditUnionFailedToComplyWithOrder

/-- Section 457. Either Authority approval or establishment triggers implementation. -/
def IndependentImplementationRequired
    (approvedByAuthority establishedByAuthority : Prop) : Prop :=
  approvedByAuthority ∨ establishedByAuthority

/-- Section 458. Duty to supply required program report while bound to implement. -/
def IndependentImplementationReportSatisfied
    (requiredToImplement authorityRequiresReport furnishedAsRequired : Prop) : Prop :=
  requiredToImplement ∧ authorityRequiresReport → furnishedAsRequired

/-- Section 459. Any of three program defaults triggers deposit bar. -/
def DepositSolicitationAndReceiptBarApplies
    (defaultOfAdoption defaultOfImplementation defaultOfRequiredReport : Prop) : Prop :=
  defaultOfAdoption ∨ defaultOfImplementation ∨ defaultOfRequiredReport

/-- Section 460.1. Required liquidity principle for credit-union financial management. -/
def CreditUnionLiquidityPracticeSatisfied
    (providesAdequateAssetsToMeetLiabilitiesAsDue : Prop) : Prop :=
  providesAdequateAssetsToMeetLiabilitiesAsDue

/-- Section 461. Affiliated credit-union liquidity obligation. -/
def AffiliatedCreditUnionLiquiditySatisfied
    (federationMember adequateLiquidAssetsAsDue federationStandardsMet : Prop) : Prop :=
  federationMember → adequateLiquidAssetsAsDue ∧ federationStandardsMet

/-- Section 462. Federation administers section 461 assets under required by-laws. -/
def FederationAssetAdministrationSatisfied
    (applicableSection461Assets administeredUnderRequiredByLaws : Prop) : Prop :=
  applicableSection461Assets → administeredUnderRequiredByLaws

/-- Section 463. Reporting duty for fund assets distinct from those of the federation. -/
def SeparateFundReportingSatisfied
    (fundAssetsSeparate annualStatementsSent otherStatementsOrInformationRequired otherMaterialSent : Prop) : Prop :=
  fundAssetsSeparate → annualStatementsSent ∧ (otherStatementsOrInformationRequired → otherMaterialSent)

/-- Section 464. Unaffiliated credit-union asset obligation. -/
def IndependentCreditUnionLiquiditySatisfied
    (creditUnion memberOfFederation adequateAssetsAsDue : Prop) : Prop :=
  creditUnion ∧ ¬ memberOfFederation → adequateAssetsAsDue

/-- Section 466. Federation operational liquidity adequacy requirement. -/
def FederationLiquiditySatisfied
    (liquidAssetsAdequateForRequirementsAndObligations : Prop) : Prop :=
  liquidAssetsAdequateForRequirementsAndObligations

end QuebecLaw.FinancialCooperatives.CapitalAndLiquidityRequirements
