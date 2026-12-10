namespace QuebecLaw.MentalStateProtection.Provisions001To061

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Models complementary statutory scope. -/
def complementsCivilCodeConfinementSafeguards (c : Context)
    (civilCodeConfinementProvision psychiatricAssessmentNecessityProvision : Prop)
    : Prop :=
  c.sectionApplies "1" ∧
    (civilCodeConfinementProvision ∨ psychiatricAssessmentNecessityProvision)

/-- Section 2. Models examiner qualification and relationship exclusion. -/
def requiredExaminationIndependentExaminer (c : Context)
    (requiredByLawOrCourt psychiatrist otherPhysician psychiatristUnavailableInTime disqualifyingRelationship : Prop)
    : Prop :=
  c.sectionApplies "2" ∧
    (requiredByLawOrCourt ∧ (psychiatrist ∨ (otherPhysician ∧ psychiatristUnavailableInTime)) ∧ ¬ disqualifyingRelationship)

/-- Section 3. Models the signature and basic attestation requirements. -/
def examinationReportSignatureAndIdentification (c : Context)
    (examiningPhysicianSigned personalExaminationAttested dateStated : Prop)
    : Prop :=
  c.sectionApplies "3" ∧
    (examiningPhysicianSigned ∧ personalExaminationAttested ∧ dateStated)

/-- Section 4. Models transmission to the ordering court by the applicable institutional authority. -/
def institutionMustTransmitReportToOrderingCourt (c : Context)
    (institutionRequiredToAdminister publicInstitutionUnderG1021 medicalAndProfessionalDirectorTransmitted professionalServicesDirectorTransmitted : Prop)
    : Prop :=
  c.sectionApplies "4" ∧
    (institutionRequiredToAdminister ∧ ((publicInstitutionUnderG1021 ∧ medicalAndProfessionalDirectorTransmitted) ∨ (¬ publicInstitutionUnderG1021 ∧ professionalServicesDirectorTransmitted)))

/-- Section 5. Models the R-22.1 route that dispenses with additional Civil Code article 29 court authorization. -/
def institutionReportDisclosureUsesHealthInformationAct (c : Context)
    (coveredReportDisclosedByInstitution amendedTextApplies : Prop)
    : Prop :=
  c.sectionApplies "5" ∧
    (coveredReportDisclosedByInstitution ∧ amendedTextApplies)

/-- Section 6. Models restriction to listed institutional categories. -/
def eligiblePreventiveOrTemporaryConfinementInstitution (c : Context)
    (coveredPreventiveOrTemporaryConfinement hospitalCentre equippedCommunityServicesCentre : Prop)
    : Prop :=
  c.sectionApplies "6" ∧
    (coveredPreventiveOrTemporaryConfinement ∧ (hospitalCentre ∨ equippedCommunityServicesCentre))

/-- Section 7. Models necessary gates and the initial maximum duration. -/
def preventiveConfinementInitialTimeLimit (c : Context)
    (qualifiedPractitionerInCoveredInstitution qualifyingGraveImmediateDangerOpinion : Prop)
    (hours : Nat)
    : Prop :=
  c.sectionApplies "7" ∧
    (qualifiedPractitionerInCoveredInstitution ∧ qualifyingGraveImmediateDangerOpinion ∧ hours ≤ 72)

/-- Section 8. Models the crisis-unit request branch as a legal condition only. -/
def crisisUnitRequestRequiresQualifyingOpinion (c : Context)
    (peaceOfficerActingUnderSection8 section6InstitutionDestination requestByCrisisUnitMember qualifyingGraveImmediateDangerOpinion : Prop)
    : Prop :=
  c.sectionApplies "8" ∧
    (peaceOfficerActingUnderSection8 ∧ section6InstitutionDestination ∧ requestByCrisisUnitMember ∧ qualifyingGraveImmediateDangerOpinion)

/-- Section 9. Models the institutional limitation after a court judgment. -/
def postJudgmentConfinementRequiresEquippedEligibleCentre (c : Context)
    (civilCodeArticle30Judgment operatesListedCategoryOfCentre centreHasStatutorilyRequiredFacilities : Prop)
    : Prop :=
  c.sectionApplies "9" ∧
    (civilCodeArticle30Judgment ∧ operatesListedCategoryOfCentre ∧ centreHasStatutorilyRequiredFacilities)

/-- Section 10. Models the first examination report milestone for a court duration exceeding 21 days. -/
def firstConfinementReviewReportAtTwentyOneDays (c : Context)
    (courtSpecifiedDays reportDayFromJudgment : Nat)
    : Prop :=
  c.sectionApplies "10" ∧
    (21 < courtSpecifiedDays ∧ reportDayFromJudgment = 21)

/-- Section 11. Models the person-requested transfer gate. -/
def requestedTransferRequiresCapacityAndCertificate (c : Context)
    (confinedPersonRequestsTransfer destinationHasCapacity attendingPhysicianReasonedSafetyCertificate : Prop)
    : Prop :=
  c.sectionApplies "11" ∧
    (confinedPersonRequestsTransfer ∧ destinationHasCapacity ∧ attendingPhysicianReasonedSafetyCertificate)

/-- Section 12. Models the four independent automatic termination grounds. -/
def confinementEndsAutomatically (c : Context)
    (practitionerCertificateNoLongerJustified missedRequiredReportAtDeadline judicialTimeExpired tribunalOrCourtOrdersEnd : Prop)
    : Prop :=
  c.sectionApplies "12" ∧
    (practitionerCertificateNoLongerJustified ∨ missedRequiredReportAtDeadline ∨ judicialTimeExpired ∨ tribunalOrCourtOrdersEnd)

/-- Section 13. Models the duty to arrange lawful handover after this confinement ends. -/
def postConfinementReferralOnlyWhereSeparateLegalBasis (c : Context)
    (confinementEnded independentDetentionOrLodgingLegalBasis appropriateFacilityWithResponsibleAuthority : Prop)
    : Prop :=
  c.sectionApplies "13" ∧
    (confinementEnded ∧ independentDetentionOrLodgingLegalBasis ∧ appropriateFacilityWithResponsibleAuthority)

/-- Section 14. Models the immediate rights notice. -/
def noticeBeforeInstitutionalTakeCharge (c : Context)
    (coveredSection8OrCourtOrderTransfer personToldOfTransfer personInformedOfDestination personInformedOfImmediateCounselAndFamilyContactRights : Prop)
    : Prop :=
  c.sectionApplies "14" ∧
    (coveredSection8OrCourtOrderTransfer ∧ personToldOfTransfer ∧ personInformedOfDestination ∧ personInformedOfImmediateCounselAndFamilyContactRights)

/-- Section 15. Models the institution’s notice duty once the person can understand the information. -/
def institutionInformsPersonOfRightsAndReasons (c : Context)
    (takenInChargeAndAbleToUnderstand personInformedOfPlace personInformedOfReasons personInformedOfImmediateCounselAndFamilyContactRights : Prop)
    : Prop :=
  c.sectionApplies "15" ∧
    (takenInChargeAndAbleToUnderstand ∧ personInformedOfPlace ∧ personInformedOfReasons ∧ personInformedOfImmediateCounselAndFamilyContactRights)

/-- Section 16. Models when to give the schedule document. -/
def courtOrderedConfinementScheduleDocumentRequired (c : Context)
    (courtOrderedConfinement atInitialPlacement afterRequiredReport : Prop)
    : Prop :=
  c.sectionApplies "16" ∧
    (courtOrderedConfinement ∧ (atInitialPlacement ∨ afterRequiredReport))

/-- Section 17. Models the conditions for restricting communications. -/
def temporaryCommunicationRestrictionSafeguards (c : Context)
    (decisionByAttendingPhysicianOrSpecializedNursePractitioner inConfinedPersonsInterest isTemporary hasWrittenReasons givenToPerson notedInRecord recipientNotInProtectedClass : Prop)
    : Prop :=
  c.sectionApplies "17" ∧
    (decisionByAttendingPhysicianOrSpecializedNursePractitioner ∧ inConfinedPersonsInterest ∧ isTemporary ∧ hasWrittenReasons ∧ givenToPerson ∧ notedInRecord ∧ recipientNotInProtectedClass)

/-- Section 18. Models compliance with the mandatory immediate end notice. -/
def institutionMustImmediatelyNotifyEnd (c : Context)
    (confinementEnded immediateNoticeToPerson : Prop)
    : Prop :=
  c.sectionApplies "18" ∧
    (confinementEnded ∧ immediateNoticeToPerson)

/-- Section 19. Models notice to the appropriate representative and the narrow writing exception. -/
def coveredRepresentativeEventNoticeWritten (c : Context)
    (minorOrRepresentedAdult properRecipient coveredEvent preventiveDecision noticeGiven writtenNotice : Prop)
    : Prop :=
  c.sectionApplies "19" ∧
    (minorOrRepresentedAdult ∧ properRecipient ∧ coveredEvent ∧ noticeGiven ∧ (preventiveDecision ∨ writtenNotice))

/-- Section 20. Models compliance with the Tribunal’s prompt notification requirement for either event. -/
def tribunalMustReceivePromptReportsAndEndNotice (c : Context)
    (responsibleInstitution reportConclusionsAvailable confinementEnded noticeWithoutDelay : Prop)
    : Prop :=
  c.sectionApplies "20" ∧
    (responsibleInstitution ∧ (reportConclusionsAvailable ∨ confinementEnded) ∧ noticeWithoutDelay)

/-- Section 21. Models standing and forum. -/
def mayContestConfinementOrDecisionBeforeTribunal (c : Context)
    (dissatisfiedWithConfinementOrDecision selfRepresentativeOrSpecialInterest appliesToAdministrativeTribunal : Prop)
    : Prop :=
  c.sectionApplies "21" ∧
    (dissatisfiedWithConfinementOrDecision ∧ selfRepresentativeOrSpecialInterest ∧ appliesToAdministrativeTribunal)

/-- Section 22. Models duty to forward the complete record on request. -/
def requiredInstitutionalRecordSentToTribunal (c : Context)
    (tribunalRequiresCompleteRecord recordOfPersonUnderConfinement : Prop)
    : Prop :=
  c.sectionApplies "22" ∧
    (tribunalRequiresCompleteRecord ∧ recordOfPersonUnderConfinement)

/-- Section 23. Models duty to direct the person immediately to a qualified institution. -/
def institutionUnableToProvideServiceMustDirectElsewhere (c : Context)
    (qualifyingServiceRequired institutionUnableBecauseOfResourcesOrOrganization otherInstitutionEquipped : Prop)
    : Prop :=
  c.sectionApplies "23" ∧
    (qualifyingServiceRequired ∧ institutionUnableBecauseOfResourcesOrOrganization ∧ otherInstitutionEquipped)

/-- Section 24. Models the assignment in the provision. -/
def statutoryMinisterAdministersAct (c : Context)
    (actor : String)
    : Prop :=
  c.sectionApplies "24" ∧
    (actor = "Minister of Health and Social Services")

/-- Section 26. Models substitution of this Act or its equivalent provision. -/
def legacyMentalPatientsActReferenceReplaced (c : Context)
    (coveredDocument referencesFormerP41OrItsProvision : Prop)
    : Prop :=
  c.sectionApplies "26" ∧
    (coveredDocument ∧ referencesFormerP41OrItsProvision)

/-- Section 27. Models the temporary reading as Commission des affaires sociales using YYYYMMDD. -/
def tribunalReferenceHistoricallyMeansCommission (c : Context)
    (referenceToAdministrativeTribunal : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "27" ∧
    (referenceToAdministrativeTribunal ∧ date < 19980401)

/-- Section 43. Models the temporary confidentiality amendment to C-34 section 25.1 using YYYYMMDD. -/
def transitionalCommissionRecordConfidentiality (c : Context)
    (recordForwardedUnderFormer782OrProtectionAct : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "43" ∧
    (recordForwardedUnderFormer782OrProtectionAct ∧ date < 19980401)

/-- Section 7. Release at the preventive deadline is mandatory when neither
the judicial extension nor the narrow non-working-day exception applies. -/
def releaseRequiredAtPreventiveDeadline (c : Context)
    (initial72HoursHaveExpired judicialExtension statutoryNonWorkingDayException :
      Prop) : Prop :=
  c.sectionApplies "7" ∧ initial72HoursHaveExpired ∧ ¬ judicialExtension ∧
    ¬ statutoryNonWorkingDayException

/-- Section 7. The narrow extension requires the specified expiry day, absence
of an available judge, a qualifying safety finding and the next working day limit. -/
def limitedNonWorkingDayExtensionGate (c : Context)
    (initialPeriodExpiresOnSaturdayOrHoliday noAvailableJudgeWithJurisdiction
      statutorySafetyFinding endsByExpiryOfNextWorkingDay : Prop) : Prop :=
  c.sectionApplies "7" ∧ initialPeriodExpiresOnSaturdayOrHoliday ∧
    noAvailableJudgeWithJurisdiction ∧ statutorySafetyFinding ∧ endsByExpiryOfNextWorkingDay

end QuebecLaw.MentalStateProtection.Provisions001To061
