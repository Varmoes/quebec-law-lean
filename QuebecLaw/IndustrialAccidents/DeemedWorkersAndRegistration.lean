namespace QuebecLaw.IndustrialAccidents.DeemedWorkersAndRegistration

structure IndependentOperatorActivities where
  inCourseOfOwnBusiness : Bool
  similarOrConnectedToActivitiesOfHiringPersonsEstablishment : Bool
  worksForSeveralPersonsSimultaneously : Bool
  exchangesServicesWithSimilarIndependentOperator : Bool
  servesSeveralPersonsInTurn : Bool
  suppliesRequiredEquipment : Bool
  eachEngagementShort : Bool
  clientRequiresActivitiesOnlyIntermittently : Bool

def section9DeemedWorker (facts : IndependentOperatorActivities) : Bool :=
  facts.inCourseOfOwnBusiness && facts.similarOrConnectedToActivitiesOfHiringPersonsEstablishment &&
    !facts.worksForSeveralPersonsSimultaneously && !facts.exchangesServicesWithSimilarIndependentOperator &&
    !(facts.servesSeveralPersonsInTurn && facts.suppliesRequiredEquipment && facts.eachEngagementShort) &&
    !facts.clientRequiresActivitiesOnlyIntermittently

inductive StudentStatutoryEmployer where
  | educationalInstitution
  | schoolServiceCentre
  | schoolBoard
  deriving DecidableEq

def section10StudentEmployer (usualEmployer : StudentStatutoryEmployer)
    (student unpaidShadowingOrTrainingUnderInstitutionResponsibility
      prescribedCase governmentWorkerUnderSection11Paragraph4 : Bool) : Option StudentStatutoryEmployer :=
  if student && !governmentWorkerUnderSection11Paragraph4 &&
    (unpaidShadowingOrTrainingUnderInstitutionResponsibility || prescribedCase) then
    some usualEmployer
  else none

def section10_1DeemedWorkerOfHiringPerson (paperCarrierHiredByPerson : Bool) : Bool :=
  paperCarrierHiredByPerson

inductive GovernmentWorkRoute where
  | compensatoryOrAdaptationProgram (childCoveredByParagraph3 : Bool)
  | probationOrSuspensionOrderCommunityService
  | criminalCodeAlternativeMeasures
  | childYouthProtectionYouthJusticeOrCourtOrderedWorkServiceOrTraining
  | individualAndFamilyAssistanceProgram (ministerialWageSubsidyMeasureOrProgram : Bool)
  | other

def section11DeemedGovernmentWorker : GovernmentWorkRoute → Bool
  | .compensatoryOrAdaptationProgram coveredChild => !coveredChild
  | .probationOrSuspensionOrderCommunityService | .criminalCodeAlternativeMeasures |
      .childYouthProtectionYouthJusticeOrCourtOrderedWorkServiceOrTraining => true
  | .individualAndFamilyAssistanceProgram wageSubsidy => !wageSubsidy
  | .other => false

inductive EmergencyAssistanceBasis where
  | volunteerAcceptedByResponsibleAuthorityAtCoveredEvent
  | acceptedOrRequiredUnderSection23Or57LocalEmergency
  | acceptedOrRequiredUnderSection23Or57NationalEmergency
  | acceptedOrRequiredUnderSection23Or57MinisterDeclaredForMunicipality
  | other

inductive EmergencyStatutoryEmployer where
  | responsibleAuthority
  | localMunicipality
  | government
  deriving DecidableEq

def section12DeemedEmployer (assistedDeployedPersonnel : Bool)
    (basis : EmergencyAssistanceBasis) : Option EmergencyStatutoryEmployer :=
  if assistedDeployedPersonnel then
    match basis with
    | .volunteerAcceptedByResponsibleAuthorityAtCoveredEvent => some .responsibleAuthority
    | .acceptedOrRequiredUnderSection23Or57LocalEmergency |
        .acceptedOrRequiredUnderSection23Or57MinisterDeclaredForMunicipality => some .localMunicipality
    | .acceptedOrRequiredUnderSection23Or57NationalEmergency => some .government
    | .other => none
  else none

def section12ReturnToWorkRightApplies : Bool := false

def section12_0_1DeemedWorkerOfMunicipalFireServiceAuthority
    (atSection40Event assistedMunicipalFirefighters expresslyAcceptedOrRequiredUnderSection40 : Bool) :
    Bool :=
  atSection40Event && assistedMunicipalFirefighters && expresslyAcceptedOrRequiredUnderSection40

def section12_0_1ReturnToWorkRightApplies : Bool := false

def section12_1DeemedWorkerOfReintegrationSupportFund
    (confined remuneratedWorkUnderActivitiesProgram section74FundInFacility : Bool) : Bool :=
  confined && remuneratedWorkUnderActivitiesProgram && section74FundInFacility

def section12_1CorrectionalIndemnityRulesApply (indemnityOwingToConfinedPerson : Bool) : Bool :=
  indemnityOwingToConfinedPerson

structure VolunteerCoverageStatement where
  sentToCommission : Bool
  statesActivitiesAtEstablishment : Bool
  statesNatureOfVolunteerWork : Bool
  statesActualOrProspectiveVolunteerCountInCurrentYear : Bool
  statesAverageVolunteerWorkDuration : Bool
  statesRequestedProtectionPeriodWithinCurrentYear : Bool

def section13VolunteerDeemedWorker
    (volunteerWorkForEstablishment serviceUserAgreed duringDeclaredPeriod : Bool)
    (statement : VolunteerCoverageStatement) : Bool :=
  volunteerWorkForEstablishment && serviceUserAgreed && duringDeclaredPeriod &&
    statement.sentToCommission && statement.statesActivitiesAtEstablishment &&
    statement.statesNatureOfVolunteerWork && statement.statesActualOrProspectiveVolunteerCountInCurrentYear &&
    statement.statesAverageVolunteerWorkDuration && statement.statesRequestedProtectionPeriodWithinCurrentYear

def section13ReturnToWorkRightApplies : Bool := false

def section14CommissionRequestComplies
    (sentSection13Statement commissionRequested keptCurrentVolunteerList
      postedAccessibleNoticeOfPeriodCoverageAndReturnToWorkException : Bool) : Bool :=
  !(sentSection13Statement && commissionRequested) ||
    (keptCurrentVolunteerList && postedAccessibleNoticeOfPeriodCoverageAndReturnToWorkException)

inductive RehabilitationServiceParticipant where
  | userUnderHealthAndSocialServicesGovernanceAct
  | userUnderInuitAndNaskapiHealthAndSocialServicesAct
  | beneficiaryUnderCreeHealthAndSocialServicesAct
  | other
  deriving DecidableEq

def section15WorkerStatusAvailable
    (participant : RehabilitationServiceParticipant)
    (workForPhysicalMentalOrSocialRehabilitation underCoveredInstitutionResponsibility
      withinApplicableCommissionAgreementWithSanteQuebecOrMinister : Bool) : Bool :=
  decide (participant ≠ .other) && workForPhysicalMentalOrSocialRehabilitation &&
    underCoveredInstitutionResponsibility && withinApplicableCommissionAgreementWithSanteQuebecOrMinister

inductive GovernmentProjectEmployer where
  | government
  | agency
  | legalPerson
  deriving DecidableEq

def section16DeemedEmployerAvailable (doingGovernmentProjectWork : Bool)
    (withinApplicableAgreement : Option GovernmentProjectEmployer) : Option GovernmentProjectEmployer :=
  if doingGovernmentProjectWork then withinApplicableAgreement else none

def section16AgreementSubjectToSection170ParagraphsTwoAndThree (agreementUnderSection16 : Bool) :
    Bool :=
  agreementUnderSection16

def section17ActAppliesToFederalEmployee
    (federalEmployeeCoveredByGovernmentEmployeesCompensationAct
      withinApplicationSpecifiedBySection170Agreement : Bool) : Bool :=
  federalEmployeeCoveredByGovernmentEmployeesCompensationAct &&
    withinApplicationSpecifiedBySection170Agreement

inductive RegistrationCapacity where
  | independentOperator
  | domesticWorkerOutsideActWorkerDefinition
  | familyTypeResource
  | intermediateResource
  | executiveOfficer
  | directorOfLegalPerson
  | employer (individualWhoHiresDomesticWorker : Bool)
  | other

def section18RegistrationAvailable : RegistrationCapacity → Bool
  | .employer individual => !individual
  | .other => false
  | _ => true

def section18RegistrationUnnecessaryForBoardDuties
    (workerDirectorOfEmployingLegalPerson exercisingBoardFunctions : Bool) : Bool :=
  workerDirectorOfEmployingLegalPerson && exercisingBoardFunctions

inductive ThirdPartyRegistration where
  | qualifyingAssociationRegistersMembers
  | individualRegistersQualifyingHiredWorker
  | other

inductive RegistrationEmployerChapter where
  | chapterIX
  | chapterXIII
  | other
  deriving DecidableEq

def section19DeemedEmployerForChapter (registration : ThirdPartyRegistration)
    (chapter : RegistrationEmployerChapter) : Bool :=
  match registration with
  | .qualifyingAssociationRegistersMembers => decide (chapter = .chapterIX)
  | .individualRegistersQualifyingHiredWorker => decide (chapter = .chapterIX ∨ chapter = .chapterXIII)
  | .other => false

def section19IndividualRegistrantNoticeComplies
    (individualRegistersQualifyingHiredWorker informedAboutProtection informedOfAmount : Bool) :
    Bool :=
  !individualRegistersQualifyingHiredWorker || (informedAboutProtection && informedOfAmount)

def section20EntitledToBenefitsAsWorker (registeredWithCommission employmentInjury : Bool) : Bool :=
  registeredWithCommission && employmentInjury

def section21RegistrationNoticeComplies
    (written nameAndAddress placeNatureAndExpectedDuration amountRequested : Bool) : Bool :=
  written && nameAndAddress && placeNatureAndExpectedDuration && amountRequested

/-- The applicable annualized minimum is supplied under the governing interpretation. -/
def section21ProtectionAmountPermitted
    (requested applicableGrossAnnualMinimumAtRegistration maximumAnnualInsurableEarnings : Nat) :
    Bool :=
  decide (applicableGrossAnnualMinimumAtRegistration ≤ requested ∧
    requested ≤ maximumAnnualInsurableEarnings)

def section22AssociationRecordsComply (currentMemberListAndProtectionAmounts : Bool) : Bool :=
  currentMemberListAndProtectionAmounts

def section22MemberPublicationComplies (conveysCoverage newspaperCirculatesInEachDomicileArea : Bool)
    (daysAfterRegistration : Nat) : Bool :=
  conveysCoverage && newspaperCirculatesInEachDomicileArea && decide (daysAfterRegistration ≤ 30)

inductive RegistrationCessationEvent where
  | writtenNoticeFromPersonOrAssociationThatRegisteredReceived (receiptDay : Nat)
  | individualAssessmentUnpaidWhenDue (dueDay : Nat)
  | associationNonpaymentNoticePublished (publicationDay : Nat)
  | other

def section23ProtectionCessationDay : RegistrationCessationEvent → Option Nat
  | .writtenNoticeFromPersonOrAssociationThatRegisteredReceived receiptDay => some receiptDay
  | .individualAssessmentUnpaidWhenDue dueDay => some dueDay
  | .associationNonpaymentNoticePublished publicationDay => some (publicationDay + 10)
  | .other => none

def section23AssociationNonpaymentPublicationComplies
    (commissionPublishedInNewspaperCirculatingInEachDomicileArea : Bool)
    (daysAfterDefault : Nat) : Bool :=
  commissionPublishedInNewspaperCirculatingInEachDomicileArea && decide (daysAfterDefault ≤ 30)

def section24DeregistrationNoticeComplies
    (multipleMembers writtenIndividualNotice newspaperCirculatesInEachDomicileArea : Bool)
    (daysInAdvance : Nat) : Bool :=
  decide (30 ≤ daysInAdvance) &&
    (if multipleMembers then newspaperCirculatesInEachDomicileArea else writtenIndividualNotice)

end QuebecLaw.IndustrialAccidents.DeemedWorkersAndRegistration
