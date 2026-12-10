namespace QuebecLaw.NationalStudentOmbudsman.Provisions001To026

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Appointment on ministerial recommendation, qualifications and five-year ceiling. -/
def nationalAppointment (c : Context) (governmentAppointed ministerRecommended educationKnowledge disputeResolutionKnowledge : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "1" ∧
    (governmentAppointed ∧ ministerRecommended ∧ educationKnowledge ∧ disputeResolutionKnowledge ∧ termYears ≤ 5)

/-- Section 2. Full-time exclusive exercise of office. -/
def nationalOfficeWorkStatus (c : Context) (exclusive fullTime : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (exclusive ∧ fullTime)

/-- Section 3. Holdover after term expiry. -/
def nationalHoldover (c : Context) (termExpired reappointedOrReplaced : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (termExpired ∧ ¬ reappointedOrReplaced)

/-- Section 4. Interim appointment from full-time regional ombudsmen. -/
def interimNationalAppointment (c : Context) (nationalAbsentUnableOrVacant ministerAppointed fullTimeRegional : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (nationalAbsentUnableOrVacant ∧ ministerAppointed ∧ fullTimeRegional)

/-- Section 5. Qualified appointment by Minister, five-year ceiling and exclusivity for full-time appointments. -/
def regionalAppointment (c : Context) (ministerAppointed declaredQualified prescribedProcess fullTime exclusive : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (ministerAppointed ∧ declaredQualified ∧ prescribedProcess ∧ (fullTime → exclusive) ∧ termYears ≤ 5)

/-- Section 6. Stakeholder consultation and designation by recommendation or fallback. -/
def selectionCommitteeDesignation (c : Context) (representativeOrganizationsConsulted englishAndIndigenousOrganizationsIncluded designatedFromRecommendations noRecommendationByDeadline notifiedBeforeFallbackDesignation : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (representativeOrganizationsConsulted ∧ englishAndIndigenousOrganizationsIncluded ∧ (designatedFromRecommendations ∨ (noRecommendationByDeadline ∧ notifiedBeforeFallbackDesignation)))

/-- Section 7. No remuneration unless the Minister’s exception applies. -/
def selectionCommitteeRemuneration (c : Context) (receivingRemuneration exceptionSetByMinister : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (receivingRemuneration → exceptionSetByMinister)

/-- Section 8. Protection from judicial proceedings for good-faith committee acts in office. -/
def selectionCommitteeGoodFaithProtection (c : Context) (committeeMember actInFunctions goodFaith : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (committeeMember ∧ actInFunctions ∧ goodFaith)

/-- Section 9. Disqualification categories for National and regional ombudsmen. -/
def ombudsmanConflictDisqualification (c : Context) (listedCentreRole listedPrivateInstitutionRole employmentByCoveredInstitution relativeOrSpouseOfListedRole : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (listedCentreRole ∨ listedPrivateInstitutionRole ∨ employmentByCoveredInstitution ∨ relativeOrSpouseOfListedRole)

/-- Section 10. Government fixes salary, employment conditions and applicable additional remuneration. -/
def governmentSetsOmbudsmanCompensation (c : Context) (salarySet employmentConditionsSet applicableAdditionalTermsSet : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (salarySet ∧ employmentConditionsSet ∧ applicableAdditionalTermsSet)

/-- Section 11. National coordination, distribution and supervision and regional compliance. -/
def regionalCoordinationAndCompliance (c : Context) (nationalCoordinatesDistributesSupervises regionalsFollowRelevantOrdersAndDirectives : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (nationalCoordinatesDistributesSupervises ∧ regionalsFollowRelevantOrdersAndDirectives)

/-- Section 12. Region assignment, Québec-wide coverage and selected multi-region limit. -/
def regionalAssignmentCoverage (c : Context) (allRegionalsAssigned allQuebecServed multiRegionAssignment partTime : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (allRegionalsAssigned ∧ allQuebecServed ∧ (multiRegionAssignment → partTime))

/-- Section 13. National office staffing under Public Service Act. -/
def nationalPersonnelAppointment (c : Context) (appointedUnderPublicServiceAct : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (appointedUnderPublicServiceAct)

/-- Section 14. Head office location determination and Gazette notices. -/
def nationalHeadOfficeNotice (c : Context) (governmentDeterminedLocation noticeOfLocationAndChangesPublished : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (governmentDeterminedLocation ∧ noticeOfLocationAndChangesPublished)

/-- Section 15. Regional office provided independently of covered premises. -/
def regionalOfficeAccommodation (c : Context) (officeProvided onCentreOrPrivateInstitutionPremises : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (officeProvided ∧ ¬ onCentreOrPrivateInstitutionPremises)

/-- Section 16. Definition of parent including de facto custody unless authority holder objects. -/
def statutoryParent (c : Context) (parentalAuthority deFactoCustody authorityHolderObjects : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (parentalAuthority ∨ (deFactoCustody ∧ ¬ authorityHolderObjects))

/-- Section 17. National implementation, information and regional training duties. -/
def nationalComplaintProcedureSupport (c : Context) (responsibleForApplication promotesRolesAndProcedure disseminatesRightsInformation encouragesCoordination relevantTrainingProvided : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (responsibleForApplication ∧ promotesRolesAndProcedure ∧ disseminatesRightsInformation ∧ encouragesCoordination ∧ relevantTrainingProvided)

/-- Section 18. National ombudsman opinion on referred matters. -/
def respondToMinisterReference (c : Context) (ministerSubmittedMatter opinionGiven : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (ministerSubmittedMatter → opinionGiven)

/-- Section 19. Regional ordinary complaint categories tied to institution or residence. -/
def regionalOrdinaryComplaintProcessing (c : Context) (institutionStudentInRegion homeschooledChildResident parentOfCoveredStudentOrChild : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (institutionStudentInRegion ∨ homeschooledChildResident ∨ parentOfCoveredStudentOrChild)

/-- Section 20. General dissemination and requested information about procedures and reprisal protections. -/
def regionalComplaintInformationDuty (c : Context) (disseminatesProcedureAndReportingOptions requestedProcedureInfo providesInfoAndReprisalProtections : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (disseminatesProcedureAndReportingOptions ∧ (requestedProcedureInfo → providesInfoAndReprisalProtections))

/-- Section 21. Annual notice deadline, visible notice, website accessibility and contact details. -/
def annualComplaintInformation (c : Context) (informedBySeptember30 reportingRoutesVisible webSectionAccessibleFromHomepage requiredContactIncluded : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (informedBySeptember30 ∧ reportingRoutesVisible ∧ webSectionAccessibleFromHomepage ∧ requiredContactIncluded)

/-- Section 22. Duty to account for Indigenous realities in statutory functions. -/
def considerIndigenousRealities (c : Context) (exercisingStatutoryFunctions indigenousRealitiesConsidered : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (exercisingStatutoryFunctions → indigenousRealitiesConsidered)

/-- Section 23. Initial service complaint filed with concerned person or immediate supervisor. -/
def initialServiceComplaint (c : Context) (eligibleStudentChildOrParent dissatisfiedWithCentreService complainedToPersonOrSupervisor : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (eligibleStudentChildOrParent ∧ dissatisfiedWithCentreService ∧ complainedToPersonOrSupervisor)

/-- Section 24. Escalation on dissatisfied processing or ten-working-day delay. -/
def referUnresolvedComplaint (c : Context) (dissatisfiedWithProcessing unprocessed : Prop) (elapsedWorkingDays : Nat) : Prop :=
  c.sectionApplies "24" ∧
    (dissatisfiedWithProcessing ∨ (unprocessed ∧ 10 ≤ elapsedWorkingDays))

/-- Section 25. Written opinion, recipients and hearing opportunity within 15 working days of receipt. -/
def complaintProcessorWrittenOpinion (c : Context) (correctRecipients opportunityToBeHeardBeforeOpinion writtenMeritsAndAppropriateMeasures : Prop) (elapsedWorkingDays : Nat) : Prop :=
  c.sectionApplies "25" ∧
    (correctRecipients ∧ opportunityToBeHeardBeforeOpinion ∧ writtenMeritsAndAppropriateMeasures ∧ elapsedWorkingDays ≤ 15)

/-- Section 26. Serious-fault route with ministerial and complainant notification and continued review. -/
def seriousFaultReferral (c : Context) (considersSeriousFaultOrDerogatoryAct ministerPromptWrittenNotice complainantNotified continuesComplaintReview : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (considersSeriousFaultOrDerogatoryAct → ministerPromptWrittenNotice ∧ complainantNotified ∧ continuesComplaintReview)

end QuebecLaw.NationalStudentOmbudsman.Provisions001To026
