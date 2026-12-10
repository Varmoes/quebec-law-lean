namespace QuebecLaw.HistoricalPrivateEducation.Provisions001To045

/-- Verify the historical version and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. General education definition subject to contrary context. -/
def generalEducationClass (c : Context) (otherwiseRequiredByContext prescribedSchoolLevel prescribedCollegeLevel : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (¬ otherwiseRequiredByContext ∧ (prescribedSchoolLevel ∨ prescribedCollegeLevel))

/-- Section 1.1. Selected historical Education Minister portfolio. -/
def educationMinisterScope (c : Context) (prescribedPreschoolElementarySecondary selfImprovement : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (prescribedPreschoolElementarySecondary ∨ selfImprovement)

/-- Section 2. Selected institutional exclusions. -/
def scopeKnownExclusions (c : Context) (schoolBoardOrItsSchool generalVocationalCollege listedUniversityInstitution : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (schoolBoardOrItsSchool ∨ generalVocationalCollege ∨ listedUniversityInstitution)

/-- Section 3. Nine-member commission, consultation for at least six seats, recommendation and ministerial advice. -/
def commissionAppointment (c : Context) (members consultedSeats : Nat) (appointedByGovernment educationMinisterRecommended higherEducationMinisterAdvice : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (members = 9 ∧ 6 ≤ consultedSeats ∧ consultedSeats ≤ members ∧ appointedByGovernment ∧ educationMinisterRecommended ∧ higherEducationMinisterAdvice)

/-- Section 4. Two-year terms and two consecutive renewals maximum. -/
def commissionTerm (c : Context) (years consecutiveRenewals : Nat) : Prop :=
  c.sectionApplies "4" ∧
    (years = 2 ∧ consecutiveRenewals ≤ 2)

/-- Section 5. Mid-term vacancy filled for unexpired portion via original method. -/
def commissionVacancy (c : Context) (sameAppointmentMethod : Prop) (term remaining : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (sameAppointmentMethod ∧ term = remaining)

/-- Section 6. Consultation gate satisfied by advice or expiry of 90-day period. -/
def adviceObligationCleared (c : Context) (adviceRequired adviceGiven : Prop) (elapsedDays : Nat) : Prop :=
  c.sectionApplies "6" ∧
    (adviceRequired ∧ (adviceGiven ∨ 90 ≤ elapsedDays))

/-- Section 7. Internal management rulemaking power. -/
def commissionRegulatoryScope (c : Context) (internalManagement : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (internalManagement)

/-- Section 8. Annual activity report by December 1 to both ministers. -/
def annualCommissionReport (c : Context) (month day : Nat) (bothMinisters priorSchoolYear : Prop) : Prop :=
  c.sectionApplies "8" ∧
    ((month < 12 ∨ (month = 12 ∧ day ≤ 1)) ∧ bothMinisters ∧ priorSchoolYear)

/-- Section 9. Selected public-interest declaration grounds. -/
def publicInterestDeclaration (c : Context) (ministerCompetent adviceRequirementMet regulatoryCriteriaMet : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (ministerCompetent ∧ adviceRequirementMet ∧ regulatoryCriteriaMet)

/-- Section 10. Institution petition containing prescribed information. -/
def publicInterestPetition (c : Context) (competentInstitutionAuthority petitionFiled prescribedInformation : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (competentInstitutionAuthority ∧ petitionFiled ∧ prescribedInformation)

/-- Section 11. Eligible corporate object and self-improvement-only exclusion. -/
def publicInterestOwnership (c : Context) (exclusiveEducationPurpose ownerIsCorporation onlySelfImprovementPermit : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (exclusiveEducationPurpose ∧ ownerIsCorporation ∧ ¬ onlySelfImprovementPermit)

/-- Section 12. Requirement to include main reasons in declaration. -/
def publicInterestReasons (c : Context) (mainReasonsInDeclaration : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (mainReasonsInDeclaration)

/-- Section 13. Revocation power after loss of criteria and satisfaction of advice requirement. -/
def publicInterestRevocation (c : Context) (noLongerMeetsDeclarationCriteria adviceRequirementMet : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (noLongerMeetsDeclarationCriteria ∧ adviceRequirementMet)

/-- Section 14. Census dates for publicly interested institutions' regular full-time pupil basis. -/
def publicInterestGrantCensus (c : Context) (collegeLevel : Bool) (septemberDay : Nat) (regularFullTime registrationOnDate publicInterestField : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (septemberDay = (if collegeLevel then 20 else 30) ∧ regularFullTime ∧ registrationOnDate ∧ publicInterestField)

/-- Section 14.1. Preschool base amount for 1990–91. -/
def publicInterest1990PreschoolAmount (c : Context) (schoolYearStart amount : Nat) : Prop :=
  c.sectionApplies "14.1" ∧
    (schoolYearStart = 1990 ∧ amount = 1361)

/-- Section 14.2. Operator information duty for public-interest rental value. -/
def publicInterestRentalValueInformation (c : Context) (requested dateAndFormMet provided : Prop) : Prop :=
  c.sectionApplies "14.2" ∧
    (requested → dateAndFormMet ∧ provided)

/-- Section 14.3. Annual determination timing and comparable college grant consideration. -/
def publicInterestAdultGrantDetermination (c : Context) (beforeMayFirst comparableCollegeGrantsConsidered : Prop) : Prop :=
  c.sectionApplies "14.3" ∧
    (beforeMayFirst ∧ comparableCollegeGrantsConsidered)

/-- Section 14.4. Half-grant ceiling on tuition and related fees. -/
def publicInterestGrantFeeCeiling (c : Context) (fees applicableGrant : Nat) : Prop :=
  c.sectionApplies "14.4" ∧
    (2 * fees ≤ applicableGrant)

/-- Section 15. Recognition where no public-interest declaration and requirements met. -/
def grantRecognition (c : Context) (ministerCompetent adviceRequirementMet notDeclaredPublicInterest regulatoryRequirementsMet : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (ministerCompetent ∧ adviceRequirementMet ∧ notDeclaredPublicInterest ∧ regulatoryRequirementsMet)

/-- Section 16. Grant-recognition exclusion for self-improvement-only permits. -/
def selfImprovementOnlyExcluded (c : Context) (onlySelfImprovementPermit : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (onlySelfImprovementPermit)

/-- Section 17. Census dates for grant-recognized institutions' regular full-time pupil basis. -/
def recognizedGrantCensus (c : Context) (collegeLevel : Bool) (septemberDay : Nat) (regularFullTime registrationOnDate recognizedField : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (septemberDay = (if collegeLevel then 20 else 30) ∧ regularFullTime ∧ registrationOnDate ∧ recognizedField)

/-- Section 17.1. Preschool grant-recognition base amount for 1990–91. -/
def recognized1990PreschoolAmount (c : Context) (schoolYearStart amount : Nat) : Prop :=
  c.sectionApplies "17.1" ∧
    (schoolYearStart = 1990 ∧ amount = 994)

/-- Section 17.2. Operator information duty for grant-recognition rental value. -/
def recognizedRentalValueInformation (c : Context) (requested dateAndFormMet provided : Prop) : Prop :=
  c.sectionApplies "17.2" ∧
    (requested → dateAndFormMet ∧ provided)

/-- Section 17.3. Annual grant determination timing and comparator for adult college programs. -/
def recognizedAdultGrantDetermination (c : Context) (beforeMayFirst comparableCollegeGrantsConsidered : Prop) : Prop :=
  c.sectionApplies "17.3" ∧
    (beforeMayFirst ∧ comparableCollegeGrantsConsidered)

/-- Section 17.4. Grant-amount ceiling on tuition and related fees. -/
def recognizedGrantFeeCeiling (c : Context) (fees applicableGrant : Nat) : Prop :=
  c.sectionApplies "17.4" ∧
    (fees ≤ applicableGrant)

/-- Section 18. Revocation based on loss of regulatory criteria following advice requirement. -/
def grantRecognitionRevocation (c : Context) (noLongerMeetsRegulatoryCriteria adviceRequirementMet : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (noLongerMeetsRegulatoryCriteria ∧ adviceRequirementMet)

/-- Section 19. Ministerial information duty for covered institutions. -/
def benefitingInstitutionInformation (c : Context) (benefitsUnderRelevantChapters informationRequired supplied : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (benefitsUnderRelevantChapters ∧ informationRequired → supplied)

/-- Section 20. Historical special education grant route for declared or recognized institutions. -/
def specialEducationGrantScope (c : Context) (declaredOrRecognized coveredLevel providesQualifyingEducation : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (declaredOrRecognized ∧ coveredLevel ∧ providesQualifyingEducation)

/-- Section 21. Pupil exclusions from the specified grant computations. -/
def excludedGrantPupils (c : Context) (boardPaidUnderPrescribedAgreement coveredServicesContract selfImprovementCourse : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (boardPaidUnderPrescribedAgreement ∨ coveredServicesContract ∨ selfImprovementCourse)

/-- Section 21.1. Selected regulation-making scope for additional tuition and corresponding grant deduction. -/
def additionalOutOfQuebecTuitionRegulatoryPower (c : Context) (ministerRecommended collegePupilsFromOutsideQuebec : Prop) : Prop :=
  c.sectionApplies "21.1" ∧
    (ministerRecommended ∧ collegePupilsFromOutsideQuebec)

/-- Section 22. Grant ineligibility for covered language breach at affected year and level. -/
def languageBreachGrantExclusion (c : Context) (declaredOrRecognized applicableLanguageBreach sameYearAndLevel : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (declaredOrRecognized ∧ applicableLanguageBreach ∧ sameYearAndLevel)

/-- Section 23. Authorization routes tied to the instruction provided. -/
def operatingAuthority (c : Context) (declaredOrRecognizedForInstruction ministerialPermitForInstruction : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (declaredOrRecognizedForInstruction ∨ ministerialPermitForInstruction)

/-- Section 24. Selected required permit particulars. -/
def permitFaceRequirements (c : Context) (identifiesInstitution specifiedLevelIfApplicable identifiesResponsiblePerson listsCoveredInstruction : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (identifiesInstitution ∧ specifiedLevelIfApplicable ∧ identifiesResponsiblePerson ∧ listsCoveredInstruction)

/-- Section 25. Single-year default or several-year permit with expiry stated. -/
def permitDuration (c : Context) (singleSchoolYear expresslyIssuedForSeveral expiryStated : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (expiryStated ∧ (singleSchoolYear ∨ expresslyIssuedForSeveral))

/-- Section 26. Time, form and contents prerequisites. -/
def permitApplication (c : Context) (filedByDeadline filedInPrescribedForm prescribedInformation : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (filedByDeadline ∧ filedInPrescribedForm ∧ prescribedInformation)

/-- Section 27. Express ministerial authorization for in-year fee increases. -/
def inYearFeeIncrease (c : Context) (declaredFeeIncreaseDuringSchoolYear ministerExpresslyAuthorized : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (declaredFeeIncreaseDuringSchoolYear → ministerExpresslyAuthorized)

/-- Section 28. Conspicuous and continuing permit display. -/
def permitPosting (c : Context) (operatesInstitution conspicuouslyAndContinuouslyPosted : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (operatesInstitution → conspicuouslyAndContinuouslyPosted)

/-- Section 29. Regulatory power over advertising and instruction offers by permit holders. -/
def advertisingRegulationPower (c : Context) (subjectToAct ministerRecommended commissionConsulted concernsPermitHolderAdvertising : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (subjectToAct ∧ ministerRecommended ∧ commissionConsulted ∧ concernsPermitHolderAdvertising)

/-- Section 30. Ministerial suspension or cancellation grounds. -/
def suspendOrCancelPermit (c : Context) (noncompliance adviceRequirementMet : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (noncompliance ∧ adviceRequirementMet)

/-- Section 31. Admission standards, teacher qualifications, and ministerial testing requirements. -/
def generalEducationCompliance (c : Context) (admissionsLawMet qualifiedTeachers submitsStudentsForFinalTests : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (admissionsLawMet ∧ qualifiedTeachers ∧ submitsStudentsForFinalTests)

/-- Section 32. Curriculum submitted for Commission advice and ministerial approval. -/
def preElementaryCurriculumApproval (c : Context) (submittedForCommissionAdvice submittedForMinisterApproval : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (submittedForCommissionAdvice ∧ submittedForMinisterApproval)

/-- Section 33. Ordinary elementary curriculum and institution-in-organization rule. -/
def elementaryCurriculum (c : Context) (inOrganization authorizedPart officialOrEquivalentOrApproved : Prop) : Prop :=
  c.sectionApplies "33" ∧
    ((inOrganization ∧ authorizedPart) ∨ (¬ inOrganization ∧ officialOrEquivalentOrApproved))

/-- Section 34. Regular secondary curriculum and authorized variations. -/
def secondaryCurriculum (c : Context) (ordinaryCurriculumGiven authorizedVariation adviceRequirementMet : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (ordinaryCurriculumGiven ∨ (authorizedVariation ∧ adviceRequirementMet))

/-- Section 35. Minimum college curriculum combination qualifying for university admission. -/
def collegeCurriculum (c : Context) (offersOfficialCombinationQualifyingForUniversity : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (offersOfficialCombinationQualifyingForUniversity)

end QuebecLaw.HistoricalPrivateEducation.Provisions001To045
