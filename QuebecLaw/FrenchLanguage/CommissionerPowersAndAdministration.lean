namespace QuebecLaw.FrenchLanguage

inductive Section204CommissionerAction where
  | receiveAndHearObservations
  | conductOrCommissionAnalysis
  | conductOrCommissionStudyOrResearch (commissionerConsidersNecessary : Bool)
  deriving Repr, DecidableEq

def section204ActionPermitted (forExerciseOfFunctions : Bool)
    (action : Section204CommissionerAction) : Bool :=
  forExerciseOfFunctions &&
    match action with
    | .receiveAndHearObservations | .conductOrCommissionAnalysis => true
    | .conductOrCommissionStudyOrResearch necessary => necessary

inductive Section204_1Investigator where
  | commissioner
  | speciallyAuthorizedByCommissioner
  | other
  deriving Repr, DecidableEq

inductive Section204_1InquiryIncident where
  | inquiryCommissionPowerOtherThanImprisonment
  | immunityOfInquiryCommissioner
  | imprisonmentOrder
  deriving Repr, DecidableEq

def section204_1InquiryIncidentApplies (investigator : Section204_1Investigator)
    (forInvestigation : Bool) (incident : Section204_1InquiryIncident) : Bool :=
  investigator != .other && forInvestigation && incident != .imprisonmentOrder

inductive CommissionerProtectedActor where
  | commissioner
  | employee
  | expertMandatedUnder201
  | other
  deriving Repr, DecidableEq

inductive Section204_2CompelledEvidence where
  | depositionOnInformation
  | documentContainingInformation
  deriving Repr, DecidableEq

def section204_2CompulsionBarApplies (actor : CommissionerProtectedActor)
    (_evidence : Section204_2CompelledEvidence) (informationObtainedInFunctions : Bool) : Bool :=
  actor != .other && informationObtainedInFunctions

def section204_3ProceedingsBarApplies (actor : CommissionerProtectedActor)
    (actOrOmissionInFunctions inGoodFaith : Bool) : Bool :=
  (actor == .commissioner || actor == .employee) && actOrOmissionInFunctions && inGoodFaith

inductive Section204_4Publication where
  | commissionersReportUnderThisOrOtherAct
  | extractOrSummaryOfSuchReport (publishedInGoodFaith : Bool)
  | other
  deriving Repr, DecidableEq

def section204_4CivilActionBarApplies : Section204_4Publication → Bool
  | .commissionersReportUnderThisOrOtherAct => true
  | .extractOrSummaryOfSuchReport goodFaith => goodFaith
  | .other => false

inductive Section204_5Measure where
  | judicialReviewUnderCodeOfCivilProcedure
  | injunction
  | otherProvisionalMeasure
  deriving Repr, DecidableEq

def section204_5MeasureBarApplies (actor : CommissionerProtectedActor)
    (_measure : Section204_5Measure) (exerciseOfFunctions questionOfJurisdiction : Bool) : Bool :=
  actor != .other && exerciseOfFunctions && !questionOfJurisdiction

def section204_5AppealJudgeMaySummarilyAnnul (applicationMade
    decisionOrderOrInjunctionContraryToSection : Bool) : Bool :=
  applicationMade && decisionOrderOrInjunctionContraryToSection

def section204_6CommissionerMayInterveneWithoutNoticeOnOwnInitiative
    (proceedingCouldImpactStatusOrUseOfFrenchInQuebec : Bool) : Bool :=
  proceedingCouldImpactStatusOrUseOfFrenchInQuebec

inductive Section204_7ProfessionalMembership where
  | barreauDuQuebec
  | chambreDesNotairesDuQuebec
  | other
  deriving Repr, DecidableEq

def section204_7DeputyQualified (membership : Section204_7ProfessionalMembership) : Bool :=
  membership != .other

def section204_7AppointmentCompliant (governmentAppointed commissionerRecommended : Bool)
    (membership : Section204_7ProfessionalMembership) : Bool :=
  governmentAppointed && commissionerRecommended && section204_7DeputyQualified membership

def section204_8SalaryCompliant (governmentFixedSalary salarySubsequentlyReduced : Bool) : Bool :=
  governmentFixedSalary && !salarySubsequentlyReduced

def section204_8TermPermitted (termNoMoreThanFiveYears : Bool) : Bool :=
  termNoMoreThanFiveYears

def section204_8ContinuesAfterTerm (termEnded reappointedOrReplaced : Bool) : Bool :=
  termEnded && !reappointedOrReplaced

def section204_8EarlyDismissalPermitted (beforeTermExpiry governmentDismisses forCause : Bool) :
    Bool :=
  beforeTermExpiry && governmentDismisses && forCause

def section204_9DeputyDutiesAndPowersCompliant (commissionerDeterminedThem : Bool) : Bool :=
  commissionerDeterminedThem

def section204_10DeputyActsAsInterim (commissionerAbsent unableToAct officeVacant : Bool) : Bool :=
  commissionerAbsent || unableToAct || officeVacant

def section204_10InterimSalaryCompliant (duringInterim salaryEquivalentToCommissioners : Bool) :
    Bool :=
  !duringInterim || salaryEquivalentToCommissioners

def section204_11StaffAppointmentCompliant (appointedUnderPublicServiceAct : Bool) : Bool :=
  appointedUnderPublicServiceAct

def section204_12PersonnelPolicyCompliant
    (commissionerEstablishedPlanningOrganizationAndDevelopmentPolicies : Bool) : Bool :=
  commissionerEstablishedPlanningOrganizationAndDevelopmentPolicies

def section204_12StaffingCompliant (commissionerDeterminesStaffAssignmentAndPositionLevel
    withinParliamentaryAppropriations : Bool) : Bool :=
  commissionerDeterminesStaffAssignmentAndPositionLevel && withinParliamentaryAppropriations

def section204_13AnnualBudgetProcedureCompliant (commissionerPreparedAndSubmitted
    officeOfAssemblyApprovedWithOrWithoutModification : Bool) : Bool :=
  commissionerPreparedAndSubmitted && officeOfAssemblyApprovedWithOrWithoutModification

def section204_13SupplementaryBudgetProcedureCompliant (foreseesApprovedEstimatesExceeded
    commissionerPreparedAndSubmittedSupplement
    officeOfAssemblyApprovedWithOrWithoutModification : Bool) : Bool :=
  !foreseesApprovedEstimatesExceeded ||
    (commissionerPreparedAndSubmittedSupplement && officeOfAssemblyApprovedWithOrWithoutModification)

def section204_13FinancialAdministrationProvisionApplies (appliesToBudgetFundedBodies : Bool)
    (sectionNumber : Nat) : Bool :=
  appliesToBudgetFundedBodies && sectionNumber != 30 && sectionNumber != 31

structure PublicAdministrationProvision where
  sectionNumber : Nat
  decimal : Option Nat := none
  paragraph : Option Nat := none
  subparagraph : Option Nat := none
  deriving Repr, DecidableEq

/-- An address contributes an exclusion only if the full addressed provision
falls within the enumerated carve-out. Callers classify the applicable
paragraph or subparagraph when the section is partially excluded. -/
def section204_14PublicAdministrationProvisionExcluded (address : PublicAdministrationProvision) :
    Bool :=
  match address.decimal with
  | some decimal =>
    (address.sectionNumber == 77 && decimal == 3) ||
    (address.sectionNumber == 74 && decide (1 ≤ decimal ∧ decimal ≤ 3))
  | none =>
    decide ((10 ≤ address.sectionNumber ∧ address.sectionNumber ≤ 23) ∨
      (25 ≤ address.sectionNumber ∧ address.sectionNumber ≤ 28)) ||
    [44, 46, 48, 49, 50, 53, 74, 75, 78].contains address.sectionNumber ||
    (address.sectionNumber == 9 &&
      (address.paragraph == some 2 ||
        (address.paragraph == some 1 && address.subparagraph == some 6))) ||
    (address.sectionNumber == 24 &&
      (address.paragraph == some 3 ||
        (address.paragraph == some 2 && address.subparagraph == some 3))) ||
    (address.sectionNumber == 45 && address.paragraph == some 4) ||
    (address.sectionNumber == 57 && address.paragraph == some 3)

def section204_14AnnualReportCompliant (includesPublicAdministrationAct24Report : Bool) : Bool :=
  includesPublicAdministrationAct24Report

def section204_14StrategicPlanTablingCompliant (planAdoptedUnderPublicAdministrationAct8
    presidentTabledItInAssembly : Bool) : Bool :=
  !planAdoptedUnderPublicAdministrationAct8 || presidentTabledItInAssembly

def section204_15CommissionerMayRegulate (conditionsOfContractsCommissionerMayEnter : Bool) :
    Bool :=
  conditionsOfContractsCommissionerMayEnter

def section204_15RegulationEffectiveDate (dateApprovedByAssemblyOffice : Option Date) :
    Option Date :=
  dateApprovedByAssemblyOffice

def section204_15PublicationCompliant (publishedInGazetteOfficielle : Bool) : Bool :=
  publishedInGazetteOfficielle

end QuebecLaw.FrenchLanguage
