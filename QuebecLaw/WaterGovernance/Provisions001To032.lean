namespace QuebecLaw.WaterGovernance.Provisions001To032

/-- Section 1. Surface water and groundwater in their natural state are common heritage. -/
def partOfCommonHeritage (surfaceOrGroundwater inNaturalState : Prop) : Prop :=
  surfaceOrGroundwater ∧ inNaturalState

/-- Section 2. Access for drinking, cooking and personal hygiene is legally qualified. -/
def safeWaterAccessRight (naturalPerson coveredUse statutoryConditionsAndLimitsMet : Prop) :
    Prop :=
  naturalPerson ∧ coveredUse ∧ statutoryConditionsAndLimitsMet

/-- Section 3. Public-access promotion does not alter the conditions for navigation. -/
def navigationWithinPromotedAccess (stLawrenceOrOtherWaterBodyOrCourse
    civilCodeArticle920ConditionsMet : Prop) : Prop :=
  stLawrenceOrOtherWaterBodyOrCourse ∧ civilCodeArticle920ConditionsMet

/-- Section 3.1. Calendar month number designated for public water awareness. -/
def waterMonth : Nat := 6

/-- Section 4. Allocation of use costs incorporates impacts and polluter pays. -/
def costAllocationComplies (lawfulConditions usersBearUseCosts impactsAndPolluterPaysConsidered :
    Prop) : Prop :=
  lawfulConditions ∧ usersBearUseCosts ∧ impactsAndPolluterPaysConsidered

/-- Sections 5 and 6 distinguish prospective prevention from actual damage requiring repair. -/
def preventionOrLimitationDuty (mayCauseWaterDamage statutoryConditionsMet : Prop) : Prop :=
  mayCauseWaterDamage ∧ statutoryConditionsMet

def reparationDuty (causedWaterDamage statutoryConditionsMet : Prop) : Prop :=
  causedWaterDamage ∧ statutoryConditionsMet

/-- Section 7. Each public right has its own legally defined conditions and limits. -/
def informationAccessRight (waterInformationHeldByPublicAuthority statutoryScopeMet : Prop) :
    Prop :=
  waterInformationHeldByPublicAuthority ∧ statutoryScopeMet

def participationRight (publicDecisionAffectsWaterResources statutoryScopeMet : Prop) : Prop :=
  publicDecisionAffectsWaterResources ∧ statutoryScopeMet

/-- Section 8. The Attorney General brings the action in the State's name. -/
def stateWaterDamageActionAvailable (waterResourceDamage personCausedOrFaultOrIllegalAct : Prop) :
    Prop :=
  waterResourceDamage ∧ personCausedOrFaultOrIllegalAct

inductive WaterDamageRemedy where
  | restoration | compensatoryMeasures | payment
  deriving DecidableEq

def solidaryReparation (waterResourcesOrEcologicalFunctionsDamaged
    faultOrIllegalActsCausedDamage : Prop) (responsiblePersons : Nat) : Prop :=
  waterResourcesOrEcologicalFunctionsDamaged ∧ faultOrIllegalActsCausedDamage ∧
    2 ≤ responsiblePersons

/-- Section 9. Regulatory subjects for actions concerning damage to water resources. -/
inductive DamageRegulationSubject where
  | restorationAndCompensatoryMeasureConditions | damageAssessmentAndCompensationMethods
  deriving DecidableEq

def damageRegulationSubjects : List DamageRegulationSubject :=
  [.restorationAndCompensatoryMeasureConditions, .damageAssessmentAndCompensationMethods]

/-- Section 11. Use a completed-anniversary count since ministerial awareness. -/
def waterDamageActionPrescribed (completedYearsSinceMinisterialAwareness : Nat) : Prop :=
  10 ≤ completedYearsSinceMinisterialAwareness

/-- Section 12. All three water bodies are included in the divisional definition. -/
inductive StLawrenceComponent where
  | river | estuary | gulf
  deriving DecidableEq

def stLawrenceComponents : List StLawrenceComponent := [.river, .estuary, .gulf]

/-- Section 13. Designated units must use an integrated, concerted strategy. -/
def managementComplies (designatedHydrologicUnit integratedConcertedStrategy
    reflectsSustainableDevelopmentPrinciples : Prop) : Prop :=
  designatedHydrologicUnit →
    integratedConcertedStrategy ∧ reflectsSustainableDevelopmentPrinciples

/-- Section 13.1. The Minister prepares and submits conservation directions and objectives. -/
def conservationDirectionsDutyComplies (preparedWetlandAndWaterBodyDirectionsAndObjectives
    submittedToGovernment : Prop) : Prop :=
  preparedWetlandAndWaterBodyDirectionsAndObjectives ∧ submittedToGovernment

/-- Section 13.2. The five boundary criteria are cumulative considerations. -/
def boundaryDeterminationComplies (area limits density pastCollaboration
    developmentHomogeneity : Prop) : Prop :=
  area ∧ limits ∧ density ∧ pastCollaboration ∧ developmentHomogeneity

/-- Section 13.3. A completed plan must be considered by listed institutions in exercising powers. -/
def dutyToConsiderEstablishedPlan (coveredPlanDeveloped institutionListed exercisingPowersOrDuties :
    Prop) : Prop :=
  coveredPlanDeveloped ∧ institutionListed ∧ exercisingPowersOrDuties

/-- Section 13.4. A qualifying plan is established through regional and local consultation. -/
def planConsultationComplies (regionalConsultation localConsultation : Prop) : Prop :=
  regionalConsultation ∧ localConsultation

/-- Section 13.5. The five illustrative ministerial plan-content subjects. -/
inductive PlanElement where
  | resourceStatus | problemDiagnosis | conservationObjectives | implementationMeasures
  | economicAndFinancialMeans
  deriving DecidableEq

def illustrativePlanElements : List PlanElement :=
  [.resourceStatus, .problemDiagnosis, .conservationObjectives,
    .implementationMeasures, .economicAndFinancialMeans]

/-- Section 13.6. Reviews and reports follow the specified interval or the ten-year default. -/
def planReviewComplies (ministerApproved reviewAndReportSent determinedConditionsMet : Prop)
    (elapsedYears : Nat) (otherIntervalYears : Option Nat) : Prop :=
  ministerApproved ∧ reviewAndReportSent ∧ determinedConditionsMet ∧
    elapsedYears ≤ otherIntervalYears.getD 10

/-- Section 13.7. Publication by both actors and notice to covered entities. -/
def approvedPlanDisclosureComplies (onMinistrySite onBodyOrPanelSite otherChosenMeansUsed
    noticeSentToCoveredEntities : Prop) : Prop :=
  onMinistrySite ∧ onBodyOrPanelSite ∧ otherChosenMeansUsed ∧ noticeSentToCoveredEntities

/-- Section 14. Exceptional designation route under paragraph 3(b). -/
def substitutionBodyMayBeDesignated (specifiedUnit subjectToStLawrenceRouteAndConditions
    exceptionalCircumstances representativeBody : Prop) : Prop :=
  specifiedUnit ∧ subjectToStLawrenceRouteAndConditions ∧
    exceptionalCircumstances ∧ representativeBody

def bodyCreationOrDesignationNoticeComplies (publishedAppropriately identifiesBody
    brieflyDescribesMandate : Prop) : Prop :=
  publishedAppropriately ∧ identifiesBody ∧ brieflyDescribesMandate

/-- Section 15. A regional plan includes State waters and excludes other State lands. -/
def regionalPlanAreaComplies (coversEntireMunicipalTerritorySubjectToStateLandExclusion
    includesStateWaters excludesOtherStateLands : Prop) : Prop :=
  coversEntireMunicipalTerritorySubjectToStateLandExclusion ∧ includesStateWaters ∧
    excludesOtherStateLands

/-- Section 15.1. Ministry guide development, maintenance and availability. -/
def regionalPlanGuideDutyComplies (prepared upToDate available : Prop) : Prop :=
  prepared ∧ upToDate ∧ available

/-- Section 15.2. Minimum plan contents plus additional Minister-determined elements. -/
def regionalPlanContentsComply (identifiesFeaturesProblemsAndConservationClasses
    identifiesPotentialCreationAreas actionPlanAndTimelineAccountingForSpecifiedRights
    followUpAndAssessment ministerDeterminedElements integratesStatutoryZoneBoundaries : Prop) :
    Prop :=
  identifiesFeaturesProblemsAndConservationClasses ∧ identifiesPotentialCreationAreas ∧
    actionPlanAndTimelineAccountingForSpecifiedRights ∧ followUpAndAssessment ∧
    ministerDeterminedElements ∧ integratesStatutoryZoneBoundaries

/-- Section 15.3. Minimum consultation and compliance with government objectives. -/
def regionalPlanConsultationComplies (consultedConcernedWatershedBodiesAndPanels
    consultedConcernedEnvironmentalCouncils consultedOtherSameWatershedMunicipalities
    compliedWithGovernmentDirectionsAndObjectives : Prop) : Prop :=
  consultedConcernedWatershedBodiesAndPanels ∧ consultedConcernedEnvironmentalCouncils ∧
    consultedOtherSameWatershedMunicipalities ∧ compliedWithGovernmentDirectionsAndObjectives

/-- Section 15.4. The four pre-approval criteria and ministerial consultation. -/
def regionalPlanApprovalPrerequisites (consultedRequiredMinisters consistentWatershedManagement
    favoursNoNetLoss accountsForClimateAndAdaptedIfApplicable consideredReferencedZoneBoundaries :
    Prop) : Prop :=
  consultedRequiredMinisters ∧ consistentWatershedManagement ∧ favoursNoNetLoss ∧
    accountsForClimateAndAdaptedIfApplicable ∧ consideredReferencedZoneBoundaries

/-- Section 15.5. Consistency, facilitating amendments and appropriate interim controls. -/
def landUseConsistencyDutyComplies (consistent proposedFacilitatingAmendmentsUnderApplicableRules
    adoptedAppropriateInterimControlMeasures : Prop) : Prop :=
  consistent ∧ proposedFacilitatingAmendmentsUnderApplicableRules ∧
    adoptedAppropriateInterimControlMeasures

/-- Section 15.6. The regional county municipality publishes the approved plan. -/
def regionalPlanPublicationRequired (planApproved : Prop) : Prop := planApproved

/-- Section 15.7. Report sent after tenth anniversary within six months. -/
def tenthAnniversaryReportComplies (sentReportToMinister sentWithinSixMonthsFollowingAnniversary :
    Prop) : Prop :=
  sentReportToMinister ∧ sentWithinSixMonthsFollowingAnniversary

def preReviewUpdateAllowed (priorNoticeGiven initialDevelopmentRulesFollowed : Prop) : Prop :=
  priorNoticeGiven ∧ initialDevelopmentRulesFollowed

/-- Section 15.8. The archived trigger uses the local municipality's June 16, 2017 obligation. -/
def localMunicipalityMustDevelopPlan (isLocalMunicipality
    requiredToMaintainLandUsePlanOnJune16_2017 : Prop) : Prop :=
  isLocalMunicipality ∧ requiredToMaintainLandUsePlanOnJune16_2017

/-- Section 15.9. Ministry programs for no net loss, with plan and climate considerations. -/
def noNetLossProgramDutyComplies (atLeastOneProgramDevelopedAndImplemented
    climateIssuesAndRelevantPlanElementsConsidered madeAvailableOnMinistrySite
    otherChosenMeansUsed : Prop) : Prop :=
  atLeastOneProgramDevelopedAndImplemented ∧ climateIssuesAndRelevantPlanElementsConsidered ∧
    madeAvailableOnMinistrySite ∧ otherChosenMeansUsed

end QuebecLaw.WaterGovernance.Provisions001To032
