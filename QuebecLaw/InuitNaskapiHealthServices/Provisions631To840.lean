import Std.Internal.Rat

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions631To840

open Std.Internal (Rat)

/-- Independently verify the applicable statutory version and its territorial, institutional and temporal application. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 373. Regional public health director informs the population about general health and major health problems. -/
def regionalPopulationInformation (c : Context) (providedByRegionalPublicHealthDirector coversGeneralHealthAndMajorProblems : Prop) : Prop :=
  c.sectionApplies "373" ∧
    (providedByRegionalPublicHealthDirector ∧ coversGeneralHealthAndMajorProblems)

/-- Section 374. Agency may entrust additional mandates within the director’s responsibilities. -/
def additionalPublicHealthMandate (c : Context) (agencyEntrustsMandate withinDirectorResponsibilities : Prop) : Prop :=
  c.sectionApplies "374" ∧
    (agencyEntrustsMandate ∧ withinDirectorResponsibilities)

/-- Section 375. Notify national public health director without delay of an emergency or population health threat. -/
def immediateNationalPublicHealthNotice (c : Context) (emergency healthThreat notifiedNationalDirectorWithoutDelay : Prop) : Prop :=
  c.sectionApplies "375" ∧
    ((emergency ∨ healthThreat) ∧ notifiedNationalDirectorWithoutDelay)

/-- Section 375.0.1. National director may require a report on decisions or advice in the exercise of public health director functions. -/
def nationalPublicHealthReportRequest (c : Context) (requestedByNationalDirector concernsOfficialDecisionsOrAdvice : Prop) : Prop :=
  c.sectionApplies "375.0.1" ∧
    (requestedByNationalDirector ∧ concernsOfficialDecisionsOrAdvice)

/-- Section 376. Agency prepares regional staffing and human-resource development plans in keeping with ministerial orientations and policies. -/
def regionalHumanResourcesPlan (c : Context) (agencyPreparesStaffingAndDevelopmentPlans consistentWithMinisterialOrientationsAndPolicies : Prop) : Prop :=
  c.sectionApplies "376" ∧
    (agencyPreparesStaffingAndDevelopmentPlans ∧ consistentWithMinisterialOrientationsAndPolicies)

/-- Section 377. Regional medical staffing plan draws on the required portions of institution organization plans. -/
def regionalMedicalStaffingPlan (c : Context) (agencyPreparesPlan usesInstitutionPlanPortions : Prop) : Prop :=
  c.sectionApplies "377" ∧
    (agencyPreparesPlan ∧ usesInstitutionPlanPortions)

/-- Section 377.1. Coverage gate for RAMQ-remunerated physicians practising in private facilities in the region. -/
def regionalPrivatePhysicianAgreement (c : Context) (practisesInPrivateFacility inRegion ramqRemunerated : Prop) : Prop :=
  c.sectionApplies "377.1" ∧
    (practisesInPrivateFacility ∧ inRegion ∧ ramqRemunerated)

/-- Section 378. Agency approves institution plan portions after regional plan approval. -/
def localOrganizationPlanApproval (c : Context) (regionalPlanAlreadyApproved approvesSubmittedInstitutionPlanPortions : Prop) : Prop :=
  c.sectionApplies "378" ∧
    (regionalPlanAlreadyApproved ∧ approvesSubmittedInstitutionPlanPortions)

/-- Section 379. Exceptional circumstances and ministerial authorization required to depart from regional plan under this section. -/
def exceptionalRegionalPlanDeparture (c : Context) (exceptionalCircumstances ministerialAuthorization : Prop) : Prop :=
  c.sectionApplies "379" ∧
    (exceptionalCircumstances ∧ ministerialAuthorization)

/-- Section 380. Agency advises on remuneration and practice organization on ministerial request. -/
def ministerialRemunerationAdvice (c : Context) (ministerRequests adviceOnRemunerationOrPracticeOrganization : Prop) : Prop :=
  c.sectionApplies "380" ∧
    (ministerRequests ∧ adviceOnRemunerationOrPracticeOrganization)

/-- Section 381. Agency information requirement can arise during its functions or on ministerial request. -/
def regionalInformationRequest (c : Context) (performingAgencyFunction ministerialRequest : Prop) : Prop :=
  c.sectionApplies "381" ∧
    (performingAgencyFunction ∨ ministerialRequest)

/-- Section 382. Agency examines material resource requests that require its advice or authorization. -/
def materialResourcesRequestReview (c : Context) (institutionMaterialResourcesRequest mustSubmitForAdviceOrAuthorization : Prop) : Prop :=
  c.sectionApplies "382" ∧
    (institutionMaterialResourcesRequest ∧ mustSubmitForAdviceOrAuthorization)

/-- Section 384. Agency sets reporting procedure and intervals for covered institutions. -/
def regionalAccountabilityReportProcedure (c : Context) (reportsFromCoveredInstitution agencyPrescribesProcedureAndIntervals : Prop) : Prop :=
  c.sectionApplies "384" ∧
    (reportsFromCoveredInstitution ∧ agencyPrescribesProcedureAndIntervals)

/-- Section 385. Agency informs Minister of identified situations within specified portions of section 490. -/
def regionalDysfunctionMinisterialNotice (c : Context) (specifiedSection490Situation notifiedMinister : Prop) : Prop :=
  c.sectionApplies "385" ∧
    (specifiedSection490Situation ∧ notifiedMinister)

/-- Section 385.1. Minister sets objectives within management and accountability agreement. -/
def agencyManagementAgreementObjectives (c : Context) (agreementWithAgency objectivesDeterminedByMinister : Prop) : Prop :=
  c.sectionApplies "385.1" ∧
    (agreementWithAgency ∧ objectivesDeterminedByMinister)

/-- Section 385.2. Required management agreement content includes agency mission and strategic directions. -/
def managementAgreementMission (c : Context) (definesAgencyMission definesStrategicDirections : Prop) : Prop :=
  c.sectionApplies "385.2" ∧
    (definesAgencyMission ∧ definesStrategicDirections)

/-- Section 385.3. Management and accountability agreement is a public document. -/
def managementAgreementPublic (c : Context) (managementAndAccountabilityAgreement : Prop) : Prop :=
  c.sectionApplies "385.3" ∧
    (managementAndAccountabilityAgreement)

/-- Section 385.4. Agency executive ensures agency mission under its management agreement. -/
def chiefExecutiveManagementAgreementDuty (c : Context) (agreementInPlace executiveEnsuresAgencyMission : Prop) : Prop :=
  c.sectionApplies "385.4" ∧
    (agreementInPlace ∧ executiveEnsuresAgencyMission)

/-- Section 385.5. Minister may supervise achievement of objectives under the agency agreement. -/
def ministerialObjectivesSupervision (c : Context) (ministerPartyToManagementAgreement supervisionConcernsAchievementOfObjectives : Prop) : Prop :=
  c.sectionApplies "385.5" ∧
    (ministerPartyToManagementAgreement ∧ supervisionConcernsAchievementOfObjectives)

/-- Section 385.6. Failure to reach annual objectives or comply with agreement triggers statutory intervention provision. -/
def ministerialManagementFailureTrigger (c : Context) (annualObjectivesNotAchieved managementAgreementNotCompliedWith : Prop) : Prop :=
  c.sectionApplies "385.6" ∧
    (annualObjectivesNotAchieved ∨ managementAgreementNotCompliedWith)

/-- Section 385.7. Annual agency management report presents measured results relative to objectives. -/
def annualManagementResults (c : Context) (annualReport comparesResultsToObjectives : Prop) : Prop :=
  c.sectionApplies "385.7" ∧
    (annualReport ∧ comparesResultsToObjectives)

/-- Section 385.8. Annual management report replaces activity report if it includes all required activity information. -/
def managementReportSubstitution (c : Context) (managementReportContainsAllSection391Information : Prop) : Prop :=
  c.sectionApplies "385.8" ∧
    (managementReportContainsAllSection391Information)

/-- Section 385.9. Public Administration Act sections 8–29 do not apply to an agency. -/
def publicAdministrationExcludedRange (c : Context) (sectionNumber : Nat) : Prop :=
  c.sectionApplies "385.9" ∧
    (8 ≤ sectionNumber ∧ sectionNumber ≤ 29)

/-- Section 385.10. Agency publishes annual management report on its website. -/
def managementReportOnlinePublication (c : Context) (annualManagementReport publishedOnAgencyWebsite : Prop) : Prop :=
  c.sectionApplies "385.10" ∧
    (annualManagementReport ∧ publishedOnAgencyWebsite)

/-- Section 386. Agency fiscal year ends on March 31. -/
def agencyFiscalYearEnd (c : Context) (monthDay : Nat) : Prop :=
  c.sectionApplies "386" ∧
    (monthDay = 331)

/-- Section 387. Executive submits operating budget to board before its deadline. -/
def agencyBudgetSubmissionDeadline (c : Context) (executiveSubmitsOperatingBudgetToBoard : Prop) (filed boardDeadline : Nat) : Prop :=
  c.sectionApplies "387" ∧
    (executiveSubmitsOperatingBudgetToBoard ∧ filed < boardDeadline)

/-- Section 388. Minister informs every agency of next operating allocation before April 1. -/
def ministerialOperatingBudgetNotice (c : Context) (ministerInformsAgencyOfNextYearAllocation : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "388" ∧
    (ministerInformsAgencyOfNextYearAllocation ∧ monthDay < 401)

/-- Section 389. Uncommunicated allocation on April 1 triggers quarter-by-quarter renewal of one-quarter of prior budget. -/
def interimQuarterlyBudget (c : Context) (allocationNotCommunicatedByApril1 : Prop) (priorYearBudget renewedAmount : Rat) : Prop :=
  c.sectionApplies "389" ∧
    (allocationNotCommunicatedByApril1 ∧ renewedAmount = priorYearBudget / 4)

/-- Section 390. Applies sections 115 and first paragraph of 269.1 to agency with necessary modifications. -/
def agencyFiscalCrossReference (c : Context) (necessaryAdaptationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "390" ∧
    (necessaryAdaptationsMade ∧ (source = "115" ∨ source = "269.1(1)"))

/-- Section 391. Annual activity report for fiscal year ending March 31 due by September 30. -/
def agencyActivityReportDeadline (c : Context) (reportForYearEndingMarch31 submittedToMinister : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "391" ∧
    (reportForYearEndingMarch31 ∧ submittedToMinister ∧ monthDay ≤ 930)

/-- Section 392. Thirty-day tabling rule from receipt in session or from resumption when not in session. -/
def agencyReportTablingDeadline (c : Context) (assemblyInSessionAtReceipt : Bool) (receiptDate resumptionDate tableDate : Nat) : Prop :=
  c.sectionApplies "392" ∧
    (tableDate ≤ (if assemblyInSessionAtReceipt then receiptDate else resumptionDate) + 30)

/-- Section 394. Agency provides statements, statistics and other covered information on request as directed. -/
def agencyInformationToMinister (c : Context) (ministerRequests agencyCompliesWithMannerAndTime : Prop) : Prop :=
  c.sectionApplies "394" ∧
    (ministerRequests ∧ agencyCompliesWithMannerAndTime)

/-- Section 395. Selected agency reporting incorporates section 280 and sections 288–295 with modifications. -/
def agencyReportCrossReference (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "395" ∧
    (necessaryAdaptationsMade ∧ (source = 280 ∨ (288 ≤ source ∧ source ≤ 295)))

/-- Section 396. Agency can borrow in a recognized form with ministerial authorization and compliance with set conditions. -/
def agencyBorrowingAuthorization (c : Context) (loanFormRecognizedByLaw ministerialAuthorization compliesWithMinisterialConditions : Prop) : Prop :=
  c.sectionApplies "396" ∧
    (loanFormRecognizedByLaw ∧ ministerialAuthorization ∧ compliesWithMinisterialConditions)

/-- Section 397. Five independent board members appointed by the Minister. -/
def agencyBoardAppointments (c : Context) (ministerAppointsMembers : Prop) (independentMembers : Nat) : Prop :=
  c.sectionApplies "397" ∧
    (ministerAppointsMembers ∧ independentMembers = 5)

/-- Section 397.0.1. Board parity is presumed when the counts differ by at most one, excluding the president and executive director. -/
def agencyBoardParityPresumption (c : Context) (men women : Nat) : Prop :=
  c.sectionApplies "397.0.1" ∧
    (men ≤ women + 1 ∧ women ≤ men + 1)

/-- Section 397.0.2. Sections 131, 132.3 and 133 apply to agency board with modifications. -/
def agencyBoardAdaptedSections (c : Context) (necessaryAdaptationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "397.0.2" ∧
    (necessaryAdaptationsMade ∧ (source = "131" ∨ source = "132.3" ∨ source = "133"))

/-- Section 397.2. Ordinary appointment list contains at least four names, subject to inability exception. -/
def agencyAppointmentListMinimum (c : Context) (names : Nat) : Prop :=
  c.sectionApplies "397.2" ∧
    (4 ≤ names)

/-- Section 397.3. Minister considers geographic representation when appointing agency board. -/
def agencyAppointmentTerritorialRepresentation (c : Context) (ministerConsidersRepresentationOfTerritorialParts : Prop) : Prop :=
  c.sectionApplies "397.3" ∧
    (ministerConsidersRepresentationOfTerritorialParts)

/-- Section 398.1. Section 150 applies with adaptations to agency board members. -/
def agencyBoardSection150 (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "398.1" ∧
    (necessaryAdaptationsMade ∧ source = 150)

/-- Section 398.2. Membership ceases on loss of eligibility for appointment. -/
def agencyBoardLossOfEligibility (c : Context) (noLongerQualifiesForAppointment : Prop) : Prop :=
  c.sectionApplies "398.2" ∧
    (noLongerQualifiesForAppointment)

/-- Section 399. Five-year appointment cap for executive and four-year cap for others. -/
def agencyBoardTermCap (c : Context) (executive : Bool) (termYears : Nat) : Prop :=
  c.sectionApplies "399" ∧
    (termYears ≤ (if executive then 5 else 4))

/-- Section 400. Listed sections apply to agency board with necessary modifications. -/
def agencyBoardDutiesAdaptation (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "400" ∧
    (necessaryAdaptationsMade ∧ (source = 153 ∨ source = 154 ∨ source = 155 ∨ source = 165))

/-- Section 401. Vacancies other than executive filled for unexpired portion of term. -/
def agencyNonexecutiveVacancy (c : Context) (positionOtherThanExecutive filledOnlyForRemainder : Prop) : Prop :=
  c.sectionApplies "401" ∧
    (positionOtherThanExecutive ∧ filledOnlyForRemainder)

/-- Section 402. Board annually elects vice-chair and secretary from its members. -/
def agencyBoardAnnualOfficerElection (c : Context) (annualElection viceChairAndSecretaryFromMembers : Prop) : Prop :=
  c.sectionApplies "402" ∧
    (annualElection ∧ viceChairAndSecretaryFromMembers)

/-- Section 403. Executive and specified members are ineligible to be chair. -/
def agencyBoardChairEligibility (c : Context) (presidentAndExecutiveDirector listedUnder397_2Through6 : Prop) : Prop :=
  c.sectionApplies "403" ∧
    (¬ presidentAndExecutiveDirector ∧ ¬ listedUnder397_2Through6)

/-- Section 404. Section 158 applies with adaptations to board chair. -/
def agencyBoardChairCrossReference (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "404" ∧
    (necessaryAdaptationsMade ∧ source = 158)

/-- Section 405.1. Board follows province-wide orientations while fostering networking. -/
def agencyBoardProvinceOrientation (c : Context) (followsProvinceWideOrientations fostersNetworking : Prop) : Prop :=
  c.sectionApplies "405.1" ∧
    (followsProvinceWideOrientations ∧ fostersNetworking)

/-- Section 406. Board members act within powers and with care, prudence, diligence and competence. -/
def agencyBoardDiligence (c : Context) (withinConferredPowers prudentDiligentCompetent : Prop) : Prop :=
  c.sectionApplies "406" ∧
    (withinConferredPowers ∧ prudentDiligentCompetent)

/-- Section 407. First incorporated agency section is section 175, applied with adaptations. -/
def agencySection175Adaptation (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "407" ∧
    (necessaryAdaptationsMade ∧ source = 175)

/-- Section 408. Agency board meets at least six times each year. -/
def agencyAnnualMeetingsMinimum (c : Context) (meetings : Nat) : Prop :=
  c.sectionApplies "408" ∧
    (6 ≤ meetings)

/-- Section 409. Listed sections apply with modifications to board meetings. -/
def agencyBoardMeetingAdaptations (c : Context) (necessaryAdaptationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "409" ∧
    (necessaryAdaptationsMade ∧ (source = "161" ∨ source = "161.1" ∨ source = "162" ∨ source = "164"))

/-- Section 410. Board decides by majority of votes cast, with chair casting vote in a tie. -/
def agencyBoardDecisionMajority (c : Context) (inFavour cast : Nat) (chairCastingVoteInFavour : Prop) : Prop :=
  c.sectionApplies "410" ∧
    ((inFavour ≤ cast) ∧ (cast < 2 * inFavour ∨ (2 * inFavour = cast ∧ 0 < cast ∧ chairCastingVoteInFavour)))

/-- Section 412. Board may establish needed committees by bylaw. -/
def agencyBoardCommitteeBylaw (c : Context) (committeeNecessaryForObjects establishedByBylaw : Prop) : Prop :=
  c.sectionApplies "412" ∧
    (committeeNecessaryForObjects ∧ establishedByBylaw)

/-- Section 412.1. Agency board must create watchdog committee to improve service quality in keeping with rights. -/
def agencyWatchdogDuty (c : Context) (boardCreatesWatchdogCommittee : Prop) : Prop :=
  c.sectionApplies "412.1" ∧
    (boardCreatesWatchdogCommittee)

/-- Section 412.2. Watchdog committee includes executive, regional commissioner and three others. -/
def agencyWatchdogComposition (c : Context) (includesExecutive includesRegionalCommissioner : Prop) (additionalMembers : Nat) : Prop :=
  c.sectionApplies "412.2" ∧
    (includesExecutive ∧ includesRegionalCommissioner ∧ additionalMembers = 3)

/-- Section 412.3. Watchdog ensures agency meets service quality and enforcement responsibilities. -/
def agencyWatchdogOversight (c : Context) (overseesAgencyQualityAndEnforcementResponsibilities : Prop) : Prop :=
  c.sectionApplies "412.3" ∧
    (overseesAgencyQualityAndEnforcementResponsibilities)

/-- Section 413. Sections 166, 168 and 169 apply with modifications to agency documents and records. -/
def agencyDocumentCrossReferences (c : Context) (necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "413" ∧
    (necessaryAdaptationsMade ∧ (source = 166 ∨ source = 168 ∨ source = 169))

/-- Section 413.1. Executive administers and directs agency within bylaws. -/
def agencyExecutiveDirection (c : Context) (executiveAdministersAndDirectsAgency actsWithinBylaws : Prop) : Prop :=
  c.sectionApplies "413.1" ∧
    (executiveAdministersAndDirectsAgency ∧ actsWithinBylaws)

/-- Section 413.1.1. Agency assistance for listed institutional difficulties is governed by agreement specifying nature, duration and expected results. -/
def institutionAssistanceAgreement (c : Context) (specifiedInstitutionalDifficulty stipulatedNatureDurationResults : Prop) : Prop :=
  c.sectionApplies "413.1.1" ∧
    (specifiedInstitutionalDifficulty ∧ stipulatedNatureDurationResults)

/-- Section 413.1.2. Agency may appoint up to two nonvoting observers in case of serious difficulty. -/
def nonvotingInstitutionObservers (c : Context) (seriousInstitutionalDifficulty observersNotEntitledToVote : Prop) (observers : Nat) : Prop :=
  c.sectionApplies "413.1.2" ∧
    (seriousInstitutionalDifficulty ∧ observersNotEntitledToVote ∧ observers ≤ 2)

/-- Section 417.1. Regional general medicine department includes RAMQ-remunerated general practitioners practising locally, including in private facilities. -/
def regionalFamilyMedicineMembership (c : Context) (generalPractitioner remuneratedByRAMQ practisesInRegion : Prop) : Prop :=
  c.sectionApplies "417.1" ∧
    (generalPractitioner ∧ remuneratedByRAMQ ∧ practisesInRegion)

/-- Section 417.2. Department recommends on the general-practitioner part of regional staffing plans. -/
def generalMedicineStaffingRecommendations (c : Context) (departmentMakesRecommendations onRegionalGeneralPractitionerStaffing : Prop) : Prop :=
  c.sectionApplies "417.2" ∧
    (departmentMakesRecommendations ∧ onRegionalGeneralPractitionerStaffing)

/-- Section 417.3. Supervisory committee includes three elected and two to nine co-opted physicians. -/
def generalMedicineSupervisoryPhysicians (c : Context) (elected coopted : Nat) : Prop :=
  c.sectionApplies "417.3" ∧
    (elected = 3 ∧ 2 ≤ coopted ∧ coopted ≤ 9)

/-- Section 417.4. Department physicians present at called meeting adopt bylaw governing supervisory composition, election, appointment and terms. -/
def generalMedicineSupervisoryBylaw (c : Context) (adoptedByPhysicianMembersPresentAtCalledGeneralMeeting determinesCompositionElectionAppointmentTerms : Prop) : Prop :=
  c.sectionApplies "417.4" ∧
    (adoptedByPhysicianMembersPresentAtCalledGeneralMeeting ∧ determinesCompositionElectionAppointmentTerms)

/-- Section 417.5. Committee appoints department head from authorized members with agency board approval. -/
def generalMedicineDepartmentHeadAppointment (c : Context) (appointedBySupervisoryCommittee candidateFromAuthorizedCommitteeMembers boardApproves : Prop) : Prop :=
  c.sectionApplies "417.5" ∧
    (appointedBySupervisoryCommittee ∧ candidateFromAuthorizedCommitteeMembers ∧ boardApproves)

/-- Section 417.6. General medicine supervisory committee may adopt internal management bylaws. -/
def generalMedicineInternalBylaws (c : Context) (bylawBySupervisoryCommittee internalManagement : Prop) : Prop :=
  c.sectionApplies "417.6" ∧
    (bylawBySupervisoryCommittee ∧ internalManagement)

/-- Section 417.7. Four required pharmacist groups represented on regional committee. -/
def pharmaceuticalCommitteeRepresentation (c : Context) (includesOwners includesCommunityPharmacists includesClinicalPharmacyHeads includesInstitutionCentrePharmacists : Prop) : Prop :=
  c.sectionApplies "417.7" ∧
    (includesOwners ∧ includesCommunityPharmacists ∧ includesClinicalPharmacyHeads ∧ includesInstitutionCentrePharmacists)

/-- Section 417.8. Pharmaceutical committee recommends on service organization and staffing under executive authority. -/
def regionalPharmaceuticalRecommendations (c : Context) (underExecutiveAuthority recommendsOrganizationAndStaffing : Prop) : Prop :=
  c.sectionApplies "417.8" ∧
    (underExecutiveAuthority ∧ recommendsOrganizationAndStaffing)

/-- Section 417.9. Agency bylaw governs appointments, terms and internal management. -/
def regionalPharmaceuticalBylaw (c : Context) (agencyBylaw governsAppointmentTenureAndInternalManagement : Prop) : Prop :=
  c.sectionApplies "417.9" ∧
    (agencyBylaw ∧ governsAppointmentTenureAndInternalManagement)

/-- Section 417.10. Ordinary panel membership for local institutional specialist department heads. -/
def specialistPanelMembership (c : Context) (medicalSpecialist departmentHead atInstitutionInAgencyTerritory : Prop) : Prop :=
  c.sectionApplies "417.10" ∧
    (medicalSpecialist ∧ departmentHead ∧ atInstitutionInAgencyTerritory)

/-- Section 417.11. Specialist department heads recommend on regional specialist staffing under executive authority. -/
def specialistPanelStaffingRecommendations (c : Context) (underExecutiveAuthority recommendsRegionalSpecialistStaffing : Prop) : Prop :=
  c.sectionApplies "417.11" ∧
    (underExecutiveAuthority ∧ recommendsRegionalSpecialistStaffing)

/-- Section 417.12. Specialist panel supervisory committee includes three elected and five to seven appointed members. -/
def specialistSupervisoryCommitteeMembers (c : Context) (elected appointed : Nat) : Prop :=
  c.sectionApplies "417.12" ∧
    (elected = 3 ∧ 5 ≤ appointed ∧ appointed ≤ 7)

/-- Section 417.13. Internal medicine is one mandatory represented field. -/
def specialistCommitteeInternalMedicine (c : Context) (internalMedicineRepresented : Prop) : Prop :=
  c.sectionApplies "417.13" ∧
    (internalMedicineRepresented)

/-- Section 417.14. Specialist panel chair chosen from elected members by committee and approved by agency board. -/
def specialistPanelChair (c : Context) (chosenFromElectedMembers bySupervisoryCommittee agencyBoardApproves : Prop) : Prop :=
  c.sectionApplies "417.14" ∧
    (chosenFromElectedMembers ∧ bySupervisoryCommittee ∧ agencyBoardApproves)

/-- Section 417.15. Department heads make election, appointment and tenure bylaw at a called general meeting. -/
def specialistPanelElectionBylaw (c : Context) (madeByDepartmentHeadsAtCalledMeeting governsElectionAppointmentsAndTerms : Prop) : Prop :=
  c.sectionApplies "417.15" ∧
    (madeByDepartmentHeadsAtCalledMeeting ∧ governsElectionAppointmentsAndTerms)

/-- Section 417.16. Specialized panel supervisory committee may adopt internal management bylaws. -/
def specialistPanelInternalBylaw (c : Context) (madeBySupervisoryCommittee concernsInternalManagement : Prop) : Prop :=
  c.sectionApplies "417.16" ∧
    (madeBySupervisoryCommittee ∧ concernsInternalManagement)

/-- Section 431.1. Ministerial functions take available resources and recognized system standards into account. -/
def ministerialSystemStandards (c : Context) (recognizedAccessibilityIntegrationQualityEffectivenessEfficiency availableResourcesTakenIntoAccount : Prop) : Prop :=
  c.sectionApplies "431.1" ∧
    (recognizedAccessibilityIntegrationQualityEffectivenessEfficiency ∧ availableResourcesTakenIntoAccount)

/-- Section 431.2. Consultation, unreasonable or impending waiting time, and Government consent gate alternative access measures. -/
def alternativeSpecializedAccess (c : Context) (appropriateConsultations waitingUnreasonableOrImminent governmentConsent : Prop) : Prop :=
  c.sectionApplies "431.2" ∧
    (appropriateConsultations ∧ waitingUnreasonableOrImminent ∧ governmentConsent)

/-- Section 432. Minister may make agreement with representative body with Treasury Board approval. -/
def ministerialRepresentativeAgreement (c : Context) (representativeBody treasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "432" ∧
    (representativeBody ∧ treasuryBoardApproval)

/-- Section 432.1. Midwifery service agreement with representative body and Treasury Board approval. -/
def midwifeAgreementAuthority (c : Context) (agreementFor259_2AndFollowing withRepresentativeBody treasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "432.1" ∧
    (agreementFor259_2AndFollowing ∧ withRepresentativeBody ∧ treasuryBoardApproval)

/-- Section 432.2. Midwifery agreement continues past expiry until replacement takes effect. -/
def midwifeAgreementPostExpiry (c : Context) (agreementUnder432_1 expired replacementNotInForce : Prop) : Prop :=
  c.sectionApplies "432.2" ∧
    (agreementUnder432_1 ∧ expired ∧ replacementNotInForce)

/-- Section 432.3. Section 432.1 agreement binds midwives practising under covered service contracts. -/
def midwifeAgreementBinding (c : Context) (midwifePractisesUnderCoveredServiceContract : Prop) : Prop :=
  c.sectionApplies "432.3" ∧
    (midwifePractisesUnderCoveredServiceContract)

/-- Section 433.1. Minister may establish committee to advise on services to persons from ethnocultural communities. -/
def ethnoculturalServicesCommittee (c : Context) (ministerEstablishesCommittee advisesOnServicesToEthnoculturalPersons : Prop) : Prop :=
  c.sectionApplies "433.1" ∧
    (ministerEstablishesCommittee ∧ advisesOnServicesToEthnoculturalPersons)

/-- Section 433.2. Board members and executives are among those entitled to ongoing adapted training. -/
def boardExecutiveTraining (c : Context) (boardMember executive : Prop) : Prop :=
  c.sectionApplies "433.2" ∧
    (boardMember ∨ executive)

/-- Section 433.3. Ministerial authorization for draft bylaws within statutory scope. -/
def draftBylawAuthorization (c : Context) (coveredDraftBylaw ministerialAuthorization : Prop) : Prop :=
  c.sectionApplies "433.3" ∧
    (coveredDraftBylaw ∧ ministerialAuthorization)

/-- Section 434. Minister publishes notice of intent to propose an experimental project 45 days later and accepts observations in the interim. -/
def experimentalProjectNoticeInterval (c : Context) (noticePublished observationsAllowedInInterim : Prop) (daysUntilProposal : Nat) : Prop :=
  c.sectionApplies "434" ∧
    (noticePublished ∧ observationsAllowedInInterim ∧ daysUntilProposal = 45)

/-- Section 434.1. Exceptional intervention requires quality concerns and obtaining the Collège des médecins opinion. -/
def exceptionalQualityIntervention (c : Context) (exceptionalCircumstances qualityOfCareDepends obtainedCollegeOpinion : Prop) : Prop :=
  c.sectionApplies "434.1" ∧
    (exceptionalCircumstances ∧ qualityOfCareDepends ∧ obtainedCollegeOpinion)

/-- Section 437. Covered centre activities and specialized medical centre operation require ministerial permit. -/
def coveredCentrePermit (c : Context) (coveredCentreOperation holdsMinisterialPermit : Prop) : Prop :=
  c.sectionApplies "437" ∧
    (coveredCentreOperation ∧ holdsMinisterialPermit)

/-- Section 438. Operating under a protected facility designation requires compliance with statutory title rules. -/
def protectedFacilityNameGate (c : Context) (usesStatutorilyProtectedFacilityName verifiedRightToUse : Prop) : Prop :=
  c.sectionApplies "438" ∧
    (usesStatutorilyProtectedFacilityName ∧ verifiedRightToUse)

/-- Section 439. Different facility and institution names permitted in principle. -/
def distinctFacilityName (c : Context) (facilityNameDiffersFromInstitutionName : Prop) : Prop :=
  c.sectionApplies "439" ∧
    (facilityNameDiffersFromInstitutionName)

/-- Section 440. Institution permit identifies mission of each centre operated. -/
def permitContentsMission (c : Context) (identifiesMissionOfEachOperatedCentre : Prop) : Prop :=
  c.sectionApplies "440" ∧
    (identifiesMissionOfEachOperatedCentre)

/-- Section 441. Permit application to agency on ministerial form. -/
def permitApplicationFormAndRecipient (c : Context) (sentToAgency usesMinisterialForm : Prop) : Prop :=
  c.sectionApplies "441" ∧
    (sentToAgency ∧ usesMinisterialForm)

/-- Section 442. Specialized medical centre permit issued or renewed for five years. -/
def specializedMedicalPermitTerm (c : Context) (specializedMedicalCentrePermit : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "442" ∧
    (specializedMedicalCentrePermit ∧ termYears = 5)

/-- Section 442.1. Agency consultation and opportunity for holder to comment before discretionary permit modification. -/
def ministerialPermitModificationProcedure (c : Context) (consultedAgency holderGivenOpportunityToPresentViews : Prop) : Prop :=
  c.sectionApplies "442.1" ∧
    (consultedAgency ∧ holderGivenOpportunityToPresentViews)

/-- Section 444. Permit holder conducts activities within permit scope. -/
def permitScopeCompliance (c : Context) (coveredActivity withinScopeOfPermit : Prop) : Prop :=
  c.sectionApplies "444" ∧
    (coveredActivity ∧ withinScopeOfPermit)

/-- Section 444.1. Institution permit holder provides statement on ministerial form every two years. -/
def biennialInstitutionPermitStatement (c : Context) (institutionPermit statementOnPrescribedForm : Prop) (intervalYears : Nat) : Prop :=
  c.sectionApplies "444.1" ∧
    (institutionPermit ∧ statementOnPrescribedForm ∧ intervalYears = 2)

/-- Section 445. Permit transfer needs written ministerial authorization. -/
def permitTransferAuthorization (c : Context) (ministerialAuthorizationInWriting : Prop) : Prop :=
  c.sectionApplies "445" ∧
    (ministerialAuthorizationInWriting)

/-- Section 446. Conviction under the Act supplies one ground for institution permit suspension or cancellation. -/
def institutionPermitSanctionGround (c : Context) (institutionPermit holderConvictedUnderAct : Prop) : Prop :=
  c.sectionApplies "446" ∧
    (institutionPermit ∧ holderConvictedUnderAct)

/-- Section 446.1. Listed grounds gate suspension, revocation or refusal to renew a specialized centre permit. -/
def specializedMedicalCentrePermitSanction (c : Context) (specializedMedicalCentreOperator meetsListedGround : Prop) : Prop :=
  c.sectionApplies "446.1" ∧
    (specializedMedicalCentreOperator ∧ meetsListedGround)

/-- Section 447. For specified grounds, Minister may order remedial action by a deadline instead of immediate permit sanction. -/
def remedialOrderAlternative (c : Context) (relevant446Or446_1Ground remediationDeadlineSetByMinister : Prop) : Prop :=
  c.sectionApplies "447" ∧
    (relevant446Or446_1Ground ∧ remediationDeadlineSetByMinister)

/-- Section 448. Reasonable grounds of contravention allow acceptance of voluntary undertaking. -/
def voluntaryUndertakingTrigger (c : Context) (reasonableGroundsPermitHolderContraveningActOrRegulations : Prop) : Prop :=
  c.sectionApplies "448" ∧
    (reasonableGroundsPermitHolderContraveningActOrRegulations)

/-- Section 449. Prior written notice and at least ten days to present observations before adverse permit decision. -/
def permitPredecisionObservations (c : Context) (priorWrittenNoticeUnderJ3 : Prop) (daysAllowed : Nat) : Prop :=
  c.sectionApplies "449" ∧
    (priorWrittenNoticeUnderJ3 ∧ 10 ≤ daysAllowed)

/-- Section 450. Adverse permit decision contestable before Administrative Tribunal within 60 days of notice. -/
def adversePermitReviewDeadline (c : Context) (suspensionCancellationOrNonrenewal : Prop) (daysFromNotification : Nat) : Prop :=
  c.sectionApplies "450" ∧
    (suspensionCancellationOrNonrenewal ∧ daysFromNotification ≤ 60)

/-- Section 451.1. Public-interest opinion gates ministerial withdrawal initiative. -/
def publicInterestPermitWithdrawal (c : Context) (ministerConsidersPublicInterestWarrantsWithdrawal : Prop) : Prop :=
  c.sectionApplies "451.1" ∧
    (ministerConsidersPublicInterestWarrantsWithdrawal)

/-- Section 451.2. Institution submits plan within thirty days of receipt of withdrawal decision. -/
def withdrawalPlanSubmission (c : Context) (receivedWithdrawalDecision planSubmittedToMinister : Prop) (daysAfterReceipt : Nat) : Prop :=
  c.sectionApplies "451.2" ∧
    (receivedWithdrawalDecision ∧ planSubmittedToMinister ∧ daysAfterReceipt ≤ 30)

/-- Section 451.3. Institution provides withdrawal-plan information requested within ministerial deadline. -/
def withdrawalPlanInformation (c : Context) (ministerRequests necessaryInformationSubmittedWithinFixedTime : Prop) : Prop :=
  c.sectionApplies "451.3" ∧
    (ministerRequests ∧ necessaryInformationSubmittedWithinFixedTime)

/-- Section 451.4. Institution reports on implementation at ministerial request. -/
def withdrawalPlanImplementationReport (c : Context) (ministerRequests reportOnImplementationSent : Prop) : Prop :=
  c.sectionApplies "451.4" ∧
    (ministerRequests ∧ reportOnImplementationSent)

/-- Section 451.5. Failure to submit or carry out withdrawal plan triggers substitution provision. -/
def withdrawalPlanNoncompliance (c : Context) (planNotSubmitted approvedPlanNotCarriedOut : Prop) : Prop :=
  c.sectionApplies "451.5" ∧
    (planNotSubmitted ∨ approvedPlanNotCarriedOut)

/-- Section 451.6. When plan implementation verified Minister publishes Gazette withdrawal date notice. -/
def gazetteWithdrawalNotice (c : Context) (ministerSatisfiedPlanImplemented gazetteNoticeGivesWithdrawalDate : Prop) : Prop :=
  c.sectionApplies "451.6" ∧
    (ministerSatisfiedPlanImplemented ∧ gazetteNoticeGivesWithdrawalDate)

/-- Section 451.7. Withdrawal notice for public institution triggers liquidation. -/
def publicInstitutionLiquidationGate (c : Context) (noticeUnder451_6 concernsPublicInstitution : Prop) : Prop :=
  c.sectionApplies "451.7" ∧
    (noticeUnder451_6 ∧ concernsPublicInstitution)

/-- Section 451.8. Minister fixes liquidator pay and specifies whether security required. -/
def liquidatorCompensationAndSecurity (c : Context) (ministerFixesPay specifiesWhetherSecurityNeeded : Prop) : Prop :=
  c.sectionApplies "451.8" ∧
    (ministerFixesPay ∧ specifiesWhetherSecurityNeeded)

/-- Section 451.9. Minister fills vacancy in liquidator office. -/
def liquidatorReplacement (c : Context) (vacancyInLiquidatorOffice ministerAppointsReplacement : Prop) : Prop :=
  c.sectionApplies "451.9" ∧
    (vacancyInLiquidatorOffice ∧ ministerAppointsReplacement)

/-- Section 451.10. Property proceedings suspended upon notice publication subject to recognized judicial exception. -/
def institutionProceedingSuspension (c : Context) (noticePublished propertyProceeding courtAuthorizesException : Prop) : Prop :=
  c.sectionApplies "451.10" ∧
    (noticePublished ∧ propertyProceeding ∧ ¬ courtAuthorizesException)

/-- Section 451.11. Liquidator holds property and exercises full administration as administrator of property of others. -/
def liquidatorPropertyAdministration (c : Context) (liquidatorSeisedOfProperty actsWithFullAdministration : Prop) : Prop :=
  c.sectionApplies "451.11" ∧
    (liquidatorSeisedOfProperty ∧ actsWithFullAdministration)

/-- Section 451.12. Liquidator pays debts and liquidation costs and expenses before subsequent distribution. -/
def liquidationPriorityBeforeDistribution (c : Context) (debtsPaid liquidationCostsAndExpensesPaid : Prop) : Prop :=
  c.sectionApplies "451.12" ∧
    (debtsPaid ∧ liquidationCostsAndExpensesPaid)

/-- Section 451.13. Liquidator sends Minister activity summary every three months. -/
def liquidatorPeriodicReport (c : Context) (summarySentToMinister : Prop) (intervalMonths : Nat) : Prop :=
  c.sectionApplies "451.13" ∧
    (summarySentToMinister ∧ intervalMonths = 3)

/-- Section 451.14. Liquidator promptly files general statement once liquidation completed. -/
def liquidationClosingStatement (c : Context) (liquidationCompleted generalStatementFiledPromptly : Prop) : Prop :=
  c.sectionApplies "451.14" ∧
    (liquidationCompleted ∧ generalStatementFiledPromptly)

/-- Section 451.15. Minister retains books and registers for five years after liquidation closure. -/
def liquidationRecordRetention (c : Context) (ministerRetainsBooksAndRegisters : Prop) (yearsAfterClosure : Nat) : Prop :=
  c.sectionApplies "451.15" ∧
    (ministerRetainsBooksAndRegisters ∧ yearsAfterClosure = 5)

/-- Section 451.16. Special rule triggered for private institution under agreement with the required appointment. -/
def privateAgreementWithdrawalNoticeGate (c : Context) (noticeUnder451_6 privateInstitutionUnderAgreement requiredAppointmentMade : Prop) : Prop :=
  c.sectionApplies "451.16" ∧
    (noticeUnder451_6 ∧ privateInstitutionUnderAgreement ∧ requiredAppointmentMade)

/-- Section 451.17. Private legal person’s enabling provisions become inoperative upon notice pending replacement or repeal. -/
def privateConstitutingInstrumentInoperative (c : Context) (withdrawalNoticePublished clauseEmpoweredConcernedActivities replacedOrRepealed : Prop) : Prop :=
  c.sectionApplies "451.17" ∧
    (withdrawalNoticePublished ∧ clauseEmpoweredConcernedActivities ∧ ¬ replacedOrRepealed)

/-- Section 452. Ministerial decision on unlicensed facility requires agency consultation and prior notice of reasons. -/
def unlicensedFacilityDecisionGate (c : Context) (activitiesRequirePermit noPermit agencyConsulted reasonedDecisionNotified : Prop) : Prop :=
  c.sectionApplies "452" ∧
    (activitiesRequirePermit ∧ noPermit ∧ agencyConsulted ∧ reasonedDecisionNotified)

/-- Section 453. Uncontested section 452 decision may be implemented with Tribunal authorization after ten-day no-proceeding period. -/
def uncontestedFacilityDecisionAuthority (c : Context) (tribunalAuthorization noProceedingBroughtWithinTenDays : Prop) : Prop :=
  c.sectionApplies "453" ∧
    (tribunalAuthorization ∧ noProceedingBroughtWithinTenDays)

/-- Section 453.1. Minister may delegate this division’s powers to agencies. -/
def permitDivisionDelegation (c : Context) (powersWithinDivision delegatedByMinisterToAgency : Prop) : Prop :=
  c.sectionApplies "453.1" ∧
    (powersWithinDivision ∧ delegatedByMinisterToAgency)

/-- Section 453.2. Minister may define cases and conditions of remote provision by regulation. -/
def remoteServicesRegulatoryPower (c : Context) (regulationByMinister specifiesCasesAndConditions : Prop) : Prop :=
  c.sectionApplies "453.2" ∧
    (regulationByMinister ∧ specifiesCasesAndConditions)

/-- Section 454. Agency may grant allowance to facilitate services for people with decreasing autonomy. -/
def decreasingAutonomyServiceAllowance (c : Context) (purposeFacilitatesServicesForDecreasingAutonomy agencyGrant : Prop) : Prop :=
  c.sectionApplies "454" ∧
    (purposeFacilitatesServicesForDecreasingAutonomy ∧ agencyGrant)

/-- Section 455. Only a chapter-accredited person is eligible for section 454 allowance. -/
def accreditationRequiredForAllowance (c : Context) (accreditedUnderChapter : Prop) : Prop :=
  c.sectionApplies "455" ∧
    (accreditedUnderChapter)

/-- Section 456. Accreditation eligibility requires ministerial criteria and the supplied form. -/
def accreditationEligibility (c : Context) (ministerialRequirementsMet appliedOnProvidedForm : Prop) : Prop :=
  c.sectionApplies "456" ∧
    (ministerialRequirementsMet ∧ appliedOnProvidedForm)

/-- Section 457. Accreditation applications filed with agency and sent on after agency approval. -/
def accreditationApplicationRoute (c : Context) (filedWithAgency forwardedAfterAgencyApproval : Prop) : Prop :=
  c.sectionApplies "457" ∧
    (filedWithAgency ∧ forwardedAfterAgencyApproval)

/-- Section 458. Ordinary continuation depends on statutory compliance and meeting ministerial requirements. -/
def accreditationContinuation (c : Context) (compliesWithAct meetsMinisterialRequirements : Prop) : Prop :=
  c.sectionApplies "458" ∧
    (compliesWithAct ∧ meetsMinisterialRequirements)

/-- Section 459. Covered accreditation changes require prior written notice to agency and Minister. -/
def accreditationPriorNotice (c : Context) (coveredChange writtenNoticeToAgencyAndMinister givenInAdvance : Prop) : Prop :=
  c.sectionApplies "459" ∧
    (coveredChange ∧ writtenNoticeToAgencyAndMinister ∧ givenInAdvance)

/-- Section 460. Minister may cancel accreditation on holder request. -/
def accreditationCancellationRequest (c : Context) (accreditedPersonRequestsCancellation : Prop) : Prop :=
  c.sectionApplies "460" ∧
    (accreditedPersonRequestsCancellation)

/-- Section 461. Minister provides written notice and reasons to suspended or revoked accreditation holder. -/
def accreditationReasonedWrittenDecision (c : Context) (suspendedOrRevoked noticeInWriting givesReasons : Prop) : Prop :=
  c.sectionApplies "461" ∧
    (suspendedOrRevoked ∧ noticeInWriting ∧ givesReasons)

/-- Section 462. Protected accreditation terms require applicable accreditation. -/
def accreditedDesignationRestriction (c : Context) (usesProtectedAccreditedTitle hasApplicableAccreditation : Prop) : Prop :=
  c.sectionApplies "462" ∧
    (usesProtectedAccreditedTitle ∧ hasApplicableAccreditation)

/-- Section 463. Minister ensures equitable regional allocation of necessary funding. -/
def equitableSystemFundingAllocation (c : Context) (necessaryFundingAllocatedEquitablyAcrossRegions : Prop) : Prop :=
  c.sectionApplies "463" ∧
    (necessaryFundingAllocatedEquitablyAcrossRegions)

/-- Section 464. Annual operating and capital rules follow agency consultation. -/
def annualBudgetaryRulesConsultation (c : Context) (agencyConsultation ministerSetsAnnualOperatingAndCapitalRules : Prop) : Prop :=
  c.sectionApplies "464" ∧
    (agencyConsultation ∧ ministerSetsAnnualOperatingAndCapitalRules)

/-- Section 465. Minister annually fixes special agency budgetary rules. -/
def annualAgencyBudgetaryRules (c : Context) (ministerSetsSpecialAgencyRulesEveryYear : Prop) : Prop :=
  c.sectionApplies "465" ∧
    (ministerSetsSpecialAgencyRulesEveryYear)

/-- Section 466. Budget rules may tie grant of a subsidy to general standards. -/
def subsidyGeneralStandards (c : Context) (subsidyCriteriaIn464Or465Rules usesGeneralStandards : Prop) : Prop :=
  c.sectionApplies "466" ∧
    (subsidyCriteriaIn464Or465Rules ∧ usesGeneralStandards)

/-- Section 467. Budget rules may govern collected revenue or demanded financial contributions. -/
def budgetRulesRevenueContributions (c : Context) (rulesAddressCollectedRevenue rulesAddressRequiredContribution : Prop) : Prop :=
  c.sectionApplies "467" ∧
    (rulesAddressCollectedRevenue ∨ rulesAddressRequiredContribution)

/-- Section 468. Minister may grant agency or public-institution subsidy on prescribed conditions. -/
def publicInstitutionOrAgencySubsidy (c : Context) (agency publicInstitution meetsMinisterialConditions : Prop) : Prop :=
  c.sectionApplies "468" ∧
    ((agency ∨ publicInstitution) ∧ meetsMinisterialConditions)

/-- Section 469. Minister may entrust qualifying principal repayment funds to Minister of Finance. -/
def loanRepaymentManagement (c : Context) (principalRepaymentFunds entrustedToFinanceMinister : Prop) : Prop :=
  c.sectionApplies "469" ∧
    (principalRepaymentFunds ∧ entrustedToFinanceMinister)

/-- Section 470. Ministerial withholding or cancellation power applies to covered recipient and statutory grounds. -/
def subsidyWithholdingScope (c : Context) (coveredRecipient lawfulSubsidyWithholdingGround : Prop) : Prop :=
  c.sectionApplies "470" ∧
    (coveredRecipient ∧ lawfulSubsidyWithholdingGround)

/-- Section 475. Regional agency agreements with private institutions depend on public interest and regional needs. -/
def regionalPrivateInstitutionAgreement (c : Context) (privateInstitution publicInterest regionalNeedsJustify : Prop) : Prop :=
  c.sectionApplies "475" ∧
    (privateInstitution ∧ publicInterest ∧ regionalNeedsJustify)

/-- Section 476. General financing conditions for covered activities set with Treasury Board approval. -/
def privateActivityFinancingTerms (c : Context) (ministerSetsGeneralConditions treasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "476" ∧
    (ministerSetsGeneralConditions ∧ treasuryBoardApproval)

/-- Section 477. Minister publishes and regularly updates the financial management manual for specified institutions and agencies. -/
def financialManagementManual (c : Context) (ministerPublishesManual keepsManualUpdated : Prop) : Prop :=
  c.sectionApplies "477" ∧
    (ministerPublishesManual ∧ keepsManualUpdated)

/-- Section 478. Covered providers of assistance include Minister, agency, designated institution and authorized organization. -/
def assistanceProviderAuthorization (c : Context) (minister agency designatedInstitution authorizedOrganization : Prop) : Prop :=
  c.sectionApplies "478" ∧
    (minister ∨ agency ∨ designatedInstitution ∨ authorizedOrganization)

/-- Section 479. Need assessment required for section 478 assistance in prescribed cases. -/
def regulatoryNeedAssessmentGate (c : Context) (assistanceUnder478 casePrescribedUnder480 : Prop) : Prop :=
  c.sectionApplies "479" ∧
    (assistanceUnder478 ∧ casePrescribedUnder480)

/-- Section 480. Government by regulation determines when an assistance need assessment is mandatory. -/
def regulatoryAssessmentAuthority (c : Context) (governmentRegulation specifiesCasesOfNeedAssessment : Prop) : Prop :=
  c.sectionApplies "480" ∧
    (governmentRegulation ∧ specifiesCasesOfNeedAssessment)

/-- Section 481. Emergency lodging includes lodging, food and covered assistance and support. -/
def emergencyLodgingComponents (c : Context) (lodging feeding assistanceAndSupport : Prop) : Prop :=
  c.sectionApplies "481" ∧
    (lodging ∧ feeding ∧ assistanceAndSupport)

/-- Section 482. Payments for emergency lodging deemed to cover its lodging and service costs. -/
def emergencyLodgingPaymentTreatment (c : Context) (amountPaidUnderChapterForEmergencyLodging : Prop) : Prop :=
  c.sectionApplies "482" ∧
    (amountPaidUnderChapterForEmergencyLodging)

/-- Section 483. Certain pre-commencement allowances and premiums deemed provided under section 478, with verified cutoff supplied. -/
def preCommencementAssistanceDeeming (c : Context) (paidByCoveredEntity qualifyingAllowanceOrPremium : Prop) (paymentDate verifiedCommencementDate : Nat) : Prop :=
  c.sectionApplies "483" ∧
    (paidByCoveredEntity ∧ qualifyingAllowanceOrPremium ∧ paymentDate < verifiedCommencementDate)

/-- Section 484. Assistance granted under chapter is unassignable and unseizable. -/
def assistanceUnassignableUnseizable (c : Context) (aidGrantedUnderChapter : Prop) (assignable seizable : Bool) : Prop :=
  c.sectionApplies "484" ∧
    (aidGrantedUnderChapter ∧ assignable = false ∧ seizable = false)

/-- Section 485. Minister may make covered institution and agency regulations with Treasury Board approval. -/
def ministerialInstitutionRegulations (c : Context) (treasuryBoardApproval appliesToInstitutionsOrAgencies : Prop) : Prop :=
  c.sectionApplies "485" ∧
    (treasuryBoardApproval ∧ appliesToInstitutionsOrAgencies)

end QuebecLaw.InuitNaskapiHealthServices.Provisions631To840
