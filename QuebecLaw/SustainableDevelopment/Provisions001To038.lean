namespace QuebecLaw.SustainableDevelopment.Provisions001To038

/-- Section 1. Purposes of the Administration's management framework. -/
inductive FrameworkPurpose where
  | integrateSustainabilityAcrossAdministration
  | promoteCoherentGovernmentAction
  | enhanceAccountability
  deriving DecidableEq

def frameworkPurposes : List FrameworkPurpose :=
  [.integrateSustainabilityAcrossAdministration, .promoteCoherentGovernmentAction,
    .enhanceAccountability]

/-- Section 2. The present and future needs limbs are cumulative. -/
def sustainableDevelopment (meetsPresentNeeds preservesFutureCapacity longTermApproach
    accountsForInterrelatedEnvironmentalSocialAndEconomicDimensions : Prop) : Prop :=
  meetsPresentNeeds ∧ preservesFutureCapacity ∧ longTermApproach ∧
    accountsForInterrelatedEnvironmentalSocialAndEconomicDimensions

/-- Section 3. The default definition is qualified by context and statutory exclusions. -/
def inAdministrationUnderDefaultDefinition (governmentCouncilDepartmentOrAgency
    designatedPersonOrStaffInAssignedFunctions otherStatutoryExclusion
    administrativeBodyExercisingAdjudicativeFunctions : Prop) : Prop :=
  (governmentCouncilDepartmentOrAgency ∨ designatedPersonOrStaffInAssignedFunctions) ∧
    ¬ otherStatutoryExclusion ∧ ¬ administrativeBodyExercisingAdjudicativeFunctions

/-- Section 4. Issue of an extension order requires eligible bodies and prior consultation. -/
def extensionOrderEligible (municipalSchoolOrHealthBodyUnderAccessAct
    consultedDirectlyOrThroughAssociationOrCompetentRegionalBody : Prop) : Prop :=
  municipalSchoolOrHealthBodyUnderAccessAct ∧
    consultedDirectlyOrThroughAssociationOrCompetentRegionalBody

/-- Section 5. The strategy and both sources of principles apply cumulatively. -/
def implementationConsistent (basedOnGovernmentStrategy consistentWithStrategyPrinciples
    consistentWithDivisionPrinciples : Prop) : Prop :=
  basedOnGovernmentStrategy ∧ consistentWithStrategyPrinciples ∧ consistentWithDivisionPrinciples

/-- Section 6. The Administration takes all sixteen principles into account. -/
inductive Principle where
  | healthAndQualityOfLife | socialEquityAndSolidarity | environmentalProtection
  | economicEfficiency | participationAndCommitment | accessToKnowledge | subsidiarity
  | intergovernmentalPartnership | prevention | precaution | culturalHeritage
  | biodiversityPreservation | ecosystemCapacity | responsibleProductionAndConsumption
  | polluterPays | internalizationOfCosts
  deriving DecidableEq

def accountsForPrinciples (considered : Principle → Prop) : Prop :=
  ∀ principle, considered principle

/-- Section 7. Core and conditional contents of the strategy. -/
def strategyContentsComply (approachIssuesDirectionsAndObjectives
    concertedMeansAndRoles additionalPrinciplesAppropriate additionalPrinciplesStated
    periodicReview indicatorOrStrategyCriteriaStatusReport : Prop) : Prop :=
  approachIssuesDirectionsAndObjectives ∧ concertedMeansAndRoles ∧
    (additionalPrinciplesAppropriate → additionalPrinciplesStated) ∧
    (periodicReview → indicatorOrStrategyCriteriaStatusReport)

/-- Section 8. Parliamentary committee hearings are required for either triggering event. -/
def parliamentaryConsultationRequired (developingStrategy reviewingStrategy : Prop) : Prop :=
  developingStrategy ∨ reviewingStrategy

/-- Section 9. The default date is adoption, subject to a government-selected later date. -/
def strategyEffectiveDateComplies (adoptionDate effectiveDate : Nat)
    (laterDateDeterminedByGovernment : Prop) : Prop :=
  effectiveDate = adoptionDate ∨
    (adoptionDate < effectiveDate ∧ laterDateDeterminedByGovernment)

/-- Section 9. Determine the review deadline from the five-year cycle and authorized deferral. -/
def reviewDeadlineComplies (elapsedYears deferralYears : Nat) (deferralAuthorized : Prop) : Prop :=
  deferralYears ≤ 2 ∧ (deferralYears > 0 → deferralAuthorized) ∧ elapsedYears ≤ 5 + deferralYears

inductive StrategyDocument where
  | strategy | periodicReview | amendment | implementationStatusReport
  deriving DecidableEq

/-- Section 10. Mandatory publication and accessibility under the first paragraph. -/
def publicationRequired : StrategyDocument → Prop
  | .implementationStatusReport => False
  | _ => True

/-- Section 10. The second paragraph requires tabling by the Premier. -/
def premierTablingRequired : StrategyDocument → Prop
  | .amendment => False
  | _ => True

/-- Section 11. Adoption by the Government in the following calendar year. -/
def firstStrategyAdoptionComplies (assentYear adoptionYear : Nat)
    (adoptedByGovernment : Prop) : Prop :=
  adoptedByGovernment ∧ adoptionYear = assentYear + 1

/-- Section 12. First list due by the end of the calendar year after strategy adoption. -/
def firstIndicatorsSubmissionComplies (strategyAdoptionYear submissionYear : Nat)
    (submittedByMinisterToGovernmentForAdoption : Prop) : Prop :=
  submittedByMinisterToGovernmentForAdoption ∧
    strategyAdoptionYear ≤ submissionYear ∧ submissionYear ≤ strategyAdoptionYear + 1

/-- Section 13(3). Ministerial implementation status reports have a five-year maximum interval. -/
def implementationStatusReportComplies (elapsedYears : Nat) (draftedWithConcernedDepartments
    submittedForGovernmentApproval : Prop) : Prop :=
  elapsedYears ≤ 5 ∧ draftedWithConcernedDepartments ∧ submittedForGovernmentApproval

/-- Section 14. Section 4 bodies are covered irrespective of an extension order. -/
def assistanceRequired (ministerRequested matterWithinJurisdiction
    administrationDepartmentOrAgency section4BodyOrInstitution : Prop) : Prop :=
  ministerRequested ∧ matterWithinJurisdiction ∧
    (administrationDepartmentOrAgency ∨ section4BodyOrInstitution)

/-- Section 15. The public planning document specifies objectives and implementation activities. -/
def publicPlanningDocumentComplies (madePublic statesSpecificObjectives
    statesPlannedActivitiesOrInterventions : Prop) : Prop :=
  madePublic ∧ statesSpecificObjectives ∧ statesPlannedActivitiesOrInterventions

/-- Section 16. Government directives may specify the form, content and update timing. -/
inductive PlanningDirectiveSubject where
  | form | content | updateFrequency | updateIntervals
  deriving DecidableEq

def planningDirectiveSubjects : List PlanningDirectiveSubject :=
  [.form, .content, .updateFrequency, .updateIntervals]

/-- Section 17. Annual report has conditional objectives and commissioner-response content. -/
def annualReportComplies (specialSection statesObjectivesOrApplicableReasons
    accountsForActivitiesResultsAndMonitoring hadCommissionerCommentsOrRecommendations
    statesResponsiveMeasures : Prop) : Prop :=
  specialSection ∧ statesObjectivesOrApplicableReasons ∧
    accountsForActivitiesResultsAndMonitoring ∧
    (hadCommissionerCommentsOrRecommendations → statesResponsiveMeasures)

/-- Section 36. The responsible office as named by the archived statute. -/
def responsibleMinister : String := "Minister of Sustainable Development, Environment and Parks"

/-- Section 37. Initial April 19 deadline in 2013, then April 19 every tenth year.
    The caller supplies whether submission occurred by the due date in the indexed cycle. -/
def statutoryReportDeadlineYear (cycle : Nat) : Nat :=
  2013 + 10 * cycle

def statutoryReportComplies (submittedByDueDate publishedOnMinistryWebsite : Prop) : Prop :=
  submittedByDueDate ∧ publishedOnMinistryWebsite

end QuebecLaw.SustainableDevelopment.Provisions001To038
