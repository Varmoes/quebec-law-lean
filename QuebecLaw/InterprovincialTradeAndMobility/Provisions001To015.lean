namespace QuebecLaw.InterprovincialTradeAndMobility.Provisions001To015

/-- Verify the provision's commencement, applicable edition and case-specific scope. -/
structure Context where
  sectionApplies : Nat → Prop

def frenchLanguageProtectionUnaffected (c : Context)
    (applicableProtectionForFrench : Prop) : Prop :=
  c.sectionApplies 1 ∧ applicableProtectionForFrench

inductive GoodsRequirement
  | manufacturing
  | production
  | preparation
  | composition
  | classification
  | content
  | performance
  | containerCapacity

/-- Section 2. Determine regulatory exclusions and maintained requirements for
    the good and jurisdiction independently. -/
def additionalGoodsRequirementDisapplied (c : Context) (_requirement : GoodsRequirement)
    (commercialGoodQualifiesInOtherCanadianJurisdiction compliesWithApplicableStandardsThere
     goodExcludedByRegulation requirementMaintainedByRegulation : Prop) : Prop :=
  c.sectionApplies 2 ∧ commercialGoodQualifiesInOtherCanadianJurisdiction ∧
    compliesWithApplicableStandardsThere ∧ ¬ goodExcludedByRegulation ∧
    ¬ requirementMaintainedByRegulation

def goodsExceptionRegulationAuthorized (c : Context)
    (responsibleMinisterRecommended authorizedSubjectAndConditions : Prop) : Prop :=
  c.sectionApplies 2 ∧ responsibleMinisterRecommended ∧ authorizedSubjectAndConditions

def publishedGoodsExceptionListComplies (c : Context)
    (excludedGoodsAndMaintainedRequirementsPublishedOnline listKeptCurrent : Prop) : Prop :=
  c.sectionApplies 2 ∧ excludedGoodsAndMaintainedRequirementsPublishedOnline ∧ listKeptCurrent

def certifiedWorkerUnderDivisionI (c : Context)
    (naturalPerson regulatoryAuthorityIssuedAuthorization
     permitsUnsupervisedPractice workerEnteredOnAuthorityRegister : Prop) : Prop :=
  c.sectionApplies 3 ∧ naturalPerson ∧ regulatoryAuthorityIssuedAuthorization ∧
    permitsUnsupervisedPractice ∧ workerEnteredOnAuthorityRegister

def generalMobilityDivisionApplies (c : Context)
    (practiceGovernedByProfessionalCode otherwiseWithinDivision : Prop) : Prop :=
  c.sectionApplies 3 ∧ otherwiseWithinDivision ∧ ¬ practiceGovernedByProfessionalCode

def voluntaryRecognitionCoveredWithAdaptations (c : Context)
    (practiceGovernedByProfessionalCode workerSeeksVoluntaryQualificationFromRegulator : Prop) :
    Prop :=
  c.sectionApplies 3 ∧ ¬ practiceGovernedByProfessionalCode ∧
    workerSeeksVoluntaryQualificationFromRegulator

def certificationRecognitionApplicationRequired (c : Context)
    (qualifyingOtherCanadianCertifiedWorker intendsToPractiseSameFieldInQuebec : Prop) : Prop :=
  c.sectionApplies 4 ∧ qualifyingOtherCanadianCertifiedWorker ∧
    intendsToPractiseSameFieldInQuebec

def imposedApplicationTermsComply (c : Context)
    (regulatoryLimitOnTermsApplies termsWithinSpecifiedRegulatoryList : Prop) : Prop :=
  c.sectionApplies 4 ∧ (regulatoryLimitOnTermsApplies → termsWithinSpecifiedRegulatoryList)

def recognitionWithoutMaterialAdditionalRequirements (c : Context)
    (coveredCertifiedWorker validExclusionForTradeAndJurisdiction publicInterestException
     validNonPracticeRequirement : Prop) : Prop :=
  c.sectionApplies 5 ∧ coveredCertifiedWorker ∧ ¬ validExclusionForTradeAndJurisdiction ∧
    ¬ publicInterestException ∧ ¬ validNonPracticeRequirement

def materialDeficiencyRegulationAuthorized (c : Context)
    (responsibleMinisterRecommended establishedMaterialDeficiency
     exclusionIdentifiesDeficiencyAndOutlinesRequirements : Prop) : Prop :=
  c.sectionApplies 5 ∧ responsibleMinisterRecommended ∧ establishedMaterialDeficiency ∧
    exclusionIdentifiesDeficiencyAndOutlinesRequirements

def publicInterestRestrictionOrRefusalAvailable (c : Context)
    (coveredCertifiedWorker neededToProtectPublicInterest : Prop) : Prop :=
  c.sectionApplies 6 ∧ coveredCertifiedWorker ∧ neededToProtectPublicInterest

def additionalRequirementsAfterNonPracticeAvailable (c : Context)
    (coveredWorker notPractisedWithinSpecifiedPeriodAtApplication
     periodAndRequirementsWithinQuebecComparators : Prop) : Prop :=
  c.sectionApplies 6 ∧ coveredWorker ∧ notPractisedWithinSpecifiedPeriodAtApplication ∧
    periodAndRequirementsWithinQuebecComparators

/-- Section 7. The clock starts when the file is complete. -/
def recognitionDecisionRequirementsMet (c : Context)
    (completeFile applicableTimeLimitFixedByRegulation
     decisionCommunicatedInWritingToWorker : Prop) (elapsedDays limitDays : Nat) : Prop :=
  c.sectionApplies 7 ∧ completeFile ∧ applicableTimeLimitFixedByRegulation ∧
    decisionCommunicatedInWritingToWorker ∧ elapsedDays ≤ limitDays

def recognitionProcessPublished (c : Context)
    (conditionsAndProcessEasilyAccessibleOnline : Prop) : Prop :=
  c.sectionApplies 7 ∧ conditionsAndProcessEasilyAccessibleOnline

def recognitionFeeWithinAdditionalCost (c : Context)
    (recognitionFee quebecTrainedApplicantFee additionalProcessCost : Nat) : Prop :=
  c.sectionApplies 7 ∧ recognitionFee ≤ quebecTrainedApplicantFee + additionalProcessCost

def consistencyMeasureAuthorized (c : Context)
    (employmentMinisterRecommended responsibleTradeOrProfessionMinisterRecommended
     ensuresConsistencyWithDivision : Prop) : Prop :=
  c.sectionApplies 8 ∧ employmentMinisterRecommended ∧
    responsibleTradeOrProfessionMinisterRecommended ∧ ensuresConsistencyWithDivision

def regulatoryMobilityReportingRequirementsMet (c : Context)
    (informationPrescribed compliesWithFrequencyTermsAndConditions sentToEmploymentMinister : Prop) :
    Prop :=
  c.sectionApplies 9 ∧ informationPrescribed ∧ compliesWithFrequencyTermsAndConditions ∧
    sentToEmploymentMinister

def professionalOrderMobilityDutyMet (c : Context)
    (orderGovernedByProfessionalCode conformsToCanadianFreeTradeAgreementCommitments : Prop) :
    Prop :=
  c.sectionApplies 10 ∧ orderGovernedByProfessionalCode ∧
    conformsToCanadianFreeTradeAgreementCommitments

def officeOversightDutyApplies (c : Context) (professionalOrderGovernedByCode : Prop) : Prop :=
  c.sectionApplies 11 ∧ professionalOrderGovernedByCode

def officeMayRequireCorrectiveMeasure (c : Context)
    (professionalOrder officeConsidersMeasureNecessaryForInterprovincialMobility : Prop) : Prop :=
  c.sectionApplies 11 ∧ professionalOrder ∧
    officeConsidersMeasureNecessaryForInterprovincialMobility

def officeMobilityReportingDutyMet (c : Context)
    (informationAndDataAccountedForInProfessionalCodeSection161Report : Prop) : Prop :=
  c.sectionApplies 11 ∧ informationAndDataAccountedForInProfessionalCodeSection161Report

def governmentMaySubstituteForProfessionalOrderBoard (c : Context)
    (governmentConsidersNecessaryForIntergovernmentalCommitments
     regulationUnderProfessionalCodeSection94FirstParagraphQ : Prop) : Prop :=
  c.sectionApplies 12 ∧ governmentConsidersNecessaryForIntergovernmentalCommitments ∧
    regulationUnderProfessionalCodeSection94FirstParagraphQ

def governmentSubstituteRegulationExemptFromSection9501 (c : Context)
    (madeUnderSection12 : Prop) : Prop :=
  c.sectionApplies 12 ∧ madeUnderSection12

def governmentMayDefineActTermsByRegulation (c : Context)
    (definesActTermExpressionOrScope : Prop) : Prop :=
  c.sectionApplies 13 ∧ definesActTermExpressionOrScope

inductive AdministrationArea
  | general
  | labourMobilityDivisionI
  | professionalMobilityDivisionII

inductive ResponsibleMinister
  | economyAndInnovation
  | employmentAndSocialSolidarity
  | professionalCodeAndOrderActs
  deriving DecidableEq

def responsibleMinister : AdministrationArea → ResponsibleMinister
  | .general => .economyAndInnovation
  | .labourMobilityDivisionI => .employmentAndSocialSolidarity
  | .professionalMobilityDivisionII => .professionalCodeAndOrderActs

def administrationAssigned (c : Context) (area : AdministrationArea)
    (minister : ResponsibleMinister) : Prop :=
  c.sectionApplies 14 ∧ minister = responsibleMinister area

end QuebecLaw.InterprovincialTradeAndMobility.Provisions001To015
