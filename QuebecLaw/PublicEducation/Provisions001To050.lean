namespace QuebecLaw.PublicEducation.Provisions001To050

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 0.1. Selected statutory purpose criteria. -/
def studentSuccessPurpose (c : Context) (studentInterestsAndSuccess qualityServices healthyAndSafeLearning : Prop) : Prop :=
  c.sectionApplies "0.1" ∧
    (studentInterestsAndSuccess ∧ qualityServices ∧ healthyAndSafeLearning)

/-- Section 1. Ordinary and disability-extended school-age entitlement windows. -/
def educationEntitlementAge (c : Context) (reachedAdmissionSchoolYear withinOrdinaryEnd withinExtendedEnd eligibleDisability : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (reachedAdmissionSchoolYear ∧ ((eligibleDisability ∧ withinExtendedEnd) ∨ (¬ eligibleDisability ∧ withinOrdinaryEnd)))

/-- Section 2. Prescribed services within school service centre programs after compulsory attendance. -/
def nonCompulsoryEducationEntitlement (c : Context) (noLongerSubject servicePrescribed offeredProgram : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (noLongerSubject ∧ servicePrescribed ∧ offeredProgram)

/-- Section 3. Free service for Québec residents entitled under section 1. -/
def residentFreeSchoolService (c : Context) (quebecResident entitledUnderOne servicePrescribedUnder447 : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (quebecResident ∧ entitledUnderOne ∧ servicePrescribedUnder447)

/-- Section 3.1. Qualifying nonresident routes for free services under section 3. -/
def nonresidentFreeService (c : Context) (parentalAuthorityHolderOrdinarilyResides adult ordinarilyResides otherRegulatoryCase : Prop) : Prop :=
  c.sectionApplies "3.1" ∧
    (parentalAuthorityHolderOrdinarilyResides ∨ (adult ∧ ordinarilyResides) ∨ otherRegulatoryCase)

/-- Section 3.2. Consent gate for immigration-status use, disclosure or confirmation. -/
def immigrationStatusInformationRestriction (c : Context) (collectedUnderAct determiningImmigrationStatus personConsented : Prop) : Prop :=
  c.sectionApplies "3.2" ∧
    (collectedUnderAct ∧ determiningImmigrationStatus → personConsented)

/-- Section 4. Annual choice among schools providing entitled services subject to enrollment criteria. -/
def yearlySchoolChoice (c : Context) (providesEntitledServices compliesWithEnrollmentCriteria : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (providesEntitledServices ∧ compliesWithEnrollmentCriteria)

/-- Section 7. Required material entitlement including personal or consumable restriction. -/
def freeInstructionalMaterial (c : Context) (notAdultEducation withinAgeWindow materialRequired personalOrConsumable ministerialRegulationAllows : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (notAdultEducation ∧ withinAgeWindow ∧ materialRequired ∧ (¬ personalOrConsumable ∨ ministerialRegulationAllows))

/-- Section 9. Board power to overturn referred decision and substitute proper decision. -/
def boardMayOverturnReferredDecision (c : Context) (referredInSection44ConclusionsOrRecommendations : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (referredInSection44ConclusionsOrRecommendations)

/-- Section 13. July 1 to June 30 school-year boundaries. -/
def schoolYearBoundaries (c : Context) (startYear startMonth startDay endYear endMonth endDay : Nat) : Prop :=
  c.sectionApplies "13" ∧
    (startMonth = 7 ∧ startDay = 1 ∧ endYear = startYear + 1 ∧ endMonth = 6 ∧ endDay = 30)

/-- Section 14. Compulsory attendance for resident children from year after age six until earlier upper endpoint. -/
def compulsoryAttendanceWindow (c : Context) (quebecResident reachedFollowingYearStart throughSixteenYearEnd throughApplicableDiplomaYearEnd : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (quebecResident ∧ reachedFollowingYearStart ∧ throughSixteenYearEnd ∧ throughApplicableDiplomaYearEnd)

/-- Section 15. Homeschooling route with notice, project, oversight and regulatory conditions. -/
def homeschoolAttendanceExemption (c : Context) (appropriateHomeschooling noticeToMinisterAndCentre learningProjectSubmittedAndImplemented ministerMonitors regulatoryConditionsMet : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (appropriateHomeschooling ∧ noticeToMinisterAndCentre ∧ learningProjectSubmittedAndImplemented ∧ ministerMonitors ∧ regulatoryConditionsMet)

/-- Section 16. Face-uncovered requirement during designated service with statutory exception. -/
def homeschoolServiceFaceRule (c : Context) (homeschooledChildOrParent coveredService uncovered statutoryException : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (homeschooledChildOrParent ∧ coveredService → uncovered ∨ statutoryException)

/-- Section 17. Parents must take necessary attendance measures. -/
def parentAttendanceDuty (c : Context) (childRequiredToAttend necessaryMeasuresTaken : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (childRequiredToAttend → necessaryMeasuresTaken)

/-- Section 17.1. Directed school service centre action to verify and regularize attendance. -/
def ministerDirectedAttendanceAction (c : Context) (ministerRequested ministerProvidedRelevantInformation specifiedActionsTaken : Prop) : Prop :=
  c.sectionApplies "17.1" ∧
    (ministerRequested ∧ ministerProvidedRelevantInformation → specifiedActionsTaken)

/-- Section 18. Principal or designee intervention on repeated unexcused absence. -/
def persistentUnexcusedAbsenceIntervention (c : Context) (repeatedAbsence noValidExcuse prescribedIntervention : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (repeatedAbsence ∧ noValidExcuse → prescribedIntervention)

/-- Section 18.0.1. Rebuttable presumption for notified third parties receiving child for unregulated training or instruction. -/
def attendanceObstructionPresumption (c : Context) (notParentOfChild receivesChildForUnregulatedInstruction ministerNotifiedFailure : Prop) : Prop :=
  c.sectionApplies "18.0.1" ∧
    (notParentOfChild ∧ receivesChildForUnregulatedInstruction ∧ ministerNotifiedFailure)

/-- Section 18.1. Selected civil treatment, equality and learning environment duties. -/
def studentConductDuties (c : Context) (civilRespectful equalityRespected contributesToSafeLearning : Prop) : Prop :=
  c.sectionApplies "18.1" ∧
    (civilRespectful ∧ equalityRespected ∧ contributesToSafeLearning)

/-- Section 18.2. Care and return of school property. -/
def schoolPropertyCareAndReturn (c : Context) (takesCare returnedAfterActivities : Prop) : Prop :=
  c.sectionApplies "18.2" ∧
    (takesCare ∧ returnedAfterActivities)

/-- Section 18.3. Selected premises and service scope and exceptions to face-uncovered requirement. -/
def studentFaceRule (c : Context) (coveredPremisesOrService uncovered statutoryException : Prop) : Prop :=
  c.sectionApplies "18.3" ∧
    (coveredPremisesOrService → uncovered ∨ statutoryException)

/-- Section 19. Teacher right to govern entrusted groups subject to applicable legal and educational framework. -/
def teacherGroupConduct (c : Context) (groupEntrusted applicableActProjectAndProgramsRespected : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (groupEntrusted ∧ applicableActProjectAndProgramsRespected)

/-- Section 19.1. Exclusive teacher responsibility subject to statutory examination and review exceptions. -/
def teacherEvaluationResponsibility (c : Context) (evaluatingEntrustedStudents statutoryException : Prop) : Prop :=
  c.sectionApplies "19.1" ∧
    (evaluatingEntrustedStudents ∧ ¬ statutoryException)

/-- Section 22. Selected teacher duties toward entrusted students. -/
def teacherProfessionalDuties (c : Context) (contributesToDevelopment instillsDesireToLearn fostersRights actsJustlyAndImpartially : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (contributesToDevelopment ∧ instillsDesireToLearn ∧ fostersRights ∧ actsJustlyAndImpartially)

/-- Section 22.0.1. Thirty-hour minimum for two school years beginning July 1 in odd years. -/
def teacherContinuingEducation (c : Context) (qualifyingHours periodStartYear : Nat) : Prop :=
  c.sectionApplies "22.0.1" ∧
    (30 ≤ qualifyingHours ∧ periodStartYear % 2 = 1)

/-- Section 22.1. Minister’s verification and necessary information exchange. -/
def ministerJudicialRecordVerification (c : Context) (requiredDeclaration informationNecessaryForVerification : Prop) : Prop :=
  c.sectionApplies "22.1" ∧
    (requiredDeclaration ∧ informationNecessaryForVerification)

/-- Section 22.2. Purpose restriction on collection, use and retention of judicial-record information. -/
def judicialRecordUsePurpose (c : Context) (coveredInformation safetyAndWellbeingPurposeOnly : Prop) : Prop :=
  c.sectionApplies "22.2" ∧
    (coveredInformation → safetyAndWellbeingPurposeOnly)

/-- Section 23. Licensing requirement for covered teaching subject to exemptions. -/
def teachingLicenceRequired (c : Context) (coveredTeaching statutoryExemption : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (coveredTeaching ∧ ¬ statutoryExemption)

/-- Section 24. Register maintenance and access for specified bodies. -/
def teachingLicenceRegister (c : Context) (upToDate accessibleToAuthorizedInstitutionsAndAuthorities : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (upToDate ∧ accessibleToAuthorizedInstitutionsAndAuthorities)

/-- Section 25. Exceptional ministerial authorization for unlicensed school service centre hiring. -/
def exceptionalUnlicensedEmployment (c : Context) (exceptionalCircumstances ministerAuthorized compliesWithConditionsAndPeriod : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (exceptionalCircumstances ∧ ministerAuthorized ∧ compliesWithConditionsAndPeriod)

/-- Section 25.1. Application, regulatory requirements and judicial-record declaration. -/
def teachingLicenceApplication (c : Context) (regulatoryRequirements applicationSent requiredRecordDeclarationSent : Prop) : Prop :=
  c.sectionApplies "25.1" ∧
    (regulatoryRequirements ∧ applicationSent ∧ requiredRecordDeclarationSent)

/-- Section 25.2. Reapplication exception after pardon or two years of above-reproach conduct. -/
def applicationAfterRelevantRevocation (c : Context) (revokedOnCoveredGround relevantPardon aboveReproach : Prop) (yearsElapsed : Nat) : Prop :=
  c.sectionApplies "25.2" ∧
    (revokedOnCoveredGround → relevantPardon ∨ (2 ≤ yearsElapsed ∧ aboveReproach))

/-- Section 25.3. Ministerial power to require declaration on reasonable grounds. -/
def ministerMayRequireRecordDeclaration (c : Context) (licenceHolder ministerReasonableGrounds : Prop) : Prop :=
  c.sectionApplies "25.3" ∧
    (licenceHolder ∧ ministerReasonableGrounds)

/-- Section 25.4. Ten-day notice after notification of judicial-record change. -/
def recordChangeNotice (c : Context) (licenceHolder notifiedOfChange informedMinister : Prop) (daysElapsed : Nat) : Prop :=
  c.sectionApplies "25.4" ∧
    (licenceHolder ∧ notifiedOfChange → informedMinister ∧ daysElapsed ≤ 10)

/-- Section 26. Natural person complaint and distinction from conviction information alone. -/
def teacherComplaintAvailability (c : Context) (naturalPerson seriousProfessionalFaultOrDerogatoryAct convictionInformationOnly : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (naturalPerson ∧ seriousProfessionalFaultOrDerogatoryAct ∧ ¬ convictionInformationOnly)

/-- Section 27. Notification of complainant and teacher with reasons upon qualifying dismissal. -/
def dismissalNotification (c : Context) (ministerConsidersFrivolousOrExcessive ministerDismissed notifiedBothWithReasons : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (ministerConsidersFrivolousOrExcessive ∧ ministerDismissed → notifiedBothWithReasons)

/-- Section 28. Mandatory referral of admissible complaint absent admission. -/
def mandatoryComplaintReferral (c : Context) (ministerConsidersAdmissible teacherAdmitted referredToInquiry : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (ministerConsidersAdmissible ∧ ¬ teacherAdmitted → referredToInquiry)

/-- Section 28.0.1. Three-member panel with at least one lawyer or notary designated by the chair. -/
def inquiryPanelComposition (c : Context) (members : Nat) (hasLawyerOrNotary designatedByChair : Prop) : Prop :=
  c.sectionApplies "28.0.1" ∧
    (members = 3 ∧ hasLawyerOrNotary ∧ designatedByChair)

/-- Section 28.0.2. Required inquiry operating rules, situation-specific measures and approval submission. -/
def inquiryOperatingRules (c : Context) (rulesEstablished sexualViolenceSpecificMeasures sentForMinisterApproval : Prop) : Prop :=
  c.sectionApplies "28.0.2" ∧
    (rulesEstablished ∧ sexualViolenceSpecificMeasures ∧ sentForMinisterApproval)

/-- Section 28.1. Referral based on ministerial opinion concerning possible serious fault or derogatory act. -/
def ministerInitiatedInquiryReferral (c : Context) (informationCouldShowSeriousFaultOrDerogatoryAct referredToCommittee : Prop) : Prop :=
  c.sectionApplies "28.1" ∧
    (informationCouldShowSeriousFaultOrDerogatoryAct → referredToCommittee)

/-- Section 29. Interim paid relief gate with serious threat and consultation or urgency. -/
def paidReliefOfTeachingFunctions (c : Context) (continuationOrRepetitionSeriousRisk committeeConsulted urgencyPrecludesConsultation : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (continuationOrRepetitionSeriousRisk ∧ (committeeConsulted ∨ urgencyPrecludesConsultation))

/-- Section 30. Meeting teacher and complainant within thirty days after filing. -/
def committeeInitialMeeting (c : Context) (metComplainantAndTeacher : Prop) (daysAfterComplaintAndDocuments : Nat) : Prop :=
  c.sectionApplies "30" ∧
    (metComplainantAndTeacher ∧ daysAfterComplaintAndDocuments ≤ 30)

/-- Section 31. All members must be present when committee sits. -/
def committeeMaySit (c : Context) (allRequiredMembersPresent : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (allRequiredMembersPresent)

end QuebecLaw.PublicEducation.Provisions001To050
