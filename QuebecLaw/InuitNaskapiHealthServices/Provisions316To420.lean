import Std

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions316To420

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 205. Director furnishes reasons for specified administrative sanction to affected practitioner. -/
def professionalServicesSanctionNoticeDuty (a : Applicability) (administrativeSanctionUnder189SecondParagraph physicianOrDentistAffected givesReasonsForDecision : Prop) : Prop :=
  a.verified ∧ (administrativeSanctionUnder189SecondParagraph ∧ physicianOrDentistAffected ∧ givesReasonsForDecision)

/-- Section 205.1. Public health director assumes specified functions in a hospital with public-health department. -/
def publicHealthDirectorAssumesProfessionalFunctions (a : Applicability) (hospitalPublicHealthDepartmentExists publicHealthDirectorWorksInCentre : Prop) : Prop :=
  a.verified ∧ (hospitalPublicHealthDepartmentExists ∧ publicHealthDirectorWorksInCentre)

/-- Section 206. Hospital institution or local authority must appoint qualified nurse as director. -/
def nursingDirectorAppointmentRule (a : Applicability) (hospitalOperatingInstitution localAuthority appointeeIsNurse : Prop) : Prop :=
  a.verified ∧ ((hospitalOperatingInstitution ∨ localAuthority) ∧ appointeeIsNurse)

/-- Section 207. Nursing director supervises quality of nursing care at each institution-operated centre. -/
def nursingDirectorCareQualityOversight (a : Applicability) (directorOfNursing underExecutiveDirector supervisesAndMonitorsNursingQuality : Prop) : Prop :=
  a.verified ∧ (directorOfNursing ∧ underExecutiveDirector ∧ supervisesAndMonitorsNursingQuality)

/-- Section 207.1. Nursing director may limit or suspend specified rights on disciplinary or competence grounds. -/
def nursingDirectorRestrictionAuthority (a : Applicability) (directorOfNursing disciplineGround incompetenceGround : Prop) : Prop :=
  a.verified ∧ (directorOfNursing ∧ (disciplineGround ∨ incompetenceGround))

/-- Section 208. Administrative nursing responsibilities subject to governing regulation and director authority. -/
def nursingDirectorResourceDistributionGate (a : Applicability) (directorOfNursing underExecutiveDirector compliesWithApplicableRegulation : Prop) : Prop :=
  a.verified ∧ (directorOfNursing ∧ underExecutiveDirector ∧ compliesWithApplicableRegulation)

/-- Section 208.1. Midwifery practice at community centre requires midwife coordinator. -/
def midwiferyCoordinatorAppointment (a : Applicability) (institutionOperatesCommunityCentre midwiferyPractisedThere appointeeIsMidwife : Prop) : Prop :=
  a.verified ∧ (institutionOperatesCommunityCentre ∧ midwiferyPractisedThere ∧ appointeeIsMidwife)

/-- Section 208.2. Coordinator supervises and assures quality of midwifery acts performed for institution. -/
def midwiferyCoordinatorQualityAssurance (a : Applicability) (coordinator underExecutiveDirector ensuresQualityOfActs performedForInstitution : Prop) : Prop :=
  a.verified ∧ (coordinator ∧ underExecutiveDirector ∧ ensuresQualityOfActs ∧ performedForInstitution)

/-- Section 208.3. Distribution duty subject to executive authority and governing regulation. -/
def midwiferyAppropriateDistributionDuty (a : Applicability) (coordinator underExecutiveDirector compliesWithApplicableRegulation ensuresAppropriateDistribution : Prop) : Prop :=
  a.verified ∧ (coordinator ∧ underExecutiveDirector ∧ compliesWithApplicableRegulation ∧ ensuresAppropriateDistribution)

/-- Section 209. Public institutions and private institutions under agreement allocate the earmarked operating appropriation. -/
def usersCommitteeBudgetDuty (a : Applicability) (publicInstitution privateInstitutionUnderAgreement allocatedSpecialOperatingBudgetToUsersCommittee : Prop) : Prop :=
  a.verified ∧ ((publicInstitution ∨ privateInstitutionUnderAgreement) ∧ allocatedSpecialOperatingBudgetToUsersCommittee)

/-- Section 209.0.1. Institution may omit inpatients’ committee if facility houses fewer than ten users. -/
def smallFacilityInpatientsCommitteeException (a : Applicability) (usersLodged : Nat) (coveredFacility : Prop) : Prop :=
  a.verified ∧ (coveredFacility ∧ usersLodged < 10)

/-- Section 209.1. Committee member term may not exceed three years. -/
def usersAndInpatientsCommitteeTermCap (a : Applicability) (years : Nat) (memberOfCoveredCommittee : Prop) : Prop :=
  a.verified ∧ (memberOfCoveredCommittee ∧ years ≤ 3)

/-- Section 211. Executive director informs every user in writing about existing committees. -/
def writtenCommitteeExistenceNoticeDuty (a : Applicability) (executiveDirector user informedInWritingOfExistingCommittees : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ user ∧ informedInWritingOfExistingCommittees)

/-- Section 212. Users’ committee informs users of rights and obligations. -/
def usersCommitteeRightsInformationFunction (a : Applicability) (usersCommittee informsUsersOfRightsAndObligations : Prop) : Prop :=
  a.verified ∧ (usersCommittee ∧ informsUsersOfRightsAndObligations)

/-- Section 212.1. Covered functions exercised for resident users and reported to users’ committee. -/
def inpatientsCommitteeReportingDuty (a : Applicability) (inpatientsCommittee exercisesSpecifiedUsersCommitteeFunctionsForResidents reportsToUsersCommittee : Prop) : Prop :=
  a.verified ∧ (inpatientsCommittee ∧ exercisesSpecifiedUsersCommitteeFunctionsForResidents ∧ reportsToUsersCommittee)

/-- Section 213. Council required with at least five practising physicians, dentists or pharmacists. -/
def professionalCouncilEstablishmentThreshold (a : Applicability) (practisingProfessionals : Nat) (institutionOperatesRelevantCentres : Prop) : Prop :=
  a.verified ∧ (institutionOperatesRelevantCentres ∧ 5 ≤ practisingProfessionals)

/-- Section 214. Council’s quality assessment function for each centre. -/
def professionalCouncilQualityAccountability (a : Applicability) (professionalCouncil accountableToBoard assessesQualityOfProfessionalActs : Prop) : Prop :=
  a.verified ∧ (professionalCouncil ∧ accountableToBoard ∧ assessesQualityOfProfessionalActs)

/-- Section 215. Council advises executive director on statutory administrative matters. -/
def professionalCouncilAdministrativeAdvice (a : Applicability) (professionalCouncil givesExecutiveDirectorAdviceOnCoveredAdministrativeMatters : Prop) : Prop :=
  a.verified ∧ (professionalCouncil ∧ givesExecutiveDirectorAdviceOnCoveredAdministrativeMatters)

/-- Section 216. Professional council bylaw comes into force after board approval. -/
def professionalCouncilBylawApproval (a : Applicability) (professionalCouncil adoptsInternalBylaw boardApproved : Prop) : Prop :=
  a.verified ∧ (professionalCouncil ∧ adoptsInternalBylaw ∧ boardApproved)

/-- Section 217. Executive committee includes at least five designated professionals and the executive director. -/
def professionalCouncilExecutiveComposition (a : Applicability) (designatedProfessionals : Nat) (includesExecutiveDirector : Prop) : Prop :=
  a.verified ∧ (5 ≤ designatedProfessionals ∧ includesExecutiveDirector)

/-- Section 218. Statutory confidentiality applies to council and committee records. -/
def professionalCouncilRecordsStatutoryConfidentiality (a : Applicability) (recordOrMinutesOfProfessionalCouncilOrCommittee : Prop) : Prop :=
  a.verified ∧ (recordOrMinutesOfProfessionalCouncilOrCommittee)

/-- Section 219. Public institution requires council with five employed nurses across one or more centres. -/
def nursesCouncilEstablishmentThreshold (a : Applicability) (nursesEmployed : Nat) (publicInstitutionOperatesCoveredCentreOrCentres : Prop) : Prop :=
  a.verified ∧ (publicInstitutionOperatesCoveredCentreOrCentres ∧ 5 ≤ nursesEmployed)

/-- Section 220. Council accountable to board for general assessment of nursing act quality. -/
def nursesCouncilQualityAccountability (a : Applicability) (nursesCouncil accountableToBoard generallyAssessesNursingActQuality : Prop) : Prop :=
  a.verified ∧ (nursesCouncil ∧ accountableToBoard ∧ generallyAssessesNursingActQuality)

/-- Section 221. Advisory function for scientific and technical organization of nursing care. -/
def nursesCouncilOrganizationalAdvice (a : Applicability) (nursesCouncil institutionBylawsApply advisesExecutiveDirectorOnScientificTechnicalOrganization : Prop) : Prop :=
  a.verified ∧ (nursesCouncil ∧ institutionBylawsApply ∧ advisesExecutiveDirectorOnScientificTechnicalOrganization)

/-- Section 222. Council bylaw takes effect after board approval. -/
def nursesCouncilBylawApproval (a : Applicability) (nursesCouncil adoptsInternalBylaw boardApproved : Prop) : Prop :=
  a.verified ∧ (nursesCouncil ∧ adoptsInternalBylaw ∧ boardApproved)

/-- Section 223. At least three selected by and from institution’s nursing assistants. -/
def nursingAssistantsCommitteeComposition (a : Applicability) (members : Nat) (selectedByAndFromInstitutionNursingAssistants : Prop) : Prop :=
  a.verified ∧ (3 ≤ members ∧ selectedByAndFromInstitutionNursingAssistants)

/-- Section 224. Council executive minimum four designated nurses plus specified representatives. -/
def nursesCouncilExecutiveComposition (a : Applicability) (designatedNurses : Nat) (includesAssistantsChairAndAnotherMember includesExecutiveDirector : Prop) : Prop :=
  a.verified ∧ (4 ≤ designatedNurses ∧ includesAssistantsChairAndAnotherMember ∧ includesExecutiveDirector)

/-- Section 225. Rejected recommendation forwarded with reasons to board. -/
def declinedNursingAssistantsRecommendationForwarded (a : Applicability) (recommendationFromAssistantsCommittee rejectedByNursesExecutive transmittedToBoardWithReasons : Prop) : Prop :=
  a.verified ∧ (recommendationFromAssistantsCommittee ∧ rejectedByNursesExecutive ∧ transmittedToBoardWithReasons)

/-- Section 225.1. Midwives council required at public community centre with at least five qualifying contracts. -/
def midwivesCouncilEstablishmentThreshold (a : Applicability) (contractedMidwives : Nat) (publicInstitutionOperatesCommunityCentre : Prop) : Prop :=
  a.verified ∧ (publicInstitutionOperatesCommunityCentre ∧ 5 ≤ contractedMidwives)

/-- Section 225.2. Joint recommendation is prerequisite to alternative shared council arrangement. -/
def combinedProfessionalCouncilOption (a : Applicability) (jointRecommendationOfContractedMidwivesAndProfessionalCouncil : Prop) : Prop :=
  a.verified ∧ (jointRecommendationOfContractedMidwivesAndProfessionalCouncil)

/-- Section 225.3. Midwives council reports to board on quality and appropriateness of professional acts. -/
def midwivesCouncilQualityAccountability (a : Applicability) (midwivesCouncil monitorsQualityAndPertinence accountableToBoard : Prop) : Prop :=
  a.verified ∧ (midwivesCouncil ∧ monitorsQualityAndPertinence ∧ accountableToBoard)

/-- Section 225.4. Council advises executive director under bylaws, with coordinator acting in absence of council. -/
def midwiferyAdviceBackupRole (a : Applicability) (institutionBylawsApply councilOfMidwivesExists appropriateCouncilAdvises midwiferyCoordinatorAdvises : Prop) : Prop :=
  a.verified ∧ (institutionBylawsApply ∧ ((councilOfMidwivesExists ∧ appropriateCouncilAdvises) ∨ (¬ councilOfMidwivesExists ∧ midwiferyCoordinatorAdvises)))

/-- Section 225.5. Council bylaw effective upon board approval. -/
def midwivesCouncilBylawApproval (a : Applicability) (midwivesCouncil adoptsInternalBylaw boardApproved : Prop) : Prop :=
  a.verified ∧ (midwivesCouncil ∧ adoptsInternalBylaw ∧ boardApproved)

/-- Section 225.6. Executive committee includes at least three designated midwives and executive director. -/
def midwivesCouncilExecutiveComposition (a : Applicability) (designatedMidwives : Nat) (includesExecutiveDirector : Prop) : Prop :=
  a.verified ∧ (3 ≤ designatedMidwives ∧ includesExecutiveDirector)

/-- Section 226. Public institution requires multidisciplinary council at five eligible workers. -/
def multidisciplinaryCouncilEstablishmentThreshold (a : Applicability) (eligiblePersons : Nat) (publicInstitutionRunsRelevantCentreOrCentres : Prop) : Prop :=
  a.verified ∧ (publicInstitutionRunsRelevantCentreOrCentres ∧ 5 ≤ eligiblePersons)

/-- Section 227. Council forms joint quality-assessment committees when needed, subject to competing council powers. -/
def multidisciplinaryCouncilQualityCommittees (a : Applicability) (multidisciplinaryCouncil requiredForProfessionalQuality respectsOtherCouncilsStatutoryAuthority : Prop) : Prop :=
  a.verified ∧ (multidisciplinaryCouncil ∧ requiredForProfessionalQuality ∧ respectsOtherCouncilsStatutoryAuthority)

/-- Section 228. Executive director receives bylaws-based organizational advice for relevant centre. -/
def multidisciplinaryCouncilAdministrativeAdvice (a : Applicability) (multidisciplinaryCouncil advisesExecutiveDirectorOnScientificTechnicalOrganization followsInstitutionBylaws : Prop) : Prop :=
  a.verified ∧ (multidisciplinaryCouncil ∧ advisesExecutiveDirectorOnScientificTechnicalOrganization ∧ followsInstitutionBylaws)

/-- Section 229. Effectiveness of multidisciplinary council bylaws requires board approval. -/
def multidisciplinaryCouncilBylawApproval (a : Applicability) (multidisciplinaryCouncil adoptsInternalBylaw boardApproved : Prop) : Prop :=
  a.verified ∧ (multidisciplinaryCouncil ∧ adoptsInternalBylaw ∧ boardApproved)

/-- Section 230. At least three elected council members holding different positions. -/
def multidisciplinaryExecutiveComposition (a : Applicability) (members : Nat) (electedByAndFromCouncil membersHoldDifferentPositions : Prop) : Prop :=
  a.verified ∧ (3 ≤ members ∧ electedByAndFromCouncil ∧ membersHoldDifferentPositions)

/-- Section 231. Three-year staffing and development plan with employee participation. -/
def staffDevelopmentPlanThreeYearTerm (a : Applicability) (years : Nat) (publicInstitution privateInstitutionUnderAgreement employeesParticipated : Prop) : Prop :=
  a.verified ∧ ((publicInstitution ∨ privateInstitutionUnderAgreement) ∧ employeesParticipated ∧ years = 3)

/-- Section 232. Annual personnel meeting discusses priorities and directions set by board. -/
def annualPublicInstitutionPersonnelMeeting (a : Applicability) (publicInstitution annualMeetingWithPersonnel discussesBoardPrioritiesAndDirections : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ annualMeetingWithPersonnel ∧ discussesBoardPrioritiesAndDirections)

/-- Section 233. Institution code describes user rights and expected conduct. -/
def institutionEthicsCodeContents (a : Applicability) (institutionAdoptsCode statesUserRights statesExpectedConductTowardsUsers : Prop) : Prop :=
  a.verified ∧ (institutionAdoptsCode ∧ statesUserRights ∧ statesExpectedConductTowardsUsers)

/-- Section 233.1. Witness or discoverer in covered role triggers incident disclosure duties. -/
def incidentDisclosureDutyPrerequisite (a : Applicability) (coveredEmployeePractitionerTraineeOrContractor observedStatutoryIncidentOrAccident : Prop) : Prop :=
  a.verified ∧ (coveredEmployeePractitionerTraineeOrContractor ∧ observedStatutoryIncidentOrAccident)

/-- Section 234. Public board must regulate conflict standards of senior and middle managers. -/
def publicInstitutionManagerConflictBylaw (a : Applicability) (publicInstitutionBoard bylawIncludesSeniorAndMiddleManagerConflicts : Prop) : Prop :=
  a.verified ∧ (publicInstitutionBoard ∧ bylawIncludesSeniorAndMiddleManagerConflicts)

/-- Section 235. Bylaw must prevent or end employee contract conflicts. -/
def publicInstitutionContractConflictPrevention (a : Applicability) (publicInstitutionBoard bylawAddressesContractsAwardedToEmployees : Prop) : Prop :=
  a.verified ∧ (publicInstitutionBoard ∧ bylawAddressesContractsAwardedToEmployees)

/-- Section 235.1. Board adopts bylaw requiring disclosure of necessary accident information. -/
def accidentDisclosureBylaw (a : Applicability) (institutionBoard adoptedAccidentDisclosureRules : Prop) : Prop :=
  a.verified ∧ (institutionBoard ∧ adoptedAccidentDisclosureRules)

/-- Section 236. Covered clinicians outside management deemed not to be staff. -/
def coveredProfessionalsNotStaff (a : Applicability) (physicianDentistOrMidwife managerialStaff : Prop) : Prop :=
  a.verified ∧ (physicianDentistOrMidwife ∧ ¬ managerialStaff)

/-- Section 237. Practitioner must apply to executive director in prescribed manner. -/
def physicianDentistAppointmentApplication (a : Applicability) (physicianOrDentist wishesToPractiseAtInstitutionCentre prescribedApplicationToDirector : Prop) : Prop :=
  a.verified ∧ (physicianOrDentist ∧ wishesToPractiseAtInstitutionCentre ∧ prescribedApplicationToDirector)

/-- Section 238. Appointment decision considers organization and authorized staffing levels. -/
def appointmentDecisionRequiredPlanFactor (a : Applicability) (boardAppointmentDecision considersInstitutionOrganizationPlan considersAuthorizedPhysicianAndDentistCounts : Prop) : Prop :=
  a.verified ∧ (boardAppointmentDecision ∧ considersInstitutionOrganizationPlan ∧ considersAuthorizedPhysicianAndDentistCounts)

/-- Section 239. Cannot grant privileges at statutory staffing limit absent exception. -/
def physicianOrDentistPrivilegeCapacityRestriction (a : Applicability) (ordinaryPrivilegesDecision authorizedStaffingCapReached statutoryException : Prop) : Prop :=
  a.verified ∧ (ordinaryPrivilegesDecision ∧ authorizedStaffingCapReached ∧ ¬ statutoryException)

/-- Section 240. Before ordinary grant obtain agency approval, subject to emergency route. -/
def priorAgencyPrivilegeApprovalDuty (a : Applicability) (boardProposesPhysicianOrDentistPrivileges emergencySection248 : Prop) : Prop :=
  a.verified ∧ (boardProposesPhysicianOrDentistPrivileges ∧ ¬ emergencySection248)

/-- Section 240.1. Agency conducts inquiry on reason to believe privileges were granted unlawfully. -/
def agencyPrivilegeInquiryDuty (a : Applicability) (reasonToBelievePrivilegesGrantedInBreachOf240 : Prop) : Prop :=
  a.verified ∧ (reasonToBelievePrivilegesGrantedInBreachOf240)

/-- Section 240.2. Agency may reduce operating budget for months with improperly granted privileges. -/
def agencyMonthlyBudgetReductionGate (a : Applicability) (inquiryEstablishesBreachOf240 privilegesContinuedInMonth : Prop) : Prop :=
  a.verified ∧ (inquiryEstablishesBreachOf240 ∧ privilegesContinuedInMonth)

/-- Section 241. Written board decision within 90 days of receiving application. -/
def writtenAppointmentDecisionDeadline (a : Applicability) (receivedDay writtenDecisionDay : Nat) (appointmentOrRenewalApplication : Prop) : Prop :=
  a.verified ∧ (appointmentOrRenewalApplication ∧ receivedDay ≤ writtenDecisionDay ∧ writtenDecisionDay ≤ receivedDay + 90)

/-- Section 242. Acceptance resolution must state assigned professional status. -/
def appointmentResolutionIncludesProfessionalStatus (a : Applicability) (resolutionAcceptsAppointmentOrRenewal assignedStatusIncluded : Prop) : Prop :=
  a.verified ∧ (resolutionAcceptsAppointmentOrRenewal ∧ assignedStatusIncluded)

/-- Section 242.0.1. Noncompliant resolution absolutely null. -/
def noncompliantAppointmentResolutionNull (a : Applicability) (acceptanceResolution failsSection242Requirements : Prop) : Prop :=
  a.verified ∧ (acceptanceResolution ∧ failsSection242Requirements)

/-- Section 242.1. Acceptance resolution must state appointment conforms to staffing plan. -/
def appointmentResolutionStaffingPlanStatement (a : Applicability) (resolutionAcceptsPhysicianOrDentistAppointment statesConformityWithStaffingPlan : Prop) : Prop :=
  a.verified ∧ (resolutionAcceptsPhysicianOrDentistAppointment ∧ statesConformityWithStaffingPlan)

/-- Section 243. Practitioner must produce document acknowledging reading the board resolution before exercising privileges. -/
def practicePrivilegePrerequisite (a : Applicability) (physicianOrDentist seeksToExerciseGrantedPrivileges producesAcknowledgementOfHavingReadResolution : Prop) : Prop :=
  a.verified ∧ (physicianOrDentist ∧ seeksToExerciseGrantedPrivileges ∧ producesAcknowledgementOfHavingReadResolution)

/-- Section 243.1. Temporary replacement route requires absent or unavailable duly appointed clinician. -/
def temporaryReplacementAppointmentGate (a : Applicability) (solePurposeReplacingPhysicianOrDentist priorAppointmentAccepted absenceOrTemporaryInability : Prop) : Prop :=
  a.verified ∧ (solePurposeReplacingPhysicianOrDentist ∧ priorAppointmentAccepted ∧ absenceOrTemporaryInability)

/-- Section 244. Affiliated institution assigns resident status on relevant qualifications and training. -/
def medicalResidentStatusPrerequisites (a : Applicability) (institutionAffiliatedWithUniversityByContract doctorateInMedicine undergoingCoveredTraining : Prop) : Prop :=
  a.verified ∧ (institutionAffiliatedWithUniversityByContract ∧ doctorateInMedicine ∧ undergoingCoveredTraining)

/-- Section 245. Report accepted applications to agency every three months. -/
def quarterlyAcceptedAppointmentNotice (a : Applicability) (acceptedAppointmentOrRenewal boardReportsToAgencyEveryThreeMonths : Prop) : Prop :=
  a.verified ∧ (acceptedAppointmentOrRenewal ∧ boardReportsToAgencyEveryThreeMonths)

/-- Section 246. Pharmacist applies to executive director in prescribed way. -/
def pharmacistAppointmentApplication (a : Applicability) (pharmacist wishesToPractiseAtInstitutionCentre prescribedApplicationToDirector : Prop) : Prop :=
  a.verified ∧ (pharmacist ∧ wishesToPractiseAtInstitutionCentre ∧ prescribedApplicationToDirector)

/-- Section 247. Pharmacist may practise at institution-operated centre on board appointment. -/
def pharmacistPracticeAppointmentGate (a : Applicability) (pharmacist appointedByBoard : Prop) : Prop :=
  a.verified ∧ (pharmacist ∧ appointedByBoard)

/-- Section 248. Designated official may temporarily authorize emergency practice. -/
def emergencyTemporaryPracticeAuthority (a : Applicability) (emergency namedProfessionalAuthorizer approvedTemporaryPractice : Prop) : Prop :=
  a.verified ∧ (emergency ∧ namedProfessionalAuthorizer ∧ approvedTemporaryPractice)

/-- Section 249. Board may discipline on qualifying grounds. -/
def physicianDentistDisciplinePower (a : Applicability) (boardOfInstitution physicianOrDentist coveredDisciplinaryGround : Prop) : Prop :=
  a.verified ∧ (boardOfInstitution ∧ physicianOrDentist ∧ coveredDisciplinaryGround)

/-- Section 250. Obtain council opinion if there is one before discipline. -/
def pharmacistDisciplineConsultationGate (a : Applicability) (pharmacistDiscipline professionalCouncilExists councilOpinionObtained : Prop) : Prop :=
  a.verified ∧ (pharmacistDiscipline ∧ (¬ professionalCouncilExists ∨ councilOpinionObtained))

/-- Section 251. Identify primary and fallback actors for urgent suspensions and apply the twenty-day maximum. -/
def emergencySuspensionActorGate (a : Applicability) (days : Nat) (coveredUrgentSuspension namedProfessionalAvailableAndActs executiveDirectorActsAsFallback : Prop) : Prop :=
  a.verified ∧ (coveredUrgentSuspension ∧ (namedProfessionalAvailableAndActs ∨ executiveDirectorActsAsFallback) ∧ days ≤ 20)

/-- Section 252. Contestation within 60 days of notification for qualifying practitioner decisions. -/
def physicianDentistReviewDeadline (a : Applicability) (noticeDay reviewDay : Nat) (affectedPhysicianOrDentist decisionOnCoveredCriteria : Prop) : Prop :=
  a.verified ∧ (affectedPhysicianOrDentist ∧ decisionOnCoveredCriteria ∧ noticeDay ≤ reviewDay ∧ reviewDay ≤ noticeDay + 60)

/-- Section 253. Pharmacist may challenge section 250 decision within 60 days. -/
def pharmacistDisciplinaryReviewDeadline (a : Applicability) (noticeDay reviewDay : Nat) (pharmacist decisionUnder250 : Prop) : Prop :=
  a.verified ∧ (pharmacist ∧ decisionUnder250 ∧ noticeDay ≤ reviewDay ∧ reviewDay ≤ noticeDay + 60)

/-- Section 254. Give board at least 60 days’ notice before ordinary departure. -/
def physicianDentistOrdinaryCessationNotice (a : Applicability) (receivedDay cessationDay : Nat) (decidesToCeasePractice ordinaryNoticeRoute : Prop) : Prop :=
  a.verified ∧ (decidesToCeasePractice ∧ ordinaryNoticeRoute ∧ receivedDay + 60 ≤ cessationDay)

/-- Section 255. Board may waive or shorten notice on verified service assessment. -/
def shortNoticeDepartureException (a : Applicability) (physicianOrDentist departureBoardAuthorized boardConsidersServiceQualityUnaffected : Prop) : Prop :=
  a.verified ∧ (physicianOrDentist ∧ departureBoardAuthorized ∧ boardConsidersServiceQualityUnaffected)

/-- Section 256. Report covered departures every three months. -/
def quarterlyPractitionerCessationReporting (a : Applicability) (cessationDecisionUnder254Or255 boardNotifiesAgencyEveryThreeMonths : Prop) : Prop :=
  a.verified ∧ (cessationDecisionUnder254Or255 ∧ boardNotifiesAgencyEveryThreeMonths)

/-- Section 257. Departure contrary to notice and permission conditions triggers statutory consequences. -/
def unauthorizedPrematureDepartureGate (a : Applicability) (physicianOrDentistCeasesPractising boardAuthorization timelyNotice ceasedBeforeNoticeExpired : Prop) : Prop :=
  a.verified ∧ (physicianOrDentistCeasesPractising ∧ ¬ boardAuthorization ∧ (¬ timelyNotice ∨ ceasedBeforeNoticeExpired))

/-- Section 258. Annual proof of accepted liability insurance for practitioner and estate. -/
def physicianDentistAnnualCoverage (a : Applicability) (practisesAtCentre insuredPersonallyAndForSuccession boardAcceptedPolicy annualProofOfCurrentCoverage : Prop) : Prop :=
  a.verified ∧ (practisesAtCentre ∧ insuredPersonallyAndForSuccession ∧ boardAcceptedPolicy ∧ annualProofOfCurrentCoverage)

/-- Section 259. Ordinary bar on institution remuneration or benefit for insured services. -/
def insuredPhysicianAdditionalBenefitBar (a : Applicability) (institutionPaysOrGrantsDirectOrIndirectBenefit participatingPhysician coveredInsuredServices statutoryException : Prop) : Prop :=
  a.verified ∧ (institutionPaysOrGrantsDirectOrIndirectBenefit ∧ participatingPhysician ∧ coveredInsuredServices ∧ ¬ statutoryException)

/-- Section 259.1. Special payment regime for services carrying out regulated managerial functions. -/
def managerialServicesPaymentClassification (a : Applicability) (physicianOrDentist rendersServicesAtInstitutionCentre coveredRegulatedManagerialFunctions : Prop) : Prop :=
  a.verified ∧ (physicianOrDentist ∧ rendersServicesAtInstitutionCentre ∧ coveredRegulatedManagerialFunctions)

/-- Section 259.2. Apply to institutional board for service contract at designated community centre. -/
def midwifeServiceApplicationGate (a : Applicability) (midwife wishesToPractiseForDesignatedCommunityCentre appliedToInstitutionBoard : Prop) : Prop :=
  a.verified ∧ (midwife ∧ wishesToPractiseForDesignatedCommunityCentre ∧ appliedToInstitutionBoard)

/-- Section 259.3. Consider institution plan and resources when deciding application. -/
def midwifeApplicationDecisionFactors (a : Applicability) (boardDecidesMidwifeApplication consideredOrganizationPlan consideredAvailableResources : Prop) : Prop :=
  a.verified ∧ (boardDecidesMidwifeApplication ∧ consideredOrganizationPlan ∧ consideredAvailableResources)

/-- Section 259.4. Written decision within 90 days of receipt, with reasons required for refusal. -/
def midwifeWrittenDecisionDeadline (a : Applicability) (receivedDay decisionDay : Nat) (midwifeApplication writtenDecision : Prop) : Prop :=
  a.verified ∧ (midwifeApplication ∧ writtenDecision ∧ receivedDay ≤ decisionDay ∧ decisionDay ≤ receivedDay + 90)

/-- Section 259.5. Contract specifies rights and obligations and lasts at most three years before renewal. -/
def midwifeServiceContractTerm (a : Applicability) (years : Nat) (serviceContractUnder259_2 specifiesPracticeRightsAndDuties : Prop) : Prop :=
  a.verified ∧ (serviceContractUnder259_2 ∧ specifiesPracticeRightsAndDuties ∧ years ≤ 3)

/-- Section 259.6. Board discipline requires consultation with applicable professional body or coordinator. -/
def midwifeDisciplineConsultationGate (a : Applicability) (boardTakesMidwifeDisciplinaryMeasure consultedApplicableCouncilOrCoordinator : Prop) : Prop :=
  a.verified ∧ (boardTakesMidwifeDisciplinaryMeasure ∧ consultedApplicableCouncilOrCoordinator)

/-- Section 259.7. Urgent suspension cannot exceed ten days and ends earlier on board decision. -/
def emergencyMidwifeSuspensionCap (a : Applicability) (days : Nat) (urgentCase authorizedSuspensionActor : Prop) : Prop :=
  a.verified ∧ (urgentCase ∧ authorizedSuspensionActor ∧ days ≤ 10)

/-- Section 259.8. Midwife can contest a covered decision within 60 days of notice. -/
def midwifeDecisionContestPeriod (a : Applicability) (noticeDay contestDay : Nat) (midwife coveredQualificationCompetenceConductOrDisciplineDecision : Prop) : Prop :=
  a.verified ∧ (midwife ∧ coveredQualificationCompetenceConductOrDisciplineDecision ∧ noticeDay ≤ contestDay ∧ contestDay ≤ noticeDay + 60)

/-- Section 259.9. Contracted midwife must maintain accepted coverage for self and succession with annual proof. -/
def midwifeAnnualCoverage (a : Applicability) (practisesUnder259_2Contract insuredPersonallyAndForSuccession boardAcceptedPolicy annualProofOfCurrentCoverage : Prop) : Prop :=
  a.verified ∧ (practisesUnder259_2Contract ∧ insuredPersonallyAndForSuccession ∧ boardAcceptedPolicy ∧ annualProofOfCurrentCoverage)

/-- Section 259.10. Community centre may arrange hospital access by agreement for contracted midwife. -/
def midwifeHospitalAccessAgreementGate (a : Applicability) (designatedCommunityCentre holdsCoveredMidwifeContract proposedHospitalPartnerOperatesGeneralAndSpecializedCentre : Prop) : Prop :=
  a.verified ∧ (designatedCommunityCentre ∧ holdsCoveredMidwifeContract ∧ proposedHospitalPartnerOperatesGeneralAndSpecializedCentre)

/-- Section 259.11. Covered community centre must obtain agreement with hospital for support and care continuity. -/
def midwifeHospitalSupportAgreementDuty (a : Applicability) (designatedCommunityCentre holdsCoveredMidwifeContract : Prop) : Prop :=
  a.verified ∧ (designatedCommunityCentre ∧ holdsCoveredMidwifeContract)

/-- Section 259.12. Institution must transmit requested human resources records in prescribed form and time. -/
def ministerialHumanResourcesInformationDemand (a : Applicability) (institution ministerRequestsCoveredHumanResourcesInformation : Prop) : Prop :=
  a.verified ∧ (institution ∧ ministerRequestsCoveredHumanResourcesInformation)

/-- Section 260. Selected public institution immovable transactions require agency advice and both prior authorizations. -/
def publicInstitutionImmovablePriorPermissions (a : Applicability) (publicInstitution coveredImmovableTransaction agencyAdvice obtainedMinisterialAuthorization obtainedTreasuryBoardAuthorization : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ coveredImmovableTransaction ∧ agencyAdvice ∧ obtainedMinisterialAuthorization ∧ obtainedTreasuryBoardAuthorization)

/-- Section 261. Publish delegation deed in Gazette officielle du Québec. -/
def treasuryBoardDelegationPublicationDuty (a : Applicability) (treasuryBoardDelegatesSection260PowerToMinister : Prop) : Prop :=
  a.verified ∧ (treasuryBoardDelegatesSection260PowerToMinister)

/-- Section 262. Net disposition proceeds recorded as a dedicated fixed assets fund item. -/
def immovableDispositionProceedsSeparateAccounting (a : Applicability) (publicInstitution netProceedsOfAlienatedImmovable identifiedInFixedAssetsFund : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ netProceedsOfAlienatedImmovable ∧ identifiedInFixedAssetsFund)

/-- Section 262.1. Qualifying surplus immovable alienation requires sections 180 and 260 formalities. -/
def surplusImmovableAlienationFormalities (a : Applicability) (institutionIsLegalPersonUnder139 immovableSurplus relevantAcquisitionOrConstructionCondition compliedWith180And260 : Prop) : Prop :=
  a.verified ∧ (institutionIsLegalPersonUnder139 ∧ immovableSurplus ∧ relevantAcquisitionOrConstructionCondition ∧ compliedWith180And260)

/-- Section 263. Prior agency authorization for specified leases and third-party use. -/
def institutionImmovableLeasingAgencyAuthorization (a : Applicability) (publicInstitutionOrPrivateInstitutionUnderAgreement coveredLeaseOrUseOfImmovable priorAgencyAuthorization : Prop) : Prop :=
  a.verified ∧ (publicInstitutionOrPrivateInstitutionUnderAgreement ∧ coveredLeaseOrUseOfImmovable ∧ priorAgencyAuthorization)

/-- Section 263.1. Asset maintenance work exempt from sections 260 and 263 regardless of cost and financing. -/
def assetMaintenanceApprovalException (a : Applicability) (workMeetsAssetMaintenanceDefinition : Prop) : Prop :=
  a.verified ∧ (workMeetsAssetMaintenanceDefinition)

/-- Section 263.2. Ministerial authorization required before leasing to nonparticipating professional. -/
def nonparticipatingProfessionalLeaseApproval (a : Applicability) (publicInstitutionOrPrivateInstitutionUnderAgreement leasesFacilityToNonparticipatingProfessional priorMinisterialAuthorization : Prop) : Prop :=
  a.verified ∧ (publicInstitutionOrPrivateInstitutionUnderAgreement ∧ leasesFacilityToNonparticipatingProfessional ∧ priorMinisterialAuthorization)

/-- Section 264. Contract lacking required prior authorization is absolutely null. -/
def missingInstitutionContractAuthorizationNull (a : Applicability) (institutionContract statutoryPriorAuthorizationRequired requiredPriorAuthorizationMissing : Prop) : Prop :=
  a.verified ∧ (institutionContract ∧ statutoryPriorAuthorizationRequired ∧ requiredPriorAuthorizationMissing)

/-- Section 265. Acquire shares or operate enterprise only after agency advice and within ministerial agreement. -/
def publicInstitutionCommercialActivityGate (a : Applicability) (publicInstitution acquiresSharesOrOperatesCommercialEnterprise agencyAdvice permittedByMinisterialAgreement : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ acquiresSharesOrOperatesCommercialEnterprise ∧ agencyAdvice ∧ permittedByMinisterialAgreement)

/-- Section 266. Public institution can acquire required immovable by expropriation. -/
def publicInstitutionExpropriationPurpose (a : Applicability) (publicInstitution immovableRequiredForItsPurposes : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ immovableRequiredForItsPurposes)

/-- Section 267. Institution without network insurance manager representation must contract for damage insurance on acts giving rise to liability. -/
def institutionDamageInsuranceDuty (a : Applicability) (institution representedByStatutoryNetworkInsuranceManager : Prop) : Prop :=
  a.verified ∧ (institution ∧ ¬ representedByStatutoryNetworkInsuranceManager)

/-- Section 268. Institution may accept contributions toward centre’s mission subject to statutory limits. -/
def voluntaryContributionAcceptanceGate (a : Applicability) (institution voluntaryContribution supportsCentreMission distinctStatutoryLimit : Prop) : Prop :=
  a.verified ∧ (institution ∧ voluntaryContribution ∧ supportsCentreMission ∧ ¬ distinctStatutoryLimit)

/-- Section 269. Qualifying nongovernmental contributions entered in required separate accounts. -/
def restrictedContributionsAccountingGate (a : Applicability) (receivedGiftLegacySubsidyOrOtherContribution governmentalOrAgencyException : Prop) : Prop :=
  a.verified ∧ (receivedGiftLegacySubsidyOrOtherContribution ∧ ¬ governmentalOrAgencyException)

/-- Section 269.1. Public institution’s property reserved for purposes connected to its centre mission, subject to exception. -/
def publicPropertyMissionUseBar (a : Applicability) (publicInstitutionOwnProperty useOutsideCentreMission statutorySamePurposeException : Prop) : Prop :=
  a.verified ∧ (publicInstitutionOwnProperty ∧ useOutsideCentreMission ∧ ¬ statutorySamePurposeException)

/-- Section 270. Public institution discloses covered fundraising organization amounts or benefits in schedule. -/
def fundraisingBenefitReportDisclosure (a : Applicability) (publicInstitution benefitedDirectlyOrIndirectly coveredPublicFundraisingEntity : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ benefitedDirectlyOrIndirectly ∧ coveredPublicFundraisingEntity)

/-- Section 271. Agency-approved fund administration transfer to qualifying Québec foundation. -/
def foundationFundAdministrationTransfer (a : Applicability) (institution transfersCoveredFundAdministration priorAgencyAuthorization qualifyingQuebecFoundation constitutingActDoesNotPreventAdministration : Prop) : Prop :=
  a.verified ∧ (institution ∧ transfersCoveredFundAdministration ∧ priorAgencyAuthorization ∧ qualifyingQuebecFoundation ∧ constitutingActDoesNotPreventAdministration)

/-- Section 272. Research is one permitted purpose for public institution’s acceptance of qualifying assistance. -/
def fundraisingAidForResearchGate (a : Applicability) (publicInstitution coveredFundraisingOrganization financialOrMaterialAssistance institutionResearchPurpose : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ coveredFundraisingOrganization ∧ financialOrMaterialAssistance ∧ institutionResearchPurpose)

end QuebecLaw.InuitNaskapiHealthServices.Provisions316To420
