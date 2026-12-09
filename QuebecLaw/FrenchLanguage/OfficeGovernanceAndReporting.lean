namespace QuebecLaw.FrenchLanguage

def section157EstablishedOfficeName : String := "Office québécois de la langue française"

inductive OfficeHeadOfficeCity where
  | quebec
  | montreal

def section158HeadOfficeRequirements (_city : OfficeHeadOfficeCity)
    (governmentDeterminedSite addressPublished changeOccurred changePublished : Bool) : Bool :=
  governmentDeterminedSite && addressPublished && (!changeOccurred || changePublished)

def section158OfficeLocationsComply
    (hasOfficeInQuebec hasOfficeInMontreal otherOfficesAllInQuebec : Bool) : Bool :=
  hasOfficeInQuebec && hasOfficeInMontreal && otherOfficesAllInQuebec

inductive OfficeCharterMandate where
  | linguisticOfficializationAndTerminologyPolicy
  | civilAdministrationCompliancePrograms
  | enterpriseFrancizationAndApplicableFrenchLearningWithFrancisationQuebec
  | ensureCharterCompliance (subjectToMinisterAndCommissionerPowers : Bool)

def section159MandateRecognized : OfficeCharterMandate → Bool
  | .ensureCharterCompliance powersRespected => powersRespected
  | _ => true

structure OfficeLinguisticReportIndicators where
  languageOfWork : Bool
  languageRequirementsOnHiring : Bool
  languageOfPublicServices : Bool
  languageOfBusinessServices : Bool
  statutoryStudentNumbersAndQuotas : Bool
  francizationAttendanceRegistrationsLevelsAndSuccess : Bool
  languageShifts : Bool
  frenchPolicyInMultiYearImmigrationPlan : Bool

def section160StatutoryIndicatorsCovered (indicators : OfficeLinguisticReportIndicators) : Bool :=
  indicators.languageOfWork && indicators.languageRequirementsOnHiring &&
    indicators.languageOfPublicServices && indicators.languageOfBusinessServices &&
    indicators.statutoryStudentNumbersAndQuotas &&
    indicators.francizationAttendanceRegistrationsLevelsAndSuccess && indicators.languageShifts &&
    indicators.frenchPolicyInMultiYearImmigrationPlan

def section160ReportRequirements
    (intervalNoMoreThanFiveYears reportToMinister showsVariationInStatutoryIndicators
      comparesFrenchAndEnglishUseWithRestOfCanada usesStatisticsInstituteData
      otherIndicatorsDeterminedWithCommissioner : Bool) : Bool :=
  intervalNoMoreThanFiveYears && reportToMinister && showsVariationInStatutoryIndicators &&
    comparesFrenchAndEnglishUseWithRestOfCanada && usesStatisticsInstituteData &&
    otherIndicatorsDeterminedWithCommissioner

inductive OfficeReportTablingClock where
  | receiptWhileAssemblySitting (daysSinceReceipt : Nat)
  | assemblyNotSitting (daysSinceResumption : Nat)

/-- Repeated tabling rule in sections 160, 161.1 and 165.10. -/
def officeReportTablingTimely : OfficeReportTablingClock → Bool
  | .receiptWhileAssemblySitting days => decide (days ≤ 30)
  | .assemblyNotSitting days => decide (days ≤ 15)

inductive EnterpriseFrenchSphere where
  | work
  | communication
  | commerce
  | business

def section161OfficePromotesNormalEverydayFrench (_sphere : EnterpriseFrenchSphere) : Bool := true

def section161PromotionMeasureAvailable (appropriateToPromoteFrench : Bool) : Bool :=
  appropriateToPromoteFrench

def section161CollaborationRequired
    (governmentDepartmentGovernmentBodyOrMunicipalBody stateLanguagePolicyApplies : Bool) : Bool :=
  governmentDepartmentGovernmentBodyOrMunicipalBody && stateLanguagePolicyApplies

def section161_1ProgramsMandateSatisfied
    (helpsDefineAndDevelopFrancizationAndCompliancePrograms overseesApplication : Bool) : Bool :=
  helpsDefineAndDevelopFrancizationAndCompliancePrograms && overseesApplication

def section161_1BiennialReportRequirement
    (submittedToMinister coversEvolutionOfPrograms meetsTwoYearCycle : Bool) : Bool :=
  submittedToMinister && coversEvolutionOfPrograms && meetsTwoYearCycle

inductive FrenchSupportAudience where
  | civilAdministration
  | semipublicAgency
  | enterprise
  | association
  | naturalPerson

def section162OfficeMayAssistOrReceiveSuggestions (_audience : FrenchSupportAudience)
    (concernsFrenchQualityOrCharterApplication : Bool) : Bool :=
  concernsFrenchQualityOrCharterApplication

def section162OfficeMayReportSuggestionsToMinister (observationsWithinScope : Bool) : Bool :=
  observationsWithinScope

inductive OfficeResearchTopic where
  | languageRights
  | languagePolicies
  | linguisticDemography
  | anotherTopicNecessaryToApplyCharter

def section163ResearchProgramComplies (_topic : OfficeResearchTopic)
    (establishedWithFrenchLanguageCommissioner : Bool) : Bool :=
  establishedWithFrenchLanguageCommissioner

def section163OfficeMayConductOrCommissionStudy (studyProvidedForByResearchProgram : Bool) : Bool :=
  studyProvidedForByResearchProgram

def section163_1ReportToCommissionerRequired
    (officeInitiativeOrCommissionerRequest linguisticMatterRelevantToCharterObjectivesAndObligations :
      Bool) : Bool :=
  officeInitiativeOrCommissionerRequest && linguisticMatterRelevantToCharterObjectivesAndObligations

inductive ExternalOfficeAgreementCounterparty where
  | governmentOtherThanQuebec
  | departmentOrAgencyOfOtherGovernment
  | internationalOrganization
  | agencyOfInternationalOrganization

def section164OfficeMayAgreeOrJoinProject (counterpartyIsPersonOrAgency : Bool) : Bool :=
  counterpartyIsPersonOrAgency

def section164ExternalAgreementAuthorized (_counterparty : ExternalOfficeAgreementCounterparty)
    (compliesWithApplicableLegislation : Bool) : Bool :=
  compliesWithApplicableLegislation

def section165OfficeMembershipComplies
    (presidentAndDirectorGeneralGovernmentAppointed sixOthersGovernmentAppointed
      eachAppointedTermNoLongerThanFiveYears deputyMinisterPermanentAndNonvoting : Bool) :
    Bool :=
  presidentAndDirectorGeneralGovernmentAppointed && sixOthersGovernmentAppointed &&
    eachAppointedTermNoLongerThanFiveYears && deputyMinisterPermanentAndNonvoting

/-- The caller establishes the applicable official with authority to designate
the substitute under the governing bilingual text and version. -/
def section165SubstitutionAuthorized (designatedByAuthorizedOfficial : Bool) : Bool :=
  designatedByAuthorizedOfficial

def section165NonPermanentMemberContinues
    (termExpired replacedOrReappointed : Bool) : Bool :=
  termExpired && !replacedOrReappointed

def section165_1QuorumMet (membersPresent membersForQuorum : Nat) : Bool :=
  decide (membersPresent ≤ membersForQuorum ∧ membersForQuorum < 2 * membersPresent)

def section165_1CastingVoteAvailable (presidentAndDirectorGeneralPresiding votesTied : Bool) :
    Bool :=
  presidentAndDirectorGeneralPresiding && votesTied

def section165_2MeetingRequirements
    (locationInQuebec remoteParticipation usedMeansAllowingAllParticipantsToCommunicateOrally :
      Bool) : Bool :=
  locationInQuebec && (!remoteParticipation || usedMeansAllowingAllParticipantsToCommunicateOrally)

inductive PresidentDirectOfficePower where
  | section38FirstParagraph
  | section40
  | sections128_6Through134_6
  | section139
  | section143
  | section146_1
  | section146_2
  | section149
  | section151
  | titleIII_1

def section165_3ManagementRequirements (withinInternalBylawsAndPolicies : Bool) : Bool :=
  withinInternalBylawsAndPolicies

def section165_3DirectPowerAndPeriodicReporting (_power : PresidentDirectOfficePower)
    (periodicallyReportsToOffice : Bool) : Bool :=
  periodicallyReportsToOffice

def section165_3OtherPowerMayBeExercised (officeDelegatedPower : Bool) : Bool :=
  officeDelegatedPower

def section165_4SubstituteMayAct
    (presidentAbsentOrUnable substituteAnotherOfficeMember designatedByMinister : Bool) : Bool :=
  presidentAbsentOrUnable && substituteAnotherOfficeMember && designatedByMinister

def section165_5PresidentialEmploymentRequirements
    (fullTime governmentDeterminedCompensationBenefitsAndConditions : Bool) : Bool :=
  fullTime && governmentDeterminedCompensationBenefitsAndConditions

def section165_5OtherMembersMayBeRemunerated (governmentAuthorizedCaseConditionsAndExtent : Bool) :
    Bool :=
  governmentAuthorizedCaseConditionsAndExtent

/-- Expense rule for ordinary and committee members in sections 165.5, 165.8 and 165.13. -/
def officeExpenseReimbursementAvailable
    (reasonable expensesIncurredInExercisingFunctions governmentConditionsAndExtentSatisfied :
      Bool) : Bool :=
  reasonable && expensesIncurredInExercisingFunctions && governmentConditionsAndExtentSatisfied

def section165_6StaffAppointmentComplies (appointedUnderPublicServiceAct : Bool) : Bool :=
  appointedUnderPublicServiceAct

inductive OfficeProtectedActor where
  | office
  | officeMember
  | staffMember
  | committeeMember

def section165_7OfficialActProtection (_actor : OfficeProtectedActor)
    (officialAct goodFaith withinPowersAndFunctions : Bool) : Bool :=
  officialAct && goodFaith && withinPowersAndFunctions

def section165_8OfficeMayAdoptInternalBylaws : Bool := true

def section165_8OfficeBylawsCommitteeRuleAvailable
    (createsCommitteeOrDefinesPowersCompositionOrOperation : Bool) : Bool :=
  createsCommitteeOrDefinesPowersCompositionOrOperation

def section165_8CommitteeCompositionAllowed
    (hasNonOfficeMembers ministerAuthorizesOutsideMembership : Bool) : Bool :=
  !hasNonOfficeMembers || ministerAuthorizesOutsideMembership

/-- Committee remuneration rule in sections 165.8 and 165.13. -/
def officeCommitteeMemberRemunerationAllowed (governmentAuthorizedCaseConditionsAndExtent : Bool) :
    Bool :=
  governmentAuthorizedCaseConditionsAndExtent

inductive OfficeDocumentKind where
  | meetingMinutes (approvedByOffice : Bool)
  | documentOrCopyFromOfficeOrInItsRecords

def section165_9DocumentAuthentic (document : OfficeDocumentKind)
    (signedOrCertifiedByPresidentOrAuthorizedStaff : Bool) : Bool :=
  signedOrCertifiedByPresidentOrAuthorizedStaff &&
    match document with
    | .meetingMinutes approved => approved
    | .documentOrCopyFromOfficeOrInItsRecords => true

def section165_10AnnualActivitiesReportComplies
    (sentToMinister coversEndedFiscalYear withinFourCalendarMonthsOfYearEnd : Bool) : Bool :=
  sentToMinister && coversEndedFiscalYear && withinFourCalendarMonthsOfYearEnd

inductive StatutoryOfficeCommittee where
  | linguisticOfficialization
  | linguisticSituationMonitoring

def section165_11CommitteeAdviceInScope (_committee : StatutoryOfficeCommittee)
    (withinDesignatedField onRequestOrOwnInitiative : Bool) : Bool :=
  withinDesignatedField && onRequestOrOwnInitiative

def section165_12CommitteeCompositionComplies (_committee : StatutoryOfficeCommittee)
    (chairSelectedByGovernmentFromGovernmentAppointedOfficeMembers
      officeAppointedStaffSecretaryAndThreeOutsideMembers
      allFourAppointedTermsNoLongerThanFourYears : Bool)
    (specialistsInCommitteeRequiredField : Nat) : Bool :=
  chairSelectedByGovernmentFromGovernmentAppointedOfficeMembers &&
    officeAppointedStaffSecretaryAndThreeOutsideMembers &&
    allFourAppointedTermsNoLongerThanFourYears && decide (2 ≤ specialistsInCommitteeRequiredField)

def section165_12CommitteeMemberContinues (termExpired replacedOrReappointed : Bool) : Bool :=
  termExpired && !replacedOrReappointed

def section165_14CommitteeOperatingRuleComplies (ruleDeterminedByOfficeInternalBylaws : Bool) :
    Bool :=
  ruleDeterminedByOfficeInternalBylaws

end QuebecLaw.FrenchLanguage
