namespace QuebecLaw.EnvironmentQuality.Provisions676To720

def complianceInformationDuty123_4
    (section22Activity authorizationWasNotRequiredAtStart noAuthorization informationNecessaryToVerifyCompliance : Prop) : Prop :=
  section22Activity ∧ authorizationWasNotRequiredAtStart ∧ noAuthorization ∧ informationNecessaryToVerifyCompliance

def equipmentDuty123_5
    (coveredEquipment goodWorkingOrder optimalUse : Prop) : Prop :=
  coveredEquipment → goodWorkingOrder ∧ optimalUse

def ministerLiabilityExemption124
    (damagedHolderOrDeclarant damageResultsFromActivity conformsToRelevantSubmittedDocuments intentionalOrGrossFault : Prop) : Prop :=
  damagedHolderOrDeclarant ∧ damageResultsFromActivity ∧ conformsToRelevantSubmittedDocuments ∧ ¬ intentionalOrGrossFault

def dynamicReference124_0_1
    (regulationReferencesSpecifiedMethod otherwiseProvided : Prop) : Prop :=
  regulationReferencesSpecifiedMethod ∧ ¬ otherwiseProvided

def agriculturalZoneApplicationBar124_1
    (afterNovember91978 likelyAffectsProtectedImmovables expresslyApplies : Prop) : Prop :=
  afterNovember91978 ∧ likelyAffectsProtectedImmovables ∧ ¬ expresslyApplies

def maySubmitProgram124_3
    (responsibleForContamination section3110IndustrialEstablishmentSource : Prop) : Prop :=
  responsibleForContamination ∧ ¬ section3110IndustrialEstablishmentSource

def programPublicity124_4
    (regionInformedByPrescribedMeans proofFurnished requestSentToClerk filePublic : Prop) (publicDays : Nat) : Prop :=
  regionInformedByPrescribedMeans ∧ proofFurnished ∧ requestSentToClerk ∧ filePublic ∧ 15 ≤ publicDays

def approvalAfterPublicPeriods124_5
    (bothPeriodsStarted : Prop) (filePublicSince informationDisseminatedAt approvalDay : Nat) : Prop :=
  bothPeriodsStarted ∧ filePublicSince + 15 ≤ approvalDay ∧ informationDisseminatedAt + 15 ≤ approvalDay

def healthNotice124_6
    (environmentalContaminant likelyHumanHarm : Prop) : Prop :=
  environmentalContaminant ∧ likelyHumanHarm

def revisionFrequency124_8
    (coveredRegulatoryProvision : Prop) (yearsSinceLastProposal : Nat) : Prop :=
  coveredRegulatoryProvision → yearsSinceLastProposal ≤ 5

def boundaryPublication125
    (rulesCurrentAndPublic relevantMinistersConsulted gazetteNoticeAndTechnologyIdentified : Prop) : Prop :=
  rulesCurrentAndPublic ∧ relevantMinistersConsulted ∧ gazetteNoticeAndTechnologyIdentified

def governmentApplicability126
    (governmentDepartmentOrBody : Prop) : Prop :=
  governmentDepartmentOrBody

def workplaceDivisionException126_1
    (establishmentUnderS21 onlyWorkerHealthSafetyAndPhysicalWellBeing : Prop) : Prop :=
  establishmentUnderS21 ∧ onlyWorkerHealthSafetyAndPhysicalWellBeing

def projectClassification131
    (coveredWorksTerritoryUseOrIndustrialProcess possibleEnvironmentalOrSocialImpact postConstructionMaintenanceOrOperation : Prop) : Prop :=
  coveredWorksTerritoryUseOrIndustrialProcess ∧ possibleEnvironmentalOrSocialImpact ∧ ¬ postConstructionMaintenanceOrOperation

def landClassSource132
    (delimitedUnderR131 : Prop) : Prop :=
  delimitedUnderR131

def chapterTerritory133
    (withinGeneralStatutoryBoundary greatWhaleRiverCreeCategoryIOrII : Prop) : Prop :=
  withinGeneralStatutoryBoundary ∨ greatWhaleRiverCreeCategoryIOrII

def advisoryCommitteeExists134
    (bodyCreatedBySection : Prop) : Prop :=
  bodyCreatedBySection

def advisoryExOfficioSeat135
    (coordinatingChairAppointedByMakivik : Prop) : Prop :=
  coordinatingChairAppointedByMakivik

def vacancyDoesNotInterrupt136
    (vacancy quorumPossible : Prop) : Prop :=
  vacancy ∧ quorumPossible

def changeAppointmentCounts137
    (quebecAgrees canadaAgrees creeNationGovernmentAgrees gazetteNotice : Prop) : Prop :=
  quebecAgrees ∧ canadaAgrees ∧ creeNationGovernmentAgrees ∧ gazetteNotice

def officeAndSecretariat138
    (headOfficeOnStatutoryTerritory directsSecretariat : Prop) : Prop :=
  headOfficeOnStatutoryTerritory ∧ directsSecretariat

def secretariatBudget139
    (annualMinisterApproval fundedByAssemblyAppropriation : Prop) : Prop :=
  annualMinisterApproval ∧ fundedByAssemblyAppropriation

def lawMakingConsultation140
    (coveredAuthority withinJurisdiction developingCoveredLawOrRegulation section133Territory : Prop) : Prop :=
  coveredAuthority ∧ withinJurisdiction ∧ developingCoveredLawOrRegulation ∧ section133Territory

def specialistEngagement141
    (neededAdviceOrExpertise engagementByCommitteeOrMember : Prop) : Prop :=
  neededAdviceOrExpertise ∧ engagementByCommitteeOrMember

def implementationConsultation142
    (coveredGovernmentOrCreeVillage majorImplementationOrLandUseIssue section133Territory : Prop) : Prop :=
  coveredGovernmentOrCreeVillage ∧ majorImplementationOrLandUseIssue ∧ section133Territory

def ministerConsultation143
    (coveredExclusiveRegulation modifiesOrDoesNotApplyCoveredRecommendation : Prop) : Prop :=
  coveredExclusiveRegulation ∨ modifiesOrDoesNotApplyCoveredRecommendation

def tacticalPlanConsultation144
    (stateForestInSection133Territory transmittedBeforeFinalization commentsIfAnyTimely : Prop) : Prop :=
  stateForestInSection133Territory ∧ transmittedBeforeFinalization ∧ commentsIfAnyTimely

def recommendationCommunication145
    (decisionOrRecommendation appropriateRecipient : Prop) : Prop :=
  decisionOrRecommendation ∧ appropriateRecipient

def accessOnRequest146
    (requestFromCreeVillageOrBand acquiredFromGovernmentOrAgency : Prop) : Prop :=
  requestFromCreeVillageOrBand ∧ acquiredFromGovernmentOrAgency

def annualActivityReport147
    (reportCoversPrecedingFiscalYear beforeJune30 ministerTransmitsToAssembly : Prop) : Prop :=
  reportCoversPrecedingFiscalYear ∧ beforeJune30 ∧ ministerTransmitsToAssembly

def committeesCreated148
    (twoStatutoryCommittees : Prop) : Prop :=
  twoStatutoryCommittees

def evaluatingCommitteeContinuity149
    (vacancy quorumPossible : Prop) : Prop :=
  vacancy ∧ quorumPossible

def secretariatServiceDuty150
    (necessaryToEvaluatingCommittee : Prop) : Prop :=
  necessaryToEvaluatingCommittee

def reviewCommitteeContinuity151
    (vacancy quorumPossible : Prop) : Prop :=
  vacancy ∧ quorumPossible

def principlesDueConsideration152
    (coveredAuthority withinFunctionsAndJurisdiction : Prop) : Prop :=
  coveredAuthority ∧ withinFunctionsAndJurisdiction

def automaticClassification153
    (verifiedInOperativeSchedule : Prop) : Prop :=
  verifiedInOperativeSchedule

def projectMayProceed154
    (automaticallyExempt ministerCertificateAfterReview ministerExemptionAttestation : Prop) : Prop :=
  automaticallyExempt ∨ ministerCertificateAfterReview ∨ ministerExemptionAttestation


def boundaryEffectiveDay125 (publicationDay : Nat) (specifiedDay : Option Nat) : Nat :=
  max (publicationDay + 15) (specifiedDay.getD 0)

inductive LandClass132
  | I | IA | IAN | IB | IBN | II | IIN | III
  deriving DecidableEq

inductive ExOfficioSeat135
  | chair | secondViceChair
  deriving DecidableEq

def exOfficioSeat135 (chairAppointedByMakivik : Bool) : ExOfficioSeat135 :=
  if chairAppointedByMakivik then .secondViceChair else .chair

def baselineAdvisoryComposition135 (quebec federal cree exOfficio : Nat) : Prop :=
  quebec = 4 ∧ federal = 4 ∧ cree = 4 ∧ exOfficio = 1

def federalBudgetClaim139 (budgetCents claimCents : Nat) : Prop := 2 * claimCents = budgetCents

inductive SpecialistPayor141
  | appointingParty | secretariat
  deriving DecidableEq

def specialistPayor141 (committeeEngagement : Bool) : SpecialistPayor141 :=
  if committeeEngagement then .secretariat else .appointingParty

def tacticalPlanCommentPeriodDays144 : Nat := 90

def evaluatingComposition149 (quebec federal cree : Nat) : Prop :=
  quebec = 2 ∧ federal = 2 ∧ cree = 2

def reviewComposition151 (quebec cree : Nat) : Prop := quebec = 3 ∧ cree = 2

inductive AssessmentPrinciple152
  | nativeResourceRightsAndCategoryI | environmentAndSocialMilieu | indigenousCommunitiesAndEconomy
  | wildlifeAndEcologicalSystems | categoryIIRights | creeParticipation | nonNativeInterests
  | lawfulProjectRights
  deriving DecidableEq

def allPrinciplesConsidered152 (considered : AssessmentPrinciple152 → Prop) : Prop :=
  ∀ principle, considered principle

end QuebecLaw.EnvironmentQuality.Provisions676To720
