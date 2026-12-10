namespace QuebecLaw.WildlifeConservation.PreservesHabitatsAndFoundation

-- Sections 126–128
def preserveCommercialActivityProhibited (preserveOrReservedLand coveredActivity
    ministerialContract conditionsMet : Prop) : Prop :=
  preserveOrReservedLand ∧ coveredActivity ∧ ¬ (ministerialContract ∧ conditionsMet)

def preserveDevelopmentContractAvailable (preserveOrReservedLand qualifyingPurpose : Prop) : Prop :=
  preserveOrReservedLand ∧ qualifyingPurpose

def preserveRecreationFeePower (section127Party preserveOrReservedLand recreationalActivity : Prop) :
    Prop :=
  section127Party ∧ preserveOrReservedLand ∧ recreationalActivity

def preserveOccupationGrantProhibited (preserveOrReservedLand writtenAuthorization : Prop) : Prop :=
  preserveOrReservedLand ∧ ¬ writtenAuthorization

-- Sections 128.1–128.9
def habitatChapterApplies (regulatoryFeature regulatoryCondition chartRequired onChart : Prop) :
    Prop :=
  (regulatoryFeature ∨ regulatoryCondition) ∧ (chartRequired → onChart)

def habitatChartConsultationComplies (chartAction concernedMinistersConsulted : Prop) : Prop :=
  chartAction → concernedMinistersConsulted

def habitatChartNoticeComplies (gazetteNotice identifiesAnimalOrFish summarizesLocation : Prop) :
    Prop :=
  gazetteNotice ∧ identifiesAnimalOrFish ∧ summarizesLocation

def habitatChartCommencement (publicationDay laterSpecifiedDay : Nat) : Nat :=
  max (publicationDay + 15) laterSpecifiedDay

def habitatChartCopyDue (ministerPrepared requesterAsked : Prop) : Prop :=
  ministerPrepared ∧ requesterAsked

def habitatChartDistributionComplies (technologicalMeans naturalResources coveredRegionalMunicipality
    regionalMunicipalitySent coveredLocalMunicipality localMunicipalitySent landRegistry : Prop) :
    Prop :=
  technologicalMeans ∧ naturalResources ∧ (coveredRegionalMunicipality → regionalMunicipalitySent) ∧
    (coveredLocalMunicipality → localMunicipalitySent) ∧ landRegistry

def habitatAlterationProhibited (inCoveredHabitat mayAlterPeculiarComponent regulatoryExemption
    meetsManagementRequirements authorized disasterNecessity programWork : Prop) : Prop :=
  inCoveredHabitat ∧ mayAlterPeculiarComponent ∧
    ¬ (regulatoryExemption ∨ meetsManagementRequirements ∨ authorized ∨ disasterNecessity ∨
      programWork)

def ministerialHabitatAuthorizationSafeguards (statutoryFactorsConsidered compensationRequired
    applicantInformedBeforeIssuance compensationPowerExercised environmentalDecisionApplies
    compensationConsistent : Prop) : Prop :=
  statutoryFactorsConsidered ∧ (compensationRequired → applicantInformedBeforeIssuance) ∧
    (compensationPowerExercised → environmentalDecisionApplies → compensationConsistent)

def generalHabitatAuthorizationGate (otherMinister publicBody municipality limitedDamage
    adaptedSafeguards : Prop) : Prop :=
  (otherMinister ∨ publicBody ∨ municipality) ∧ limitedDamage ∧ adaptedSafeguards

def governmentHabitatAuthorizationGate (ministerAdvice publicHearing greaterPublicHarmIfOmitted
    compensationPowerExercised environmentalDecisionApplies compensationConsistent : Prop) : Prop :=
  ministerAdvice ∧ publicHearing ∧ greaterPublicHarmIfOmitted ∧
    (compensationPowerExercised → environmentalDecisionApplies → compensationConsistent)

-- Sections 128.10–128.18
def habitatAuthorizationApplicationComplies (written ministerAddressed : Prop) : Prop :=
  written ∧ ministerAddressed

def habitatAuthorizationDenialComplies (denied writtenNotification reasonsGiven : Prop) : Prop :=
  denied → writtenNotification ∧ reasonsGiven

def habitatActivityInformationDemandWithinScope (informationRelatesToHabitatActivity : Prop) :
    Prop :=
  informationRelatesToHabitatActivity

def habitatConditionEnforcementGate (holderFailedConditions : Prop) : Prop :=
  holderFailedConditions

def habitatAdverseDecisionProcedureComplies (observationDays : Nat)
    (adverseAction prescribedWrittenNotice : Prop) : Prop :=
  adverseAction → prescribedWrittenNotice ∧ 10 ≤ observationDays

def habitatOrderGrounds (seriousOrIrreparableRisk unauthorizedActivityBegunOrImminent
    breachesAuthorization breachesRegulatoryManagementRule : Prop) : Prop :=
  seriousOrIrreparableRisk ∧
    (unauthorizedActivityBegunOrImminent ∨ breachesAuthorization ∨ breachesRegulatoryManagementRule)

def municipalHabitatPowersEffective (effectiveMemorandum municipalTerritory delegatedPower : Prop) :
    Prop :=
  effectiveMemorandum ∧ municipalTerritory ∧ delegatedPower

def habitatPrivateLandAidGate (activityOnPrivateHabitatLand denialHarms conditionsHarm
    managementRulesHarm : Prop) : Prop :=
  activityOnPrivateHabitatLand ∧ (denialHarms ∨ conditionsHarm ∨ managementRulesHarm)

def habitatProgramRequirements (concernedMinistersConsulted allowsAllRegionsNeedsAllocation : Prop) :
    Prop :=
  concernedMinistersConsulted ∧ allowsAllRegionsNeedsAllocation

def habitatProgramDelegationComplies (agreement dedicatedOrganization publishedOnDepartmentSite :
    Prop) : Prop :=
  agreement ∧ dedicatedOrganization ∧ publishedOnDepartmentSite

inductive HabitatRegulationSubject
  | classificationAndCharts | exemptionsAndManagement | security | replacementMeasures
  | financialCompensation | overlappingCompensationReduction | activityAreas
  deriving DecidableEq

def habitatRegulationParagraph : HabitatRegulationSubject → String
  | .classificationAndCharts => "1"
  | .exemptionsAndManagement => "2"
  | .security => "3"
  | .replacementMeasures => "3.1"
  | .financialCompensation => "4"
  | .overlappingCompensationReduction => "5"
  | .activityAreas => "6"

-- Sections 129–156, excluding repealed entries
def foundationName : String := "Fondation pour la biodiversité et la faune du Québec"

def foundationLegalCharacter (nonprofit legalPerson : Prop) : Prop := nonprofit ∧ legalPerson

def foundationBindsOnlyItself (actsInOwnName : Prop) : Prop := actsInOwnName

def foundationHeadOfficeComplies (inVilleDeQuebec boardDetermined gazetteNotice : Prop) : Prop :=
  inVilleDeQuebec ∧ boardDetermined ∧ gazetteNotice

def foundationBoardCompositionComplies (total outsideMontrealAndQuebec expertise regional : Nat)
    (appointedByGovernment chairAndCEO statutoryProfiles regionalList : Prop) : Prop :=
  total = 13 ∧ outsideMontrealAndQuebec ≥ 7 ∧ expertise = 8 ∧ regional = 3 ∧
    appointedByGovernment ∧ chairAndCEO ∧ statutoryProfiles ∧ regionalList

def foundationVacancyAppointmentComplies (vacancyDuringTerm section133Mode : Prop) : Prop :=
  vacancyDuringTerm → section133Mode

def foundationCEOPositionComplies (isFullTime : Prop) : Prop := isFullTime

def foundationAppointmentPower (secretary necessaryOtherEmployee : Prop) : Prop :=
  secretary ∨ necessaryOtherEmployee

def foundationStaffAppointmentComplies (staffingPlanBylaw appointmentConforms : Prop) : Prop :=
  staffingPlanBylaw ∧ appointmentConforms

def foundationBoardQuorum (appointed present : Nat) : Prop := appointed < 2 * present

def foundationWrittenDecisionEquivalent (signedByAllBoardMembers : Prop) : Prop :=
  signedByAllBoardMembers

def foundationAssistanceGate (approvedActivitiesProgram biodiversityPurpose : Prop) : Prop :=
  approvedActivitiesProgram ∧ biodiversityPurpose

def foundationStrategicPlanComplies (sentByThreeMonthDeadline forMinisterApproval requiredContents
    followsMinisterInstructions : Prop) : Prop :=
  sentByThreeMonthDeadline ∧ forMinisterApproval ∧ requiredContents ∧ followsMinisterInstructions

def foundationAssistanceBylawApproved (withinAssistanceBylawSubjects approvedByGovernment : Prop) :
    Prop :=
  withinAssistanceBylawSubjects ∧ approvedByGovernment

def foundationHonoraryStatusComplies (votingRights managementShare : Prop) : Prop :=
  ¬ votingRights ∧ ¬ managementShare

def foundationGovernmentAuthorizationNeeded (loan totalIfLoanExceedsLimit contract
    exceedsTerm exceedsAmount : Prop) : Prop :=
  (loan ∧ totalIfLoanExceedsLimit) ∨ (contract ∧ exceedsTerm ∧ exceedsAmount)

def foundationBorrowingExceedsLimit (dollars : Nat) : Prop := 500000 < dollars

def foundationInvestmentAllowed (qualifyingDeposit qualifyingDebt regulatedInvestment : Prop) :
    Prop :=
  qualifyingDeposit ∨ qualifyingDebt ∨ regulatedInvestment

def foundationExternalAgreementGate (authorizedCounterparty accordingToLaw foundationFunctions :
    Prop) : Prop :=
  authorizedCounterparty ∧ accordingToLaw ∧ foundationFunctions

def foundationInternalBylawPower (internalManagement : Prop) : Prop := internalManagement

def foundationGovernmentPaymentFund (paymentUnderGuarantee advance : Prop) : Prop :=
  paymentUnderGuarantee ∨ advance

def foundationAnnualPaymentGate (fromApril1984 ministerDetermined annualVote : Prop) : Prop :=
  fromApril1984 ∧ ministerDetermined ∧ annualVote

def foundationLicenceContributionDue (qualifyingLicenceIssued section54ContributionPrescribed :
    Prop) : Prop :=
  qualifyingLicenceIssued ∧ section54ContributionPrescribed

def foundationFishingContributionComplies (fromFederalActLicenceProceeds regulatoryAmount
    ministerDeterminedRemittanceDate : Prop) : Prop :=
  fromFederalActLicenceProceeds ∧ regulatoryAmount ∧ ministerDeterminedRemittanceDate

def foundationSignatureRequirementMet (chairSigned ceoSigned secretarySigned employeeSigned
    employeeWithinBylaw automaticDevice bylawAllowsAutomaticForDocument : Prop) : Prop :=
  (chairSigned ∨ ceoSigned ∨ secretarySigned ∨ (employeeSigned ∧ employeeWithinBylaw)) ∧
    (automaticDevice → bylawAllowsAutomaticForDocument)

end QuebecLaw.WildlifeConservation.PreservesHabitatsAndFoundation
