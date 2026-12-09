namespace QuebecLaw.PayEquity

def section1RedressObjectiveApplies
    (compensationDifferenceDueToSystemicGenderDiscrimination predominantlyFemaleJobClass : Bool) :
    Bool :=
  compensationDifferenceDueToSystemicGenderDiscrimination && predominantlyFemaleJobClass

def section1WithinEnterpriseComparisonRule (predominantlyMaleJobClassExistsInEnterprise : Bool) :
    Bool :=
  predominantlyMaleJobClassExistsInEnterprise

inductive EmploymentTermsInstrument where
  | agreement
  | individualEmploymentContract
  | labourCodeCollectiveAgreement
  | collectiveAgreementDecree
  | constructionCollectiveAgreement
  | otherEmploymentConditionsAgreement
  | regulationGivingEffectToEmploymentConditionsAgreement
  | other
  deriving DecidableEq

def section2ActPrevailsOverInstrument (instrument : EmploymentTermsInstrument) : Bool :=
  decide (instrument ≠ .other)

inductive StatePayEquityActor where
  | government
  | governmentDepartment
  | governmentBody
  | stateMandatary
  | other
  deriving DecidableEq

def section3StateActorBound (actor : StatePayEquityActor) : Bool :=
  decide (actor ≠ .other)

def section3PublicServiceEnterpriseIncludes
    (governmentDepartment governmentBodyOrPersonWithPersonnelAppointedUnderPublicServiceAct
      nationalAssembly : Bool) : Bool :=
  !nationalAssembly &&
    (governmentDepartment || governmentBodyOrPersonWithPersonnelAppointedUnderPublicServiceAct)

def section3ParapublicEnterpriseIncludes
    (educationHigherEducationOrHealthAndSocialServicesEmployer coveredByNationalCoordinationAct :
      Bool) : Bool :=
  educationHigherEducationOrHealthAndSocialServicesEmployer && coveredByNationalCoordinationAct

def section3TreasuryBoardDeemedEmployer (publicServiceOrParapublicEnterprise : Bool) : Bool :=
  publicServiceOrParapublicEnterprise

/-- Exact numerator and denominator of the average, calculated over the year's pay periods. -/
def section6AverageEmployeeCount (payPeriodEmployeeCounts : List Nat) : Option (Nat × Nat) :=
  if payPeriodEmployeeCounts.isEmpty then none
  else some (payPeriodEmployeeCounts.sum, payPeriodEmployeeCounts.length)

def section6AverageMeetsThreshold (threshold : Nat) (payPeriodEmployeeCounts : List Nat) : Bool :=
  !payPeriodEmployeeCounts.isEmpty &&
    decide (threshold * payPeriodEmployeeCounts.length ≤ payPeriodEmployeeCounts.sum)

def section4EmploysAtLeastTen (payPeriodEmployeeCounts : List Nat) : Bool :=
  section6AverageMeetsThreshold 10 payPeriodEmployeeCounts

/-- A returned year is the year from whose January 1 the Act applies. -/
def section4FirstApplicationYear (yearThresholdFirstReached : Nat)
    (payPeriodEmployeeCounts : List Nat) : Option Nat :=
  if section4EmploysAtLeastTen payPeriodEmployeeCounts then some (yearThresholdFirstReached + 1)
  else none

def section4Employer (causesWorkToBeDoneByEmployee : Bool) : Bool :=
  causesWorkToBeDoneByEmployee

def section4ImplementationReportRequired (employer prescribedCaseAndConditionsMet : Bool) : Bool :=
  employer && prescribedCaseAndConditionsMet

def section4DefaultCommissionName : String :=
  "Commission des normes, de l’équité, de la santé et de la sécurité du travail"

def section5SingleEnterpriseAndFederationEmployer
    (qualifyingFederationAndMemberCreditUnions noticeForwardedToCommission currentlyUnrevoked :
      Bool) : Bool :=
  qualifyingFederationAndMemberCreditUnions && noticeForwardedToCommission && currentlyUnrevoked

def section5EmployeeAndAssociationNotificationComplies
    (noticeForwardedOrRevoked employeesInformed certifiedAssociationsInformedIfAny : Bool) : Bool :=
  !noticeForwardedOrRevoked || (employeesInformed && certifiedAssociationsInformedIfAny)

def section7ObligationsContinue (employerPreviouslySubjectUnderSection4Paragraph1
    personHasObligationsUnderAct : Bool) : Bool :=
  employerPreviouslySubjectUnderSection4Paragraph1 && personHasObligationsUnderAct

inductive EmployeeExclusion where
  | recognizedSchoolYearPracticum
  | studentInRelatedFieldAtOwnInstitution
  | studentVacationEmployment
  | legallyRecognizedProfessionalTraining
  | statutoryEmploymentAssistanceWithoutMinimumWageProtection
  | seniorManagement
  | policeOrFirefighter
  deriving DecidableEq

def section8Employee (naturalPerson remuneratedWork underEmployerDirectionOrControl : Bool)
    (exclusion : Option EmployeeExclusion) : Bool :=
  naturalPerson && remuneratedWork && underEmployerDirectionOrControl && exclusion.isNone

structure IndependentOperatorFacts where
  naturalPersonInBusinessForOwnAccountAloneOrInPartnership : Bool
  hasNoEmployees : Bool
  inCourseOfBusinessSimilarOrConnectedActivitiesForPerson : Bool
  servesSeveralClientsSimultaneously : Bool
  exchangesServicesWithSimilarIndependentOperator : Bool
  servesSeveralClientsInTurn : Bool
  suppliesRequiredEquipment : Bool
  eachEngagementShort : Bool
  clientRequiresActivitiesOnlyIntermittently : Bool

def section9IndependentOperatorDeemedEmployee (facts : IndependentOperatorFacts) : Bool :=
  facts.naturalPersonInBusinessForOwnAccountAloneOrInPartnership && facts.hasNoEmployees &&
    facts.inCourseOfBusinessSimilarOrConnectedActivitiesForPerson &&
    !facts.servesSeveralClientsSimultaneously && !facts.exchangesServicesWithSimilarIndependentOperator &&
    !(facts.servesSeveralClientsInTurn && facts.suppliesRequiredEquipment && facts.eachEngagementShort) &&
    !facts.clientRequiresActivitiesOnlyIntermittently

def section9IndependentOperatorOutsideAct (facts : IndependentOperatorFacts) : Bool :=
  facts.naturalPersonInBusinessForOwnAccountAloneOrInPartnership && facts.hasNoEmployees &&
    !section9IndependentOperatorDeemedEmployee facts

def section10EnterpriseWidePlanRequired (payPeriodEmployeeCounts : List Nat) : Bool :=
  section6AverageMeetsThreshold 100 payPeriodEmployeeCounts

def section10SeparateEstablishmentPlanAuthorizationAvailable
    (regionalDisparityWarrants establishmentCoveredBySection11Paragraph2Agreement : Bool) : Bool :=
  regionalDisparityWarrants && !establishmentCoveredBySection11Paragraph2Agreement

def section11RepresentedEmployeePlansRequired (certifiedAssociationRequestedForItsEmployees :
    Bool) : Bool :=
  certifiedAssociationRequestedForItsEmployees

def section11RequestedPlanScopeComplies
    (coversRepresentedEmployeesAcrossEnterprise plansConformToSection10Authorization : Bool) :
    Bool :=
  coversRepresentedEmployeesAcrossEnterprise || plansConformToSection10Authorization

def section11AgreedSeparatePlansPermitted
    (employerAndOneOrMoreCertifiedAssociationsAgree establishmentsOutsideSection10Authorization :
      Bool) : Bool :=
  employerAndOneOrMoreCertifiedAssociationsAgree && establishmentsOutsideSection10Authorization

def section11OtherEmployeePlanPermitted (representedPlanEstablishedByRequestOrAgreement : Bool) :
    Bool :=
  representedPlanEstablishedByRequestOrAgreement

def section11ParapublicPlanCountsComply (representedPlanCount unrepresentedPlanCount : Nat)
    (separateUnrepresentedEducationPlan separateUnrepresentedHealthAndSocialServicesPlan : Bool) :
    Bool :=
  decide (representedPlanCount = 1 ∧ unrepresentedPlanCount = 2) &&
    separateUnrepresentedEducationPlan &&
    separateUnrepresentedHealthAndSocialServicesPlan

def section12CommonProcedurePermitted (employerCount : Nat) (eachCommitteeAgreed : Bool) : Bool :=
  decide (2 ≤ employerCount) && eachCommitteeAgreed

def section12EmployerRemainsResponsibleForOwnPlan (usingCommonProcedure : Bool) : Bool :=
  usingCommonProcedure

def section12_1RecognitionPermitted
    (groupApplied commissionVerifiedSufficientSharedCharacteristicsToFurtherActPurpose : Bool) :
    Bool :=
  groupApplied && commissionVerifiedSufficientSharedCharacteristicsToFurtherActPurpose

def section12_1CommissionSetsSingleEnterpriseDeadline
    (groupRecognized differentDeadlinesApplyToEnterprises : Bool) : Bool :=
  groupRecognized && differentDeadlinesApplyToEnterprises

def section12_1EmployerProvisionsApplyToRecognizedGroup (groupRecognized : Bool) : Bool :=
  groupRecognized

def section12_1EmployersRemainResponsibleForOwnAdjustmentPayments (groupRecognized : Bool) : Bool :=
  groupRecognized

def section12_1AdjustmentPaymentDate
    (singleEnterpriseDate : Nat) (originalEnterpriseDate : Option Nat) : Nat :=
  originalEnterpriseDate.getD singleEnterpriseDate

def section12_1PrescriptionPeriod (remedySought : Bool)
    (ordinarySection103_1Period additionalCommissionTime : Nat) : Nat :=
  ordinarySection103_1Period + if remedySought then additionalCommissionTime else 0

def section13RegulatoryPlanRouteApplies (noPredominantlyMaleJobClassInEnterprise : Bool) : Bool :=
  noPredominantlyMaleJobClassInEnterprise

def section13ExternalComparatorsPermitted
    (noPredominantlyMaleJobClassInEnterprise comparatorsFromSimilarEnterprise commissionApproved
      committeeAgreed jointPlanUnderSection32 : Bool) (predominantlyMaleComparatorClasses : Nat) :
    Bool :=
  noPredominantlyMaleJobClassInEnterprise && comparatorsFromSimilarEnterprise &&
    decide (2 ≤ predominantlyMaleComparatorClasses) &&
    (commissionApproved || committeeAgreed || jointPlanUnderSection32)

def section13JointApprovalRequestPermitted (employerCount : Nat) : Bool :=
  decide (2 ≤ employerCount)

def section14InformationDistributionComplies
    (commissionRequested visibleAndAccessiblePosting distributedToEmployees : Bool) : Bool :=
  !commissionRequested || visibleAndAccessiblePosting || distributedToEmployees

def section14InformationTechnologyPostingPermitted : Bool := true

def section14_1PlanPreparationRecordsMustBeKept (planCompleted : Bool) : Bool :=
  !planCompleted

def section14_1CompletionRecordsAndPostingContentsMustBeKept
    (sixYearsSinceSection76Paragraph2PostingElapsed chapterVIComplaintOrInvestigationPending :
      Bool) : Bool :=
  !sixYearsSinceSection76Paragraph2PostingElapsed || chapterVIComplaintOrInvestigationPending

def section15PlanConductProhibited
    (employerCertifiedAssociationOrCommitteeMember establishingPayEquityPlan
      badFaith arbitrary discriminatory grosslyNegligentTowardEmployees : Bool) : Bool :=
  employerCertifiedAssociationOrCommitteeMember && establishingPayEquityPlan &&
    (badFaith || arbitrary || discriminatory || grosslyNegligentTowardEmployees)

def section16EmployeeParticipationComplies (committeeEstablished employeesRepresented : Bool) :
    Bool :=
  committeeEstablished && employeesRepresented

def employeeRepresentativesWomenAtLeastHalf (employeeRepresentatives womenRepresentatives : Nat) :
    Bool :=
  decide (0 < employeeRepresentatives ∧ womenRepresentatives ≤ employeeRepresentatives ∧
    employeeRepresentatives ≤ 2 * womenRepresentatives)

def section17CommitteeCompositionComplies
    (totalMembers employeeRepresentatives womenEmployeeRepresentatives : Nat)
    (remainingRepresentativesDesignatedByEmployer : Bool) : Bool :=
  decide (3 ≤ totalMembers ∧ employeeRepresentatives ≤ totalMembers ∧
    2 * totalMembers ≤ 3 * employeeRepresentatives) &&
    employeeRepresentativesWomenAtLeastHalf employeeRepresentatives womenEmployeeRepresentatives &&
    remainingRepresentativesDesignatedByEmployer

def section18CertifiedAssociationDesignatesRepresentatives
    (allEmployeesInPlanRepresentedBySameCertifiedAssociation : Bool) : Bool :=
  allEmployeesInPlanRepresentedBySameCertifiedAssociation

def section18AlternativeParticipationPermitted
    (allEmployeesInPlanRepresentedBySameCertifiedAssociation agreedWithEmployer : Bool)
    (employeeRepresentatives womenEmployeeRepresentatives : Nat) : Bool :=
  allEmployeesInPlanRepresentedBySameCertifiedAssociation && agreedWithEmployer &&
    employeeRepresentativesWomenAtLeastHalf employeeRepresentatives womenEmployeeRepresentatives

def section19UnrepresentedEmployeesDesignateRepresentatives
    (planOnlyConcernsEmployeesWithoutCertifiedAssociation : Bool) : Bool :=
  planOnlyConcernsEmployeesWithoutCertifiedAssociation

def section19_1ClassRepresentationExtended
    (publicServiceOrParapublic applicableCertifiedAssociationOrSection21_1Group
      representsEmployeesInCoveredClass employeeInClassWithoutCertification planCompleted : Bool) :
    Bool :=
  publicServiceOrParapublic && applicableCertifiedAssociationOrSection21_1Group &&
    representsEmployeesInCoveredClass && employeeInClassWithoutCertification && !planCompleted

def section19_1AdjustmentsAndPaymentTermsExclusive (employeeCoveredBySection19_1Plan : Bool) : Bool :=
  employeeCoveredBySection19_1Plan

def section20MixedDesignationRulesApply
    (moreThanOneCertifiedAssociation someEmployeesUnrepresented : Bool) : Bool :=
  moreThanOneCertifiedAssociation || someEmployeesUnrepresented

/-- Check one represented association or the group of employees without certification. -/
def section20ConstituencyDesignationComplies
    (employeesInConstituency employeesUnderPlan appointees employeeRepresentatives : Nat) : Bool :=
  decide (0 < employeesInConstituency ∧ employeesInConstituency ≤ employeesUnderPlan ∧
    1 ≤ appointees ∧ appointees ≤ employeeRepresentatives) &&
    (decide (2 * employeesInConstituency ≤ employeesUnderPlan) ||
      decide (employeeRepresentatives < 2 * appointees))

def section20AdditionalDesignationsPermitted (employerGranted respectsMajorityRequirement
    assessedRepresentedShareRelativeToUnrepresentedEmployees : Bool) : Bool :=
  employerGranted && respectsMajorityRequirement &&
    assessedRepresentedShareRelativeToUnrepresentedEmployees

inductive PublicSectorDeemedAssociation where
  | governmentRecognizedUncertifiedEmployeeAssociation
  | healthAndSocialServicesGovernanceSection60Body
  | inuitAndNaskapiHealthAndSocialServicesSection432Body
  | other
  deriving DecidableEq

def section20_1CertifiedAssociationTreatment
    (publicServiceOrParapublic planForEmployeesWithoutCertification : Bool)
    (organization : PublicSectorDeemedAssociation) : Bool :=
  publicServiceOrParapublic && planForEmployeesWithoutCertification && decide (organization ≠ .other)

def section20_1AdaptedSection19_1Applies (associationBodyOrEmployeeCoveredBySection20_1 : Bool) :
    Bool :=
  associationBodyOrEmployeeCoveredBySection20_1

end QuebecLaw.PayEquity
