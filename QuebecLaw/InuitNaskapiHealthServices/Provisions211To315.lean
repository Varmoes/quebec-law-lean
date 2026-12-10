import Std

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions211To315

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 135. Public election invitation every four years on designated October or November day. -/
def publicBoardElectionCycle (a : Applicability) (years : Nat) (ministerDesignatedOctoberOrNovemberDay : Prop) : Prop :=
  a.verified ∧ (years = 4 ∧ ministerDesignatedOctoberOrNovemberDay)

/-- Section 137. Designation procedure regulation effective on Gazette publication. -/
def designationRegulationEffectiveOnPublication (a : Applicability) (publicationDay effectiveDay : Nat) (designationProcedureRegulation : Prop) : Prop :=
  a.verified ∧ (designationProcedureRegulation ∧ effectiveDay = publicationDay)

/-- Section 138. Complete selection stages before members other than executive director co-opt. -/
def boardCooptationSequence (a : Applicability) (priorElectionsDesignationsAndAppointmentsComplete participatingMemberIsNotExecutiveDirector : Prop) : Prop :=
  a.verified ∧ (priorElectionsDesignationsAndAppointmentsComplete ∧ participatingMemberIsNotExecutiveDirector)

/-- Section 139. Special legal-person classification requires statutory ownership and express or deemed designation as of September 1, 2002. -/
def specifiedInstitutionLegalPerson (a : Applicability) (institutionUnder98_1 ownsAllOrPartOfRelevantImmovables designatedAtSeptember1_2002 deemedDesignatedAtSeptember1_2002 : Prop) : Prop :=
  a.verified ∧ (institutionUnder98_1 ∧ ownsAllOrPartOfRelevantImmovables ∧ (designatedAtSeptember1_2002 ∨ deemedDesignatedAtSeptember1_2002))

/-- Section 147. Agency replacement within 120 days when ordinary selection fails. -/
def agencyFillsFailedSelectionDeadline (a : Applicability) (eventDay appointmentDay : Nat) (cannotFillVacancyThrough135_137_138 : Prop) : Prop :=
  a.verified ∧ (cannotFillVacancyThrough135_137_138 ∧ eventDay ≤ appointmentDay ∧ appointmentDay ≤ eventDay + 120)

/-- Section 148. Interested person may contest covered election within 60 days of known results. -/
def boardElectionContestationStanding (a : Applicability) (resultsDay motionDay : Nat) (interestedPerson challengesElectionUnderSubdivision : Prop) : Prop :=
  a.verified ∧ (interestedPerson ∧ challengesElectionUnderSubdivision ∧ resultsDay ≤ motionDay ∧ motionDay ≤ resultsDay + 60)

/-- Section 149. Ordinary board member term four years subject to statutory calendar variation. -/
def ordinaryBoardTermYears (a : Applicability) (years : Nat) (memberNotExecutiveDirector ordinaryCalendarRule : Prop) : Prop :=
  a.verified ∧ (memberNotExecutiveDirector ∧ ordinaryCalendarRule ∧ years = 4)

/-- Section 150. Residence and minority are two disqualifications. -/
def boardIneligibleByAgeOrResidence (a : Applicability) (nonResidentOfQuebec minor : Prop) : Prop :=
  a.verified ∧ (nonResidentOfQuebec ∨ minor)

/-- Section 152. Membership ends when relevant selection qualifications cease. -/
def lossOfBoardMembership (a : Applicability) (member ceasesToQualifyForModeOfSelection : Prop) : Prop :=
  a.verified ∧ (member ∧ ceasesToQualifyForModeOfSelection)

/-- Section 153. Resignation notice and acceptance trigger vacancy. -/
def boardResignationVacancy (a : Applicability) (writtenNoticeToSecretary boardAcceptedResignation : Prop) : Prop :=
  a.verified ∧ (writtenNoticeToSecretary ∧ boardAcceptedResignation)

/-- Section 154. Conflicting enterprise interest triggers the board-member disclosure rule. -/
def boardConflictDisclosurePrerequisite (a : Applicability) (memberNotExecutiveDirector directOrIndirectEnterpriseInterest causesPersonalConflict statutoryListedMinorityShareException : Prop) : Prop :=
  a.verified ∧ (memberNotExecutiveDirector ∧ directOrIndirectEnterpriseInterest ∧ causesPersonalConflict ∧ ¬ statutoryListedMinorityShareException)

/-- Section 155. Only listed actors may bring forfeiture action. -/
def boardForfeitureActionStanding (a : Applicability) (agencyConcerned institutionConcerned minister : Prop) : Prop :=
  a.verified ∧ (agencyConcerned ∨ institutionConcerned ∨ minister)

/-- Section 156. Replacement serves unexpired part of existing term. -/
def boardVacancyUnexpiredTerm (a : Applicability) (remainingTerm replacementTerm : Nat) (boardSeatVacant : Prop) : Prop :=
  a.verified ∧ (boardSeatVacant ∧ replacementTerm = remainingTerm)

/-- Section 157. Elect independent chair, and vice-chair and secretary from board membership. -/
def annualChairSelection (a : Applicability) (annualBoardElection electedChairIsIndependent electedViceChairAndSecretaryAreBoardMembers : Prop) : Prop :=
  a.verified ∧ (annualBoardElection ∧ electedChairIsIndependent ∧ electedViceChairAndSecretaryAreBoardMembers)

/-- Section 158. Chair presides and maintains order. -/
def chairMeetingRoles (a : Applicability) (chair presidesAtSittings maintainsGoodOrder : Prop) : Prop :=
  a.verified ∧ (chair ∧ presidesAtSittings ∧ maintainsGoodOrder)

/-- Section 158.1. Chair and director report performance against strategic objectives to agency. -/
def boardPerformanceReportDuty (a : Applicability) (chairAndExecutiveDirector reportingToAgency measuresAgainstStrategicObjectives : Prop) : Prop :=
  a.verified ∧ (chairAndExecutiveDirector ∧ reportingToAgency ∧ measuresAgainstStrategicObjectives)

/-- Section 159. Employment by institution administered by board bars vice-chair eligibility. -/
def viceChairEmploymentBar (a : Applicability) (employedByInstitutionAdministeredByBoard : Prop) : Prop :=
  a.verified ∧ (employedByInstitutionAdministeredByBoard)

/-- Section 160. Board bylaw determines procedure for convening sittings. -/
def boardCallingProcedureBylaw (a : Applicability) (procedureForCallingSittings establishedByBoardBylaw : Prop) : Prop :=
  a.verified ∧ (procedureForCallingSittings ∧ establishedByBoardBylaw)

/-- Section 161. Board sittings are public unless closed by board. -/
def ordinaryBoardSittingPublic (a : Applicability) (boardSitting boardOrderedInCamera : Prop) : Prop :=
  a.verified ∧ (boardSitting ∧ ¬ boardOrderedInCamera)

/-- Section 161.1. Remote participation at public board meeting requires all-member consent and direct communication. -/
def remotePublicBoardSittingGate (a : Applicability) (publicBoardMeeting unanimousMemberConsent directCommunicationAmongAll : Prop) : Prop :=
  a.verified ∧ (publicBoardMeeting ∧ unanimousMemberConsent ∧ directCommunicationAmongAll)

/-- Section 162. Strict majority of members in office with chair or vice-chair. -/
def boardQuorum (a : Applicability) (membersInOffice present : Nat) (chairPresent viceChairPresent : Prop) : Prop :=
  a.verified ∧ (membersInOffice < 2 * present ∧ (chairPresent ∨ viceChairPresent))

/-- Section 163. Ordinary decision by majority of votes cast, apart from special threshold and tie rule. -/
def ordinaryBoardVoteMajority (a : Applicability) (votesCast votesFor : Nat) (specialSection201Rule : Prop) : Prop :=
  a.verified ∧ (¬ specialSection201Rule ∧ votesCast < 2 * votesFor)

/-- Section 164. Unanimously signed written emergency resolution equivalent to one adopted at sitting. -/
def emergencyWrittenBoardResolution (a : Applicability) (emergency writtenResolution signedByAllBoardMembers : Prop) : Prop :=
  a.verified ∧ (emergency ∧ writtenResolution ∧ signedByAllBoardMembers)

/-- Section 165. Eligible expenses reimbursed under attached conditions, apart from remuneration. -/
def boardExpensesReimbursementGate (a : Applicability) (boardMember expenseIncurredInPerformanceOfDuties compliesWithBoardConditions : Prop) : Prop :=
  a.verified ∧ (boardMember ∧ expenseIncurredInPerformanceOfDuties ∧ compliesWithBoardConditions)

/-- Section 166. Approved minutes signed by chair and secretary are authentic. -/
def authenticBoardMinutes (a : Applicability) (boardApprovedMinutes signedByChair signedBySecretary : Prop) : Prop :=
  a.verified ∧ (boardApprovedMinutes ∧ signedByChair ∧ signedBySecretary)

/-- Section 167. Minutes distinguish institutions bound by shared board decision. -/
def jointBoardMinutesDesignation (a : Applicability) (boardEstablishedUnder125Or128 minutesIdentifyAllInstitutionsBound : Prop) : Prop :=
  a.verified ∧ (boardEstablishedUnder125Or128 ∧ minutesIdentifyAllInstitutionsBound)

/-- Section 168. Head office register captures names, addresses and occupations. -/
def boardRegisterHeadOfficeContents (a : Applicability) (registerMaintainedAtHeadOffice includesNameAddressOccupationForEveryMember : Prop) : Prop :=
  a.verified ∧ (registerMaintainedAtHeadOffice ∧ includesNameAddressOccupationForEveryMember)

/-- Section 169. Binding instruments require one of the statutory signatures. -/
def institutionSignatureGate (a : Applicability) (signedByBoardChair signedByExecutiveDirector signedByOtherwiseAuthorizedPerson : Prop) : Prop :=
  a.verified ∧ (signedByBoardChair ∨ signedByExecutiveDirector ∨ signedByOtherwiseAuthorizedPerson)

/-- Section 170. Board exercises powers apart from those reserved for legal-person members. -/
def boardOrdinaryPowersGate (a : Applicability) (institutionalAffairOrPower assignedToMembersOfCoveredLegalPerson : Prop) : Prop :=
  a.verified ∧ (institutionalAffairOrPower ∧ ¬ assignedToMembersOfCoveredLegalPerson)

/-- Section 171. Strategic directions must follow provincial and regional directions. -/
def strategicDirectionsAlignmentDuty (a : Applicability) (establishesInstitutionStrategicDirections consistentWithProvinceAndRegion : Prop) : Prop :=
  a.verified ∧ (establishesInstitutionStrategicDirections ∧ consistentWithProvinceAndRegion)

/-- Section 172. Board adopts strategic plan and annual management report. -/
def boardAdoptsPlanAndReport (a : Applicability) (adoptsStrategicPlan adoptsAnnualManagementReport : Prop) : Prop :=
  a.verified ∧ (adoptsStrategicPlan ∧ adoptsAnnualManagementReport)

/-- Section 172.1. Maintain provincial/regional alignment and network cooperation. -/
def boardFostersNetworking (a : Applicability) (exercisesBoardResponsibilities respectsProvinceWideAndRegionalOrientations fostersCoveredNetworking : Prop) : Prop :=
  a.verified ∧ (exercisesBoardResponsibilities ∧ respectsProvinceWideAndRegionalOrientations ∧ fostersCoveredNetworking)

/-- Section 173. Board appointment duties for senior administrators and management personnel. -/
def boardSeniorAppointmentsDuty (a : Applicability) (institutionBoard appointsSeniorAdministrators appointsSeniorManagement : Prop) : Prop :=
  a.verified ∧ (institutionBoard ∧ appointsSeniorAdministrators ∧ appointsSeniorManagement)

/-- Section 174. Apply statutory reasonable-person conduct standard within conferred powers. -/
def boardMemberReasonableStandard (a : Applicability) (withinConferredPowers takesReasonableCarePrudenceDiligenceAndSkill : Prop) : Prop :=
  a.verified ∧ (withinConferredPowers ∧ takesReasonableCarePrudenceDiligenceAndSkill)

/-- Section 175. Defence applies in ordinary proceeding brought by third person for official acts. -/
def ordinaryBoardMemberDefenceDuty (a : Applicability) (boardMember thirdPartyProceeding actInPerformanceOfDuties notPenalOrCriminal : Prop) : Prop :=
  a.verified ∧ (boardMember ∧ thirdPartyProceeding ∧ actInPerformanceOfDuties ∧ notPenalOrCriminal)

/-- Section 176. At least six meetings per year. -/
def boardAnnualMinimumMeetings (a : Applicability) (meetings : Nat) : Prop :=
  a.verified ∧ (6 ≤ meetings)

/-- Section 177. At least one annual public information meeting with population invited. -/
def annualPublicInformationMeeting (a : Applicability) (meetings : Nat) (invitedLocalPopulation : Prop) : Prop :=
  a.verified ∧ (1 ≤ meetings ∧ invitedLocalPopulation)

/-- Section 178. Board may hold more meetings based on statutory considerations. -/
def additionalPublicInformationMeetingsPower (a : Applicability) (boardDeemsWarrantedByRelevantTerritoryOrPopulationFactors : Prop) : Prop :=
  a.verified ∧ (boardDeemsWarrantedByRelevantTerritoryOrPopulationFactors)

/-- Section 179. Board must ensure covered institution members adopt prescribed governance bylaw. -/
def memberBylawAdoptionDutyGate (a : Applicability) (institutionIsLegalPersonUnder98_1 : Prop) : Prop :=
  a.verified ∧ (institutionIsLegalPersonUnder98_1)

/-- Section 180. Board must notify members of potential reduction measure. -/
def legalPersonReductionMeasureNotice (a : Applicability) (institutionUnder139 measureMayReduceImmovableValueOrChangeUse : Prop) : Prop :=
  a.verified ∧ (institutionUnder139 ∧ measureMayReduceImmovableValueOrChangeUse)

/-- Section 181. Scope of majority-independent composition and eligible chair for both committees. -/
def governanceAndAuditCommittees (a : Applicability) (members independentMembers : Nat) (governanceOrAuditCommittee independentlyChaired : Prop) : Prop :=
  a.verified ∧ (governanceOrAuditCommittee ∧ members < 2 * independentMembers ∧ independentlyChaired)

/-- Section 181.0.0.1. Two preparation duties for governance and ethics committee. -/
def governanceCommitteeRuleAndCodeFunctions (a : Applicability) (drawsUpInstitutionGovernanceRules drawsUpEthicsAndProfessionalConductCode : Prop) : Prop :=
  a.verified ∧ (drawsUpInstitutionGovernanceRules ∧ drawsUpEthicsAndProfessionalConductCode)

/-- Section 181.0.0.2. At least one member must have accounting or financial expertise. -/
def auditCommitteeFinancialExpertise (a : Applicability) (financialExperts : Nat) : Prop :=
  a.verified ∧ (1 ≤ financialExperts)

/-- Section 181.0.0.3. Ensure resource-use optimization plan and monitor implementation. -/
def auditCommitteeResourcePlanOversight (a : Applicability) (ensuresResourceUsePlan followsUpOnPlan : Prop) : Prop :=
  a.verified ∧ (ensuresResourceUsePlan ∧ followsUpOnPlan)

/-- Section 181.0.1. Board establishes service-quality watchdog committee. -/
def watchdogCommitteeEstablishment (a : Applicability) (institutionBoard createdWatchdogCommittee : Prop) : Prop :=
  a.verified ∧ (institutionBoard ∧ createdWatchdogCommittee)

/-- Section 181.0.2. Ordinary watchdog committee has five members with two specified offices. -/
def ordinaryWatchdogCommitteeComposition (a : Applicability) (members : Nat) (includesExecutiveDirector includesComplaintsCommissioner : Prop) : Prop :=
  a.verified ∧ (members = 5 ∧ includesExecutiveDirector ∧ includesComplaintsCommissioner)

/-- Section 181.0.3. Monitor effective fulfilment of board service quality responsibilities. -/
def watchdogEffectiveQualityOversight (a : Applicability) (watchdogCommittee ensuresBoardEffectivelyPerformsServiceQualityDuties : Prop) : Prop :=
  a.verified ∧ (watchdogCommittee ∧ ensuresBoardEffectivelyPerformsServiceQualityDuties)

/-- Section 181.1. Members may create representative body by bylaw. -/
def legalPersonRepresentativeBoardBylaw (a : Applicability) (membersOfLegalPersonUnder139 adoptedBylaw creatingGovernorsOrDelegatesBoard : Prop) : Prop :=
  a.verified ∧ (membersOfLegalPersonUnder139 ∧ adoptedBylaw ∧ creatingGovernorsOrDelegatesBoard)

/-- Section 181.2. Recognize listed powers as possible subjects of bylaw delegation. -/
def bylawDelegationOfMemberPowers (a : Applicability) (bylawUnder181_1 powerWithinEnumeratedList : Prop) : Prop :=
  a.verified ∧ (bylawUnder181_1 ∧ powerWithinEnumeratedList)

/-- Section 182. Listed functions handled by the incorporated private institution board. -/
def protectedBoardResponsibilitiesClassification (a : Applicability) (listedFunctionOrDuty privateInstitution unincorporatedPrivateInstitution : Prop) : Prop :=
  a.verified ∧ (listedFunctionOrDuty ∧ privateInstitution ∧ ¬ unincorporatedPrivateInstitution)

/-- Section 182.0.1. Private institution watchdog committee minimum five and includes executive director. -/
def privateWatchdogCommitteeMinimum (a : Applicability) (members : Nat) (privateInstitution includesExecutiveDirector : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ 5 ≤ members ∧ includesExecutiveDirector)

/-- Section 182.0.2. Plan development must respect specified orientations and service standards. -/
def strategicPlanAccessibilityAlignment (a : Applicability) (institutionStrategicPlan followsProvincialRegionalOrientations respectsRecognizedServiceStandards : Prop) : Prop :=
  a.verified ∧ (institutionStrategicPlan ∧ followsProvincialRegionalOrientations ∧ respectsRecognizedServiceStandards)

/-- Section 182.0.3. Send strategic plan to agency. -/
def strategicPlanAgencyTransmission (a : Applicability) (strategicPlan sentToAgency : Prop) : Prop :=
  a.verified ∧ (strategicPlan ∧ sentToAgency)

/-- Section 182.0.4. Agency and institution discuss adjustments and agree on follow-up. -/
def strategicPlanReviewMeeting (a : Applicability) (agencyAndInstitutionMeet discussApplicableAdjustments agreeOnFollowUp : Prop) : Prop :=
  a.verified ∧ (agencyAndInstitutionMeet ∧ discussApplicableAdjustments ∧ agreeOnFollowUp)

/-- Section 182.1. Public institution must enter into management and accountability agreement with agency. -/
def publicInstitutionAccountabilityAgreementDuty (a : Applicability) (publicInstitution agreementWithAgency : Prop) : Prop :=
  a.verified ∧ (publicInstitution ∧ agreementWithAgency)

/-- Section 182.2. Agreement must include mission and strategy plus annual action plan. -/
def accountabilityAgreementMissionAndPlan (a : Applicability) (specifiesInstitutionMissionAndStrategicDirections containsAnnualActionPlan : Prop) : Prop :=
  a.verified ∧ (specifiesInstitutionMissionAndStrategicDirections ∧ containsAnnualActionPlan)

/-- Section 182.3. Agreement is public. -/
def accountabilityAgreementPublic (a : Applicability) (managementAndAccountabilityAgreement : Prop) : Prop :=
  a.verified ∧ (managementAndAccountabilityAgreement)

/-- Section 182.4. Executive director follows management and accountability agreement. -/
def executiveAccountabilityFollowThrough (a : Applicability) (executiveDirectorOfInstitutionUnderAgreement ensuresMissionAndStrategyFollowed : Prop) : Prop :=
  a.verified ∧ (executiveDirectorOfInstitutionUnderAgreement ∧ ensuresMissionAndStrategyFollowed)

/-- Section 182.5. Agency may supervise objective achievement after entering agreement. -/
def agencyAccountabilitySupervisionPower (a : Applicability) (agreementWithInstitutionInPlace supervisesAchievementOfAgreementObjectives : Prop) : Prop :=
  a.verified ∧ (agreementWithInstitutionInPlace ∧ supervisesAchievementOfAgreementObjectives)

/-- Section 182.6. Board may intervene when it finds director noncompliance. -/
def boardAccountabilityInterventionGate (a : Applicability) (boardConsidersExecutiveDirectorNoncompliantWithAgreement : Prop) : Prop :=
  a.verified ∧ (boardConsidersExecutiveDirectorNoncompliantWithAgreement)

/-- Section 182.7. Annual report measures results against strategic objectives. -/
def annualManagementReportResults (a : Applicability) (annualManagementReport presentsResultsAgainstStrategicObjectives : Prop) : Prop :=
  a.verified ∧ (annualManagementReport ∧ presentsResultsAgainstStrategicObjectives)

/-- Section 182.8. Management report replaces activity report if it includes required information. -/
def managementReportReplacesActivityReport (a : Applicability) (annualManagementReport containsRequiredSection278Information : Prop) : Prop :=
  a.verified ∧ (annualManagementReport ∧ containsRequiredSection278Information)

/-- Section 182.9. Institution publishes annual management report online. -/
def managementReportWebPublication (a : Applicability) (institutionPreparedAnnualManagementReport postsOnInstitutionWebsite : Prop) : Prop :=
  a.verified ∧ (institutionPreparedAnnualManagementReport ∧ postsOnInstitutionWebsite)

/-- Section 182.10. Institution must maintain public service information website. -/
def institutionServicesWebsite (a : Applicability) (institution websiteInformsPublicOfServicesOffered : Prop) : Prop :=
  a.verified ∧ (institution ∧ websiteInformsPublicOfServicesOffered)

/-- Section 183. Institution must prepare organization plan describing administrative structure. -/
def institutionOrganizationPlanStructure (a : Applicability) (administrativeProfessionalScientificPlan describesInstitutionAdministrativeStructure : Prop) : Prop :=
  a.verified ∧ (administrativeProfessionalScientificPlan ∧ describesInstitutionAdministrativeStructure)

/-- Section 183.1. Institution plan must establish risk management committee. -/
def riskCommitteeOrganizationPlan (a : Applicability) (institutionOrganizationPlan providesForRiskManagementCommittee : Prop) : Prop :=
  a.verified ∧ (institutionOrganizationPlan ∧ providesForRiskManagementCommittee)

/-- Section 183.2. Risk committee promotes identification and analysis to protect patients. -/
def riskCommitteeAccidentAnalysisFunction (a : Applicability) (riskCommittee identifiesAndAnalysesIncidentsAndAccidentRisk forUserSafety : Prop) : Prop :=
  a.verified ∧ (riskCommittee ∧ identifiesAndAnalysesIncidentsAndAccidentRisk ∧ forUserSafety)

/-- Section 183.3. Covered good-faith response classification for risk-management safeguards. -/
def goodFaithRiskManagementResponseGate (a : Applicability) (providedAnswerOrInformationInRiskManagement suppliedInGoodFaith : Prop) : Prop :=
  a.verified ∧ (providedAnswerOrInformationInRiskManagement ∧ suppliedInGoodFaith)

/-- Section 183.4. Committee records and minutes subject to statutory confidentiality despite access legislation. -/
def riskCommitteeRecordsConfidentialityGate (a : Applicability) (recordOrMinutesOfRiskManagementCommittee : Prop) : Prop :=
  a.verified ∧ (recordOrMinutesOfRiskManagementCommittee)

/-- Section 184. Hospital plan provides for clinical department and service formation. -/
def hospitalPlanContainsClinicalDepartments (a : Applicability) (hospitalOrganizationPlan establishesClinicalDepartmentsAndServices : Prop) : Prop :=
  a.verified ∧ (hospitalOrganizationPlan ∧ establishesClinicalDepartmentsAndServices)

/-- Section 185. Public hospital plan includes surgery and medical imaging among mandatory departments. -/
def publicHospitalPlanDepartmentGate (a : Applicability) (publicHospitalOrganizationPlan includesSurgeryDepartment includesMedicalImagingDepartment : Prop) : Prop :=
  a.verified ∧ (publicHospitalOrganizationPlan ∧ includesSurgeryDepartment ∧ includesMedicalImagingDepartment)

/-- Section 185.1. Hospital plan requires central access management for specialized and superspecialized services. -/
def hospitalAccessMechanismRequirement (a : Applicability) (hospitalOrganizationPlan providesCentralAccessMechanismForSpecializedServices : Prop) : Prop :=
  a.verified ∧ (hospitalOrganizationPlan ∧ providesCentralAccessMechanismForSpecializedServices)

/-- Section 186. Plans for listed centre types specify physician and dentist counts. -/
def specifiedCentrePlanProfessionalCount (a : Applicability) (communityRehabilitationOrLongTermCarePlan specifiesRequiredPhysicianAndDentistCounts : Prop) : Prop :=
  a.verified ∧ (communityRehabilitationOrLongTermCarePlan ∧ specifiesRequiredPhysicianAndDentistCounts)

/-- Section 187. Organization plan includes all elements required by applicable statute and regulation. -/
def institutionPlanIncorporatesRequiredElements (a : Applicability) (institutionOrganizationPlan includesElementsRequiredByStatuteOrListedRegulation : Prop) : Prop :=
  a.verified ∧ (institutionOrganizationPlan ∧ includesElementsRequiredByStatuteOrListedRegulation)

/-- Section 188. Ordinary qualifying professions for head of hospital clinical department. -/
def ordinaryClinicalDepartmentHeadQualifications (a : Applicability) (clinicalDepartmentNotLabMedicine physician dentist pharmacist : Prop) : Prop :=
  a.verified ∧ (clinicalDepartmentNotLabMedicine ∧ (physician ∨ dentist ∨ pharmacist))

/-- Section 189. Coordinate covered professional activity subject to statutory responsibilities. -/
def departmentHeadCoordinatesProfessionalActivity (a : Applicability) (clinicalDepartmentHead underProfessionalServicesDirector coordinatesMedicalDentalAndPharmaceuticalActivities : Prop) : Prop :=
  a.verified ∧ (clinicalDepartmentHead ∧ underProfessionalServicesDirector ∧ coordinatesMedicalDentalAndPharmaceuticalActivities)

/-- Section 190. Head accountable to relevant professional council for supervising practice. -/
def departmentHeadProfessionalPracticeAccountability (a : Applicability) (clinicalDepartmentHead reportsToProfessionalCouncil onProfessionalPracticeSupervision : Prop) : Prop :=
  a.verified ∧ (clinicalDepartmentHead ∧ reportsToProfessionalCouncil ∧ onProfessionalPracticeSupervision)

/-- Section 191. Prohibit exclusive reservation of beds for practitioner’s patients. -/
def namedPractitionerBedReservationBar (a : Applicability) (bedReservedForPatientsOfSpecificPhysicianOrDentist : Prop) : Prop :=
  a.verified ∧ (bedReservedForPatientsOfSpecificPhysicianOrDentist)

/-- Section 192. Rules on clinical resource use come into force after board approval. -/
def resourceUseRulesBoardApproval (a : Applicability) (clinicalResourceUseRules boardApproved : Prop) : Prop :=
  a.verified ∧ (clinicalResourceUseRules ∧ boardApproved)

/-- Section 192.0.1. Apply sections 189–192 to public health department head with adaptations. -/
def publicHealthDepartmentImportedRules (a : Applicability) (hospitalFormsPublicHealthClinicalDepartment drawsRuleFrom189Through192 : Prop) : Prop :=
  a.verified ∧ (hospitalFormsPublicHealthClinicalDepartment ∧ drawsRuleFrom189Through192)

/-- Section 192.1. Board establishes expertise and experience profile for appointment. -/
def executiveDirectorAppointmentProfileDuty (a : Applicability) (publicInstitutionBoard preparesExpertiseAndExperienceProfile : Prop) : Prop :=
  a.verified ∧ (publicInstitutionBoard ∧ preparesExpertiseAndExperienceProfile)

/-- Section 193. Director appointment by board on committee recommendation. -/
def publicInstitutionExecutiveAppointmentGate (a : Applicability) (boardAppointsExecutiveDirector selectionCommitteeRecommended : Prop) : Prop :=
  a.verified ∧ (boardAppointsExecutiveDirector ∧ selectionCommitteeRecommended)

/-- Section 193.0.1. Director serves each institution administered by shared board. -/
def sharedBoardExecutiveDirection (a : Applicability) (boardAdministersMultipleInstitutions executiveDirectorOfBoardInstitutions : Prop) : Prop :=
  a.verified ∧ (boardAdministersMultipleInstitutions ∧ executiveDirectorOfBoardInstitutions)

/-- Section 194. Director administers and operates covered institutions under board authority. -/
def executiveDirectorAdministrationResponsibility (a : Applicability) (executiveDirector underAuthorityOfBoard administersBoardInstitutions : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ underAuthorityOfBoard ∧ administersBoardInstitutions)

/-- Section 195. Executive director oversees coordination of clinical activities. -/
def executiveDirectorClinicalCoordinationDuty (a : Applicability) (executiveDirector ensuresCoordinationOfClinicalActivity : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ ensuresCoordinationOfClinicalActivity)

/-- Section 196. Director ensures shared board decision follow-up. -/
def sharedBoardDecisionFollowUpDuty (a : Applicability) (executiveDirector boardGovernsSeveralInstitutions decisionRequiresFollowUp : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ boardGovernsSeveralInstitutions ∧ decisionRequiresFollowUp)

/-- Section 197. Conflicting enterprise interests prohibited under pain of forfeiture. -/
def executiveDirectorConflictBar (a : Applicability) (executiveDirector directOrIndirectEnterpriseInterest personalInterestConflicts : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ directOrIndirectEnterpriseInterest ∧ personalInterestConflicts)

/-- Section 198. Written pecuniary interests disclosure due within 60 days of appointment. -/
def executiveFinancialDisclosureDeadline (a : Applicability) (appointmentDay filingDay : Nat) (writtenStatementOfCoveredPecuniaryInterests : Prop) : Prop :=
  a.verified ∧ (writtenStatementOfCoveredPecuniaryInterests ∧ appointmentDay ≤ filingDay ∧ filingDay ≤ appointmentDay + 60)

/-- Section 199. Exclusive devotion requirement applies absent statutory exception. -/
def executiveDirectorExclusivityPrerequisite (a : Applicability) (executiveDirector outsideWorkOrOffice statutoryException : Prop) : Prop :=
  a.verified ∧ (executiveDirector ∧ outsideWorkOrOffice ∧ ¬ statutoryException)

/-- Section 200. Board must suspend without pay or institute forfeiture measures on verified violation. -/
def executiveExclusivityEnforcement (a : Applicability) (boardAscertainsViolationOf199 : Prop) : Prop :=
  a.verified ∧ (boardAscertainsViolationOf199)

/-- Section 201. Appointment and dismissal require purpose-specific meeting and statutory voting threshold. -/
def executiveAppointmentOrDismissalVoteGate (a : Applicability) (votesFor members : Nat) (resolution adoptedAtMeetingCalledForThatPurpose : Prop) : Prop :=
  a.verified ∧ (resolution ∧ adoptedAtMeetingCalledForThatPurpose ∧ 2 * members ≤ 3 * votesFor)

/-- Section 202. Covered institutions appoint physician as professional services director. -/
def professionalServicesDirectorAppointment (a : Applicability) (institutionOperatesHospitalOrIsLocalAuthority appointedDirectorIsPhysician : Prop) : Prop :=
  a.verified ∧ (institutionOperatesHospitalOrIsLocalAuthority ∧ appointedDirectorIsPhysician)

/-- Section 203. Director coordinates activities within plan and executive authority. -/
def professionalServicesDirectorCoordination (a : Applicability) (directorOfProfessionalServices underExecutiveDirector followsOrganizationPlan : Prop) : Prop :=
  a.verified ∧ (directorOfProfessionalServices ∧ underExecutiveDirector ∧ followsOrganizationPlan)

/-- Section 204. Additional statutory functions attach to first-paragraph professional services director. -/
def hospitalDirectorAdditionalFunctionsGate (a : Applicability) (directorUnder202FirstParagraph : Prop) : Prop :=
  a.verified ∧ (directorUnder202FirstParagraph)

/-- Section 204.1. Trigger for covered director’s statutory actions on notification of potential donor death. -/
def donorNotificationLegalGate (a : Applicability) (informedOfImminentOrRecentDeathOfPotentialDonor coveredHospitalDirector : Prop) : Prop :=
  a.verified ∧ (informedOfImminentOrRecentDeathOfPotentialDonor ∧ coveredHospitalDirector)

end QuebecLaw.InuitNaskapiHealthServices.Provisions211To315
