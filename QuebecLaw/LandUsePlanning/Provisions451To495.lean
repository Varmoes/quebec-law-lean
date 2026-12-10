namespace QuebecLaw.LandUsePlanning.Provisions451To495

-- Sections 145.10–145.20.1
def developmentProgramBylawComplies (zone usesAndDensities procedure elementsAndDocuments
    criteria : Prop) : Prop :=
  zone ∧ usesAndDensities ∧ procedure ∧ elementsAndDocuments ∧ criteria

def developmentProgramDecisionComplies (committeeConsulted councilResolution copyToProponent :
    Prop) : Prop :=
  committeeConsulted ∧ councilResolution ∧ copyToProponent

def developmentProgramConditionWithinScope (ownerInProgramZone costs implementationPeriod
    financialGuarantees : Prop) : Prop :=
  ownerInProgramZone ∧ (costs ∨ implementationPeriod ∨ financialGuarantees)

def developmentProgramMayBeIntegrated (approved amendmentProcedureMet replacementBylaw : Prop) :
    Prop :=
  approved ∧ (amendmentProcedureMet ∨ replacementBylaw)

def architecturalPlanPermitGate (advisoryCommitteeExists bylawApplies planApproval : Prop) : Prop :=
  advisoryCommitteeExists → bylawApplies → planApproval

def architecturalPlanBylawComplies (zonesAndClasses objectivesAndCriteria minimumPlanContent
    requiredDocuments permitProcedure : Prop) : Prop :=
  zonesAndClasses ∧ objectivesAndCriteria ∧ minimumPlanContent ∧ requiredDocuments ∧
    permitProcedure

def differentiatedPlanRulesWithinScope (dependsOnZoneConstructionLandWorkOrCombination : Prop) :
    Prop :=
  dependsOnZoneConstructionLandWorkOrCombination

def architecturalPlanConsultationComplies (ordered sections125To127AppliedAsAdapted : Prop) :
    Prop :=
  ordered → sections125To127AppliedAsAdapted

def architecturalPlanDecisionComplies (committeeConsulted orderedConsultationCompleted
    plansConform approved refusalReasons : Prop) : Prop :=
  committeeConsulted ∧ orderedConsultationCompleted ∧ (approved ↔ plansConform) ∧
    (¬ approved → refusalReasons)

def architecturalApprovalConditionWithinScope (componentCosts implementationPeriod guarantees :
    Prop) : Prop :=
  componentCosts ∨ implementationPeriod ∨ guarantees

/-- Common permit suspension under sections 145.20.1 and 145.30. Timeliness
    inputs include whether the statutory window is still open. -/
def noticeOfMotionBarsPermit (noticeGiven coveredPermitWillBeConditional
    adoptionWindowOrTimelyAdoption commencementWindowOrTimelyCommencement : Prop) : Prop :=
  noticeGiven ∧ coveredPermitWillBeConditional ∧ adoptionWindowOrTimelyAdoption ∧
    commencementWindowOrTimelyCommencement

-- Sections 145.21–145.30.3
def infrastructureContributionRequirementAvailable (applicableBylaw infrastructureServiceIncrease
    benefitingSharedTransportation publicBody childcareCentre : Prop) : Prop :=
  applicableBylaw ∧ (infrastructureServiceIncrease ∨ benefitingSharedTransportation) ∧
    ¬ (publicBody ∨ childcareCentre)

def infrastructureAgreementRequirementAvailable (applicableBylaw qualifyingMunicipalWork
    costPaymentOrSharing : Prop) : Prop :=
  applicableBylaw ∧ qualifyingMunicipalWork ∧ costPaymentOrSharing

def contributionBylawFundComplies (leviesContribution dedicatedFundAndPermittedUse requiredEstimate
    simultaneousPublication : Prop) : Prop :=
  leviesContribution → dedicatedFundAndPermittedUse ∧ requiredEstimate ∧ simultaneousPublication

def unusedContributionSurplusComplies (residualSurplus proportionateApportionment
    paidByEndOfFollowingFiscalYear : Prop) : Prop :=
  residualSurplus → proportionateApportionment ∧ paidByEndOfFollowingFiscalYear

def municipalWorkAgreementFieldsComply (parties identifiedWorkAndResponsibleParty costsAllocated
    delayPenalty financialGuarantees allApplicableFields : Prop) : Prop :=
  parties ∧ identifiedWorkAndResponsibleParty ∧ costsAllocated ∧ delayPenalty ∧
    financialGuarantees ∧ allApplicableFields

def aliquotScheduleComplies (beneficiaryShareRequired scheduleIdentifiesImmovables
    scheduleSuppliesIdentificationCriteria : Prop) : Prop :=
  beneficiaryShareRequired → scheduleIdentifiesImmovables ∨ scheduleSuppliesIdentificationCriteria

def netAliquotShareRemittanceComplies (partNotDueToMunicipality collectionCostsDeducted remittedToClaimant : Prop) :
    Prop :=
  partNotDueToMunicipality → collectionCostsDeducted ∧ remittedToClaimant

def municipalWorksSections1To3Displaced (workUnderAgreement : Prop) : Prop :=
  workUnderAgreement

def municipalWorksFinancingRulesPreserved (workUnderAgreement financedByMunicipality : Prop) : Prop :=
  workUnderAgreement ∧ financedByMunicipality

def municipalAgreementExemptFromC19AndC271SpecifiedProvisions (coveredAgreement : Prop) : Prop :=
  coveredAgreement

def municipalContractingSection13Applies (coveredHolderWorkAgreement holderAwardedWorkContract
    agreementWhereHolderPerformsWork : Prop) : Prop :=
  coveredHolderWorkAgreement ∧ (holderAwardedWorkContract ∨ agreementWhereHolderPerformsWork)

def infrastructureAmountIsNeitherTaxCompensationNorTariff (paidUnder14522Clause4_5_7 : Prop) :
    Prop :=
  paidUnder14522Clause4_5_7

def sameObjectTaxCreditAvailable (contributionConditionedPermit specialTaxOnSameImmovable
    sameFinancingObject : Prop) : Prop :=
  contributionConditionedPermit ∧ specialTaxOnSameImmovable ∧ sameFinancingObject

def residentialHousingAgreementGate (housingBylaw conformsToPlanningPolicy
    residentialBuildingPermit housingSupplyPurpose : Prop) : Prop :=
  housingBylaw ∧ conformsToPlanningPolicy ∧ residentialBuildingPermit ∧ housingSupplyPurpose

def housingAgreementReceiptsUseComplies (sumsOrImmovablesReceived usedForHousingProgram : Prop) :
    Prop :=
  sumsOrImmovablesReceived → usedForHousingProgram

def residentialHousingBylawRulesComply (selectsUnitNumberAndTypeOrAmountOrPropertyRules : Prop) :
    Prop :=
  selectsUnitNumberAndTypeOrAmountOrPropertyRules

def residentialHousingAgreementTermWithinScope (dimensionsRoomsLocationDesignOrConstruction
    timeLimitedAffordability : Prop) : Prop :=
  dimensionsRoomsLocationDesignOrConstruction ∨ timeLimitedAffordability

-- Sections 145.31–145.35.7
def conditionalUseBylawPower (advisoryCommitteeExists agriculturalActivityInAgriculturalZone :
    Prop) : Prop :=
  advisoryCommitteeExists ∧ ¬ agriculturalActivityInAgriculturalZone

def conditionalUseBylawContents (specifiedZones correspondingUses applicationProcedure
    assessmentCriteria : Prop) : Prop :=
  specifiedZones ∧ correspondingUses ∧ applicationProcedure ∧ assessmentCriteria

def conditionalUseNoticeComplies (daysBeforeSitting : Nat)
    (soleProtectedHousingObject publicNotice visibleSiteSign requiredContents : Prop) : Prop :=
  ¬ soleProtectedHousingObject → 15 ≤ daysBeforeSitting ∧ publicNotice ∧ visibleSiteSign ∧
    requiredContents

def conditionalUseDecisionComplies (committeeConsulted applicantSentCertifiedCopy granted
    applicableConditionsSpecified reasonsStated : Prop) : Prop :=
  committeeConsulted ∧ applicantSentCertifiedCopy ∧
    (granted → applicableConditionsSpecified) ∧ (¬ granted → reasonsStated)

def conditionalUsePermitRequired (certifiedApproval conditionsMet uncoveredBylawRulesMet : Prop) :
    Prop :=
  certifiedApproval ∧ conditionsMet ∧ uncoveredBylawRulesMet

def incentiveZoningBylawPower (advisoryCommitteeExists : Prop) : Prop := advisoryCommitteeExists

def incentiveReplacementStandardApplies (section113Compliant standardRelatesToUse replacesStandard
    municipalAgreementMade : Prop) : Prop :=
  section113Compliant ∧ ¬ standardRelatesToUse ∧ replacesStandard ∧ municipalAgreementMade

def incentiveAgreementConditionsWithinScope (conditionRelatesToApplicantPerformance : Prop) :
    Prop :=
  conditionRelatesToApplicantPerformance

def incentiveAgreementResolutionComplies (standardsSpecified performanceDetailed
    draftSubmittedToCommitteeBeforeAuthorization : Prop) : Prop :=
  standardsSpecified ∧ performanceDetailed ∧ draftSubmittedToCommitteeBeforeAuthorization

def differentiatedZoningBylawPurpose (promotesAffordableOrSocialConstruction : Prop) : Prop :=
  promotesAffordableOrSocialConstruction

def differentiatedReplacementStandardApplies (section113Compliant standardRelatesToUse
    replacesStandard applicantOptedIn mainlyQualifyingHousing : Prop) : Prop :=
  section113Compliant ∧ ¬ standardRelatesToUse ∧ replacesStandard ∧ applicantOptedIn ∧
    mainlyQualifyingHousing

def differentiatedZoningFineRangeValid (minimum maximum : Nat) : Prop :=
  minimum ≤ maximum ∧ maximum ≤ 10000

-- Sections 145.36–145.41.1
def specificProposalAuthorizationGate (planningCommitteeExists applicationSubmitted
    variesFromPlanningBylaw consistentWithPlanningProgram : Prop) : Prop :=
  planningCommitteeExists ∧ applicationSubmitted ∧ variesFromPlanningBylaw ∧
    consistentWithPlanningProgram

def specificProposalBylawContents (permittedTerritoryDefined includesRestrictedPublicSafetyZone
    applicationProcedure assessmentCriteria : Prop) : Prop :=
  permittedTerritoryDefined ∧ ¬ includesRestrictedPublicSafetyZone ∧
    applicationProcedure ∧ assessmentCriteria

def specificProposalConsultationAndPostingExemption (soleProtectedHousingPurpose : Prop) : Prop :=
  soleProtectedHousingPurpose

def specificProposalPostingRequired (draftApproval passedCouncilDecision
    qualifiedVoterApprovalNeeded referendumEnded soleProtectedHousingPurpose : Prop) : Prop :=
  draftApproval ∧ ¬ soleProtectedHousingPurpose ∧
    (¬ passedCouncilDecision ∨ (qualifiedVoterApprovalNeeded ∧ ¬ referendumEnded))

def specificProposalPermitRequired (certifiedApprovalInForce conditionsMet
    uncoveredBylawRulesMet : Prop) : Prop :=
  certifiedApprovalInForce ∧ conditionsMet ∧ uncoveredBylawRulesMet

def buildingMaintenanceBylawComplies (inForce preventsDecline weatherAndStructureProtected : Prop) :
    Prop :=
  inForce ∧ preventsDecline ∧ weatherAndStructureProtected

def buildingDeteriorationNoticeMayBeRegistered (noncomplianceWithWorkNotice publicBodyOwns
    requiredInformationIncluded : Prop) : Prop :=
  noncomplianceWithWorkNotice ∧ ¬ publicBodyOwns ∧ requiredInformationIncluded

end QuebecLaw.LandUsePlanning.Provisions451To495
