import Std

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions951To1060

/-- S-4.2, s. 530.0.6. Models transfer of section 60 complaints to the local authority. -/
def agencyComplaintTransfers (verifiedApplicableVersionAndTerritory : Prop)
    (transitionOrderApplies submittedToAgencyUnder60 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (transitionOrderApplies ∧ submittedToAgencyUnder60)

/-- S-4.2, s. 530.0.7. Models ancillary transfer measures by order in council. -/
def orderMayProvideOtherTransferMeasure (verifiedApplicableVersionAndTerritory : Prop)
    (orderUnder530_0_1 measureNecessaryForCompleteTransfer : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (orderUnder530_0_1 ∧ measureNecessaryForCompleteTransfer)

/-- S-4.2, s. 530.0.8. Models qualified substitution of the local authority for a reference to the agency. -/
def referenceToAgencySubstituted (verifiedApplicableVersionAndTerritory : Prop)
    (agencyReference contraryContext orderAllows : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agencyReference ∧ ¬ contraryContext ∧ orderAllows)

/-- S-4.2, s. 530.1. Models the head-office criterion for Part IV.1. -/
def nunavikInstitutionTerritorialGate (verifiedApplicableVersionAndTerritory : Prop)
    (headOfficeInV6_1Section2Territory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (headOfficeInV6_1Section2Territory)

/-- S-4.2, s. 530.2. Models residual application of institutional or agency provisions. -/
def nunavikGeneralProvisionsApply (verifiedApplicableVersionAndTerritory : Prop)
    (institutionOrRegionalBoard underPartIV_1 specialRuleDisplaces : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionOrRegionalBoard ∧ underPartIV_1 ∧ ¬ specialRuleDisplaces)

/-- S-4.2, s. 530.2.1. Models the exclusion of the two listed provisions. -/
def nunavikSectionDisapplied (verifiedApplicableVersionAndTerritory : Prop)
    (underPartIV_1 : Prop) (sectionLabel : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (underPartIV_1 ∧ (sectionLabel = "185" ∨ sectionLabel = "433.3"))

/-- S-4.2, s. 530.3. Models the territorial scope of the government’s subdivision authority. -/
def nunavikSectorSubdivision (verifiedApplicableVersionAndTerritory : Prop)
    (territoryUnderPartIV_1 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (territoryUnderPartIV_1)

/-- S-4.2, s. 530.5. Models the additional complaint route concerning outside institutions. -/
def outsideInstitutionComplaintRoute (verifiedApplicableVersionAndTerritory : Prop)
    (filedWithNunavikInstitution serviceComplaintAgainstOutsideInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (filedWithNunavikInstitution ∧ serviceComplaintAgainstOutsideInstitution)

/-- S-4.2, s. 530.5.1. Models the occupational and practice-location conditions for appointments. -/
def reviewCommitteeProfessionGate (verifiedApplicableVersionAndTerritory : Prop)
    (physicianDentistOrPharmacist practisesAtCentreOperatedByInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (physicianDentistOrPharmacist ∧ practisesAtCentreOperatedByInstitution)

/-- S-4.2, s. 530.7. Models the user’s right to refer the matter to the Ombudsman. -/
def ombudsmanEscalation (verifiedApplicableVersionAndTerritory : Prop)
    (complaintUnder530_5 disagreesWithConclusions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (complaintUnder530_5 ∧ disagreesWithConclusions)

/-- S-4.2, s. 530.8. Models the residential, provider and head-office gate for the complaint route. -/
def residentComplaintGate (verifiedApplicableVersionAndTerritory : Prop)
    (residentInPartTerritory usesCoveredOrganizationOrLodging statutoryHeadOfficeCondition : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (residentInPartTerritory ∧ usesCoveredOrganizationOrLodging ∧ statutoryHeadOfficeCondition)

/-- S-4.2, s. 530.9. Models when the Ombudsman requires a government-appointed assistant. -/
def ombudsmanMustHaveAppointedAssistant (verifiedApplicableVersionAndTerritory : Prop)
    (examinesComplaint agreementBeneficiary residentInTerritory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (examinesComplaint ∧ agreementBeneficiary ∧ residentInTerritory)

/-- S-4.2, s. 530.10. Models consultations before the mandate to assist and accompany complainants. -/
def complaintAssistanceMandateProcess (verifiedApplicableVersionAndTerritory : Prop)
    (consultedRegionalBoard consultedUsersCommittees consultedInterestedAssociations : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (consultedRegionalBoard ∧ consultedUsersCommittees ∧ consultedInterestedAssociations)

/-- S-4.2, s. 530.11. Models which institutions require a board of directors. -/
def nunavikInstitutionBoardRequired (verifiedApplicableVersionAndTerritory : Prop)
    (headOfficeInTerritory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (headOfficeInTerritory)

/-- S-4.2, s. 530.12. Models the Minister’s authority to permit a child and youth protection centre. -/
def youthProtectionCentrePermission (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnderPartIV_1 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnderPartIV_1)

/-- S-4.2, s. 530.13. Models the village representative branch of institutional boards. -/
def villageElectedBoardMember (verifiedApplicableVersionAndTerritory : Prop)
    (villageWithinHeadOfficeSector electedByVillageInhabitants : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (villageWithinHeadOfficeSector ∧ electedByVillageInhabitants)

/-- S-4.2, s. 530.14. Models triennial elections in October. -/
def regularInstitutionElectionTiming (verifiedApplicableVersionAndTerritory : Prop)
    (elapsedYears electionMonth : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (elapsedYears = 3 ∧ electionMonth = 10)

/-- S-4.2, s. 530.15. Models the fallback appointment by 31 December of the qualifying year. -/
def regionalBoardFillsMissingElection (verifiedApplicableVersionAndTerritory : Prop)
    (electionOrAppointmentMissing : Prop) (appointmentDate yearEndDate : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (electionOrAppointmentMissing ∧ appointmentDate ≤ yearEndDate)

/-- S-4.2, s. 530.16. Models standing to contest or seek annulment before the tribunal. -/
def electionContestStanding (verifiedApplicableVersionAndTerritory : Prop)
    (interestedPerson electionHeldUnder530_13 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (interestedPerson ∧ electionHeldUnder530_13)

/-- S-4.2, s. 530.17. Models the only permitted capacity for election to the person’s own institution’s board. -/
def employeeElectionCapacity (verifiedApplicableVersionAndTerritory : Prop)
    (employeeOrPractitioner sameInstitution electedInThatCapacity : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (employeeOrPractitioner ∧ sameInstitution ∧ electedInThatCapacity)

/-- S-4.2, s. 530.18. Models the post-selection vacancy and replacement requirements. -/
def vacancyReplacementResolution (verifiedApplicableVersionAndTerritory : Prop)
    (postElectionOrAppointmentVacancy replacedByResolution sameQualifications regionalBoardNotified : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (postElectionOrAppointmentVacancy ∧ replacedByResolution ∧ sameQualifications ∧ regionalBoardNotified)

/-- S-4.2, s. 530.19. Models the emergency and two-thirds gate for remote attendance. -/
def institutionEmergencyRemoteMeeting (verifiedApplicableVersionAndTerritory : Prop)
    (emergency oralCommunicationAmongAll : Prop) (agreeingMembers totalMembers : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (emergency ∧ oralCommunicationAmongAll ∧ 0 < totalMembers ∧ 2 * totalMembers ≤ 3 * agreeingMembers)

/-- S-4.2, s. 530.20. Models compensation for income lost due to attendance. -/
def boardMemberIncomeLossCompensation (verifiedApplicableVersionAndTerritory : Prop)
    (lossCausedByBoardAttendance byLawConditionsMet : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (lossCausedByBoardAttendance ∧ byLawConditionsMet)

/-- S-4.2, s. 530.21. Models the five-meeting annual minimum. -/
def institutionAnnualMeetingMinimum (verifiedApplicableVersionAndTerritory : Prop)
    (meetings : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (5 ≤ meetings)

/-- S-4.2, s. 530.21.1. Models the prescribed watchdog committee member. -/
def watchdogCommitteeMember (verifiedApplicableVersionAndTerritory : Prop)
    (electedUnder530_13Paragraph3 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (electedUnder530_13Paragraph3)

/-- S-4.2, s. 530.23. Models the exception to establishing the nursing assistants committee. -/
def nursingAssistantsCommitteeNotRequired (verifiedApplicableVersionAndTerritory : Prop)
    (nursesCouncilEstablishedUnder219 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (nursesCouncilEstablishedUnder219)

/-- S-4.2, s. 530.24. Models the eligibility rule with profession exclusions and the conditional nurse exclusion. -/
def multidisciplinaryCouncilMember (verifiedApplicableVersionAndTerritory : Prop)
    (directHealthSocialResearchOrTeachingDuties excludedProfessional nurse nursesCouncilExists : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (directHealthSocialResearchOrTeachingDuties ∧ ¬ excludedProfessional ∧ ¬ (nurse ∧ nursesCouncilExists))

/-- S-4.2, s. 530.25. Models the statutorily designated board name. -/
def nunavikRegionalBoardName (verifiedApplicableVersionAndTerritory : Prop)
    (boardName : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (boardName = "Nunavik Regional Board of Health and Social Services")

/-- S-4.2, s. 530.26. Models the specified nonapplying regional commission sections. -/
def regionalCommissionDisapplication (verifiedApplicableVersionAndTerritory : Prop)
    (commissionProvision : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (commissionProvision ∈ ["370.1", "370.2", "370.3", "370.4", "370.5", "370.6", "370.7", "370.8"])

/-- S-4.2, s. 530.27. Models the annual public meeting and the board’s presentation duties. -/
def regionalPublicMeeting (verifiedApplicableVersionAndTerritory : Prop)
    (publicInvited prioritiesPresented annualReportPresented : Prop) (annualPublicMeetings : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (annualPublicMeetings = 1 ∧ publicInvited ∧ prioritiesPresented ∧ annualReportPresented)

/-- S-4.2, s. 530.28. Models the emergency and two-thirds gate for regional-board remote attendance. -/
def regionalEmergencyRemoteMeeting (verifiedApplicableVersionAndTerritory : Prop)
    (emergency oralCommunicationAmongAll : Prop) (agreeingMembers totalMembers : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (emergency ∧ oralCommunicationAmongAll ∧ 0 < totalMembers ∧ 2 * totalMembers ≤ 3 * agreeingMembers)

/-- S-4.2, s. 530.29. Models extension of section 530.20 to regional board members. -/
def regionalBoardCompensationRuleApplies (verifiedApplicableVersionAndTerritory : Prop)
    (memberOfRegionalBoardOfDirectors : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (memberOfRegionalBoardOfDirectors)

/-- S-4.2, s. 530.30. Models the appointment of village representatives. -/
def northernVillageRegionalRepresentative (verifiedApplicableVersionAndTerritory : Prop)
    (villageWithin530_1Territory appointedByVillage : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (villageWithin530_1Territory ∧ appointedByVillage)

/-- S-4.2, s. 530.31. Models the required triennial November appointment schedule. -/
def regionalAppointmentsSchedule (verifiedApplicableVersionAndTerritory : Prop)
    (elapsedYears appointmentMonth : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (elapsedYears = 3 ∧ appointmentMonth = 11)

/-- S-4.2, s. 530.31.1. Models the bar on electing the executive director chair or vice-chair. -/
def regionalExecutiveChairBar (verifiedApplicableVersionAndTerritory : Prop)
    (regionalExecutiveDirector chairOrViceChairElection : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalExecutiveDirector ∧ chairOrViceChairElection)

/-- S-4.2, s. 530.31.2. Models who appoints the regional executive director. -/
def regionalExecutiveAppointmentAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (regionalBoardDirectorsAppoint : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalBoardDirectorsAppoint)

/-- S-4.2, s. 530.31.2.1. Models the selection pool for the three other members under section 412.2. -/
def otherCommitteeMemberEligibility (verifiedApplicableVersionAndTerritory : Prop)
    (appointedUnder530_30Paragraphs1To3 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (appointedUnder530_30Paragraphs1To3)

/-- S-4.2, s. 530.31.3. Models the executive director’s management scope and board-facing duties. -/
def regionalExecutiveOperationalDuties (verifiedApplicableVersionAndTerritory : Prop)
    (actsWithinByLaws underBoardAuthority implementsBoardDecisions suppliesNeededInformation : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (actsWithinByLaws ∧ underBoardAuthority ∧ implementsBoardDecisions ∧ suppliesNeededInformation)

/-- S-4.2, s. 530.31.4. Models the incorporated integer-numbered executive director provisions. -/
def regionalExecutiveIncorporatedSections (verifiedApplicableVersionAndTerritory : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (197 ≤ sectionNumber ∧ sectionNumber ≤ 200)

/-- S-4.2, s. 530.33. Models the continuance and legal status from 1 May 1995, with YYYYMMDD dates. -/
def continuanceOfNunavikInstitutions (verifiedApplicableVersionAndTerritory : Prop)
    (legalPersonUnderS5 headOfficeInTerritory : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (legalPersonUnderS5 ∧ headOfficeInTerritory ∧ 19950501 ≤ date)

/-- S-4.2, s. 530.34. Models the gateway for the continued institution’s hospital mission. -/
def shortTermHospitalContinuanceMission (verifiedApplicableVersionAndTerritory : Prop)
    (continuedInstitution operatedShortTermHospital ministerDeterminedSection85Class : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (continuedInstitution ∧ operatedShortTermHospital ∧ ministerDeterminedSection85Class)

/-- S-4.2, s. 530.35. Models the deemed residential and long-term care mission. -/
def longTermHospitalContinuanceMission (verifiedApplicableVersionAndTerritory : Prop)
    (continuedInstitution operatedLongTermHospital : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (continuedInstitution ∧ operatedLongTermHospital)

/-- S-4.2, s. 530.36. Models the gateway for continued rehabilitation mission. -/
def rehabilitationContinuanceMission (verifiedApplicableVersionAndTerritory : Prop)
    (continuedInstitution operatedReceptionAndRehabilitationCentre ministerDeterminedSection86Class : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (continuedInstitution ∧ operatedReceptionAndRehabilitationCentre ∧ ministerDeterminedSection86Class)

/-- S-4.2, s. 530.37. Models deeming of the child and youth protection mission. -/
def socialServiceContinuanceMission (verifiedApplicableVersionAndTerritory : Prop)
    (continuedInstitution operatedSocialServiceCentre : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (continuedInstitution ∧ operatedSocialServiceCentre)

/-- S-4.2, s. 530.38. Models the trigger to issue supplementary letters patent. -/
def supplementaryLettersPatentRequired (verifiedApplicableVersionAndTerritory : Prop)
    (modificationConsequentOn530_34To530_37 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (modificationConsequentOn530_34To530_37)

/-- S-4.2, s. 530.39. Models the transition from predecessor boards on 1 May 1995, in YYYYMMDD format. -/
def firstNewBoardGoverns (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnder530_33 : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnder530_33 ∧ 19950501 ≤ date)

/-- S-4.2, s. 530.40. Models responsibility for preparing and submitting the integration plan. -/
def officerIntegrationPlan (verifiedApplicableVersionAndTerritory : Prop)
    (jointRegionalBoardAndKativikPlan conformsToMinisterConditions submittedForApproval : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (jointRegionalBoardAndKativikPlan ∧ conformsToMinisterConditions ∧ submittedForApproval)

/-- S-4.2, s. 530.41. Models scope of the Minister’s dispute resolution, excluding the certified employee branch. -/
def ministerMayResolveTransferDispute (verifiedApplicableVersionAndTerritory : Prop)
    (regionalBoardKativikDispute certifiedAssociationEmployeeTransferDispute : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalBoardKativikDispute ∧ ¬ certifiedAssociationEmployeeTransferDispute)

/-- S-4.2, s. 530.42. Models the statutory cessation from 1 May 1995 using YYYYMMDD dates. -/
def formerCouncilCessation (verifiedApplicableVersionAndTerritory : Prop)
    (councilEstablishedUnderS5 inExistenceApril30_1995 : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (councilEstablishedUnderS5 ∧ inExistenceApril30_1995 ∧ 19950501 ≤ date)

/-- S-4.2, s. 530.43. Models the historical territorial description and two exclusions in Part IV.2. -/
def historicalNordDuQuebecScope (verifiedApplicableVersionAndTerritory : Prop)
    (inNordDuQuebec inKativikTerritory inCreeBoardTerritory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (inNordDuQuebec ∧ ¬ inKativikTerritory ∧ ¬ inCreeBoardTerritory)

/-- S-4.2, s. 530.44. Models the historical one-institution rule for head offices. -/
def historicalSinglePublicInstitution (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitutionsHeadquarteredInTerritory : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitutionsHeadquarteredInTerritory = 1)

/-- S-4.2, s. 530.45. Models agency deeming during exercise of Part IV.2 powers. -/
def historicalInstitutionActsAsAgency (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnderPartIV_2 exercisesSpecialPartAuthority : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnderPartIV_2 ∧ exercisesSpecialPartAuthority)

/-- S-4.2, s. 530.46. Models application of ordinary institution provisions subject to special rules. -/
def historicalPublicRulesApply (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnderPartIV_2 publicInstitutionProvision contrarySpecialProvision : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnderPartIV_2 ∧ publicInstitutionProvision ∧ ¬ contrarySpecialProvision)

/-- S-4.2, s. 530.48. Models the mandatory filing destination for covered complaints. -/
def historicalComplaintFilingInstitution (verifiedApplicableVersionAndTerritory : Prop)
    (complaintUnder60 submittedToPartIV_2Institution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (complaintUnder60 ∧ submittedToPartIV_2Institution)

/-- S-4.2, s. 530.49. Models the institution’s reporting duties to the Minister. -/
def historicalReportToMinister (verifiedApplicableVersionAndTerritory : Prop)
    (reportUnder76_10 sentToMinister includes76_11Items : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (reportUnder76_10 ∧ sentToMinister ∧ includes76_11Items)

/-- S-4.2, s. 530.50. Models the exception to the institution’s assumed agency responsibilities. -/
def historicalInstitutionAgencyResponsibility (verifiedApplicableVersionAndTerritory : Prop)
    (agencyResponsibilityUnder340 mustBeExercisedForOtherInstitutions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agencyResponsibilityUnder340 ∧ ¬ mustBeExercisedForOtherInstitutions)

/-- S-4.2, s. 530.50.1. Models the set of forum provisions in which the institution replaces the agency. -/
def historicalPeoplesForumAgencyReference (verifiedApplicableVersionAndTerritory : Prop)
    (provision : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (provision ∈ ["343.1", "343.2", "343.3", "343.4", "343.5", "343.6"])

/-- S-4.2, s. 530.51. Models the two parts of the institutional user-information duty. -/
def historicalRegionalUserInformation (verifiedApplicableVersionAndTerritory : Prop)
    (servicesIdentified rightsRecoursesAndObligationsShared : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (servicesIdentified ∧ rightsRecoursesAndObligationsShared)

/-- S-4.2, s. 530.52. Models the ministerial-approval submission requirement. -/
def historicalParametersMinisterApproval (verifiedApplicableVersionAndTerritory : Prop)
    (parametersUnder105SecondParagraph submittedToMinisterForApproval : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (parametersUnder105SecondParagraph ∧ submittedToMinisterForApproval)

/-- S-4.2, s. 530.53. Models the institution’s scope of assumed coordination and associated responsibilities. -/
def historicalAgencyCoordinationScope (verifiedApplicableVersionAndTerritory : Prop)
    (communityOrganizationActivity specificMedicalActivity coveredBy353 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (communityOrganizationActivity ∨ specificMedicalActivity ∨ coveredBy353)

/-- S-4.2, s. 530.54. Models the two required considerations for service-access mechanisms. -/
def historicalAccessMechanismsAccountForLanguage (verifiedApplicableVersionAndTerritory : Prop)
    (accessMechanism considersSocioculturalCharacteristics considersLinguisticCharacteristics : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (accessMechanism ∧ considersSocioculturalCharacteristics ∧ considersLinguisticCharacteristics)

/-- S-4.2, s. 530.55. Models the regional capacity constraint on resource development. -/
def historicalRegionalResourceDevelopment (verifiedApplicableVersionAndTerritory : Prop)
    (intermediateOrFamilyResource compatibleWithRegionalCapacity : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (intermediateOrFamilyResource ∧ compatibleWithRegionalCapacity)

/-- S-4.2, s. 530.56. Models the administrative daily monitoring obligation. -/
def historicalEmergencyDailyMonitoring (verifiedApplicableVersionAndTerritory : Prop)
    (implementedRegionalSystem monitorsDaily monitorsRegistrationsAdmissionsTransfersAmbulance : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (implementedRegionalSystem ∧ monitorsDaily ∧ monitorsRegistrationsAdmissionsTransfersAmbulance)

/-- S-4.2, s. 530.57. Models the institution’s duty to establish the list under the incorporated rules. -/
def historicalSpecificMedicalActivitiesList (verifiedApplicableVersionAndTerritory : Prop)
    (establishedList compliedWith361And361_1 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (establishedList ∧ compliedWith361And361_1)

/-- S-4.2, s. 530.58.1. Models the institution’s nursing council taking on the designated regional commission functions. -/
def historicalNursingCouncilCommissionDuties (verifiedApplicableVersionAndTerritory : Prop)
    (institutionCouncilOfNurses : Prop) (sectionLabel : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionCouncilOfNurses ∧ sectionLabel = "370.3")

/-- S-4.2, s. 530.58.2. Models the institution’s multidisciplinary council taking on the designated regional commission functions. -/
def historicalMultidisciplinaryCouncilCommissionDuties (verifiedApplicableVersionAndTerritory : Prop)
    (institutionMultidisciplinaryCouncil : Prop) (sectionLabel : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionMultidisciplinaryCouncil ∧ sectionLabel = "370.7")

/-- S-4.2, s. 530.59. Models the alternative agreement route in lieu of establishing a directorate. -/
def historicalInstitutionPublicHealthAgreement (verifiedApplicableVersionAndTerritory : Prop)
    (agreementWithAgency agencyPublicHealthDirectorAssumesResponsibilities : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agreementWithAgency ∧ agencyPublicHealthDirectorAssumesResponsibilities)

/-- S-4.2, s. 530.60. Models the institutional plan’s governing conditions and implementation duty. -/
def historicalHumanResourcesPlanDuties (verifiedApplicableVersionAndTerritory : Prop)
    (consistentWithMinisterOrientationsAndPolicies cooperatedWithRelevantOrganizations seesToImplementation : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (consistentWithMinisterOrientationsAndPolicies ∧ cooperatedWithRelevantOrganizations ∧ seesToImplementation)

/-- S-4.2, s. 530.61. Models the assumption of the agency’s regional staffing plan function. -/
def historicalMedicalStaffingPlanAgencyFunction (verifiedApplicableVersionAndTerritory : Prop)
    (functionConcerningMedicalStaffingPlanUnder377 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (functionConcerningMedicalStaffingPlanUnder377)

/-- S-4.2, s. 530.61.1. Models the list of incorporated management and reporting sections. -/
def historicalReportingSectionsIncorporated (verifiedApplicableVersionAndTerritory : Prop)
    (sectionLabel : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (sectionLabel ∈ ["385.1", "385.2", "385.3", "385.4", "385.5", "385.6", "385.7", "385.8", "385.10"])

/-- S-4.2, s. 530.62. Models ministerial appointment to the replacement executive position. -/
def historicalCeoAppointment (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnderPartIV_2 ministerAppointedPresidentExecutiveDirector : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnderPartIV_2 ∧ ministerAppointedPresidentExecutiveDirector)

/-- S-4.2, s. 530.63. Models the four specifically named provisions applied to the president and executive director. -/
def historicalCeoNamedSections (verifiedApplicableVersionAndTerritory : Prop)
    (presidentExecutiveDirector : Prop) (sectionLabel : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (presidentExecutiveDirector ∧ sectionLabel ∈ ["399", "400", "403", "413.1"])

/-- S-4.2, s. 530.64. Models the three substitutions of the Minister for the agency. -/
def historicalMinisterReplacesAgency (verifiedApplicableVersionAndTerritory : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (sectionNumber ∈ [129, 147, 156])

/-- S-4.2, s. 530.73. Models transmission of the specified agreement. -/
def historicalSection108AgreementTransmission (verifiedApplicableVersionAndTerritory : Prop)
    (institutionAgreementUnder108 sentToMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionAgreementUnder108 ∧ sentToMinister)

/-- S-4.2, s. 530.74. Models transmission of the specified contract. -/
def historicalSection110ContractTransmission (verifiedApplicableVersionAndTerritory : Prop)
    (institutionContractUnder110ThirdParagraph sentToMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionContractUnder110ThirdParagraph ∧ sentToMinister)

/-- S-4.2, s. 530.75. Models the approved staffing plan continuing during review until a ministerial decision. -/
def historicalStaffingPlanPendingReview (verifiedApplicableVersionAndTerritory : Prop)
    (ministerApprovedSpecifiedOrganizationPlanPart reviewPending ministerDecisionIssued : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerApprovedSpecifiedOrganizationPlanPart ∧ reviewPending ∧ ¬ ministerDecisionIssued)

/-- S-4.2, s. 530.75.1. Models the institution’s exclusion from section 185. -/
def historicalInstitutionSection185Exception (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnderPartIV_2 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnderPartIV_2)

/-- S-4.2, s. 530.76. Models who gives the authorization. -/
def historicalSection199MinisterAuthorization (verifiedApplicableVersionAndTerritory : Prop)
    (authorizationUnder199FourthParagraph ministerGivesAuthorization : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (authorizationUnder199FourthParagraph ∧ ministerGivesAuthorization)

/-- S-4.2, s. 530.77. Models transmission of the required report copy. -/
def historicalSection212ReportTransmission (verifiedApplicableVersionAndTerritory : Prop)
    (reportUnder212 copySentToMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (reportUnder212 ∧ copySentToMinister)

/-- S-4.2, s. 530.78. Models the two required notifications directed to the Minister. -/
def historicalMinisterNotifications (verifiedApplicableVersionAndTerritory : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (sectionNumber = 245 ∨ sectionNumber = 256)

/-- S-4.2, s. 530.78.1. Models the necessity-qualified contract particulars obligation. -/
def historicalMidwifeContractParticulars (verifiedApplicableVersionAndTerritory : Prop)
    (contractUnder259_2 necessaryForProperService containsSecondParagraph259_10Particulars : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (contractUnder259_2 ∧ (necessaryForProperService → containsSecondParagraph259_10Particulars))

/-- S-4.2, s. 530.79. Models the section 260 exception to disapplication of section 263. -/
def historicalSection263Application (verifiedApplicableVersionAndTerritory : Prop)
    (forPurposeOfSection260 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (forPurposeOfSection260)

/-- S-4.2, s. 530.80. Models the thirty-day outer tabling deadline using the applicable statutory anchor. -/
def historicalAnnualReportTablingDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (tablingDay receiptOrResumptionDay : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (tablingDay ≤ receiptOrResumptionDay + 30)

/-- S-4.2, s. 530.81. Models the required source of operating budget parameters. -/
def historicalOperatingBudgetParameters (verifiedApplicableVersionAndTerritory : Prop)
    (usesMinisterParameters : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (usesMinisterParameters)

/-- S-4.2, s. 530.82. Models authority to use intermediate resources to carry out a centre mission. -/
def historicalIntermediateResourceScope (verifiedApplicableVersionAndTerritory : Prop)
    (intermediateResource carriesOutMissionOfInstitutionCentre : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (intermediateResource ∧ carriesOutMissionOfInstitutionCentre)

/-- S-4.2, s. 530.83. Models the thirty-day notification period to the Minister. -/
def historicalSubsidyNotificationDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (decisionDay notifiedDay : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (decisionDay ≤ notifiedDay ∧ notifiedDay ≤ decisionDay + 30)

/-- S-4.2, s. 530.84. Models filing of the institution’s permit applications with the Minister. -/
def historicalPermitApplicationRecipient (verifiedApplicableVersionAndTerritory : Prop)
    (institutionPermitApplication sentToMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionPermitApplication ∧ sentToMinister)

/-- S-4.2, s. 530.85. Models the permitted recipients of the institutional allowance. -/
def historicalAllowanceRecipients (verifiedApplicableVersionAndTerritory : Prop)
    (privateNursingHomeOperator communityOrganization : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (privateNursingHomeOperator ∨ communityOrganization)

/-- S-4.2, s. 530.86. Models the funding sections that apply as if the institution were an agency. -/
def historicalFundingAsAgency (verifiedApplicableVersionAndTerritory : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (463 ≤ sectionNumber ∧ sectionNumber ≤ 465)

/-- S-4.2, s. 530.87. Models the requirement to prescribe a regional committee for the territory. -/
def historicalRegionalCommitteeMandate (verifiedApplicableVersionAndTerritory : Prop)
    (regulationUnder510 providesCommitteeForPartIV_2Territory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regulationUnder510 ∧ providesCommitteeForPartIV_2Territory)

/-- S-4.2, s. 530.88. Models the source of the institution’s assigned responsibilities. -/
def historicalPartThreePointOneFunctions (verifiedApplicableVersionAndTerritory : Prop)
    (agencyResponsibilityUnderPartIII_1 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agencyResponsibilityUnderPartIII_1)

/-- S-4.2, s. 530.89. Models the territorial and institutional gate for Part IV.3. -/
def naskapiInstitutionScope (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitution headOfficeOnIANLandsTransferredUnder92_92 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitution ∧ headOfficeOnIANLandsTransferredUnder92_92)

end QuebecLaw.InuitNaskapiHealthServices.Provisions951To1060
