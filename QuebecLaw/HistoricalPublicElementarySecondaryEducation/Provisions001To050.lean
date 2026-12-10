namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.eventDate < 19890701 ∧ c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision

/-- Section 1. Archived basic entitlement beginning at age five and through secondary school. -/
def basicEducationalEntitlement (c : Context) (ageAtEligibilityDate : Nat) (throughEndOfSecondary : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (5 ≤ ageAtEligibilityDate ∧ throughEndOfSecondary)

/-- Section 2. Access after one year away following applicable adult eligibility age. -/
def returningAdultServices (c : Context) (fullAge reachedApplicableAgeBeforeCessation offeredForCategory : Prop) (yearsAway : Nat) : Prop :=
  c.sectionApplies "2" ∧
    (fullAge ∧ reachedApplicableAgeBeforeCessation ∧ offeredForCategory ∧ 1 ≤ yearsAway)

/-- Section 3. Ordinary October 1 age determination date. -/
def ordinaryAgeDeterminationDate (c : Context) (governmentFixedAlternative : Prop) (month day : Nat) : Prop :=
  c.sectionApplies "3" ∧
    (¬ governmentFixedAlternative ∧ month = 10 ∧ day = 1)

/-- Section 4. Free access to services offered under Act for Québec residents. -/
def residentFreeAccess (c : Context) (quebecResident offeredInAccordanceWithAct : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (quebecResident ∧ offeredInAccordanceWithAct)

/-- Section 5. Parent or adult pupil school choice subject to capacity and service criteria. -/
def schoolChoice (c : Context) (parentOrAdultStudent preferenceOrEducationalFit satisfiesBoardCapacityAndServiceCriteria : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (parentOrAdultStudent ∧ preferenceOrEducationalFit ∧ satisfiesBoardCapacityAndServiceCriteria)

/-- Section 6. Archived annual choice among religious or moral instruction forms. -/
def historicalValuesInstructionChoice (c : Context) (catholic protestant moralOnly otherDenomination otherOfferedAtSchool : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (catholic ∨ protestant ∨ moralOnly ∨ (otherDenomination ∧ otherOfferedAtSchool))

/-- Section 7. Archived Catholic pastoral care or Protestant religious care according to enrollment. -/
def historicalPastoralServiceEntitlement (c : Context) (enrolledAsCatholic enrolledAsProtestant : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (enrolledAsCatholic ∨ enrolledAsProtestant)

/-- Section 8. Free use of required learning materials subject to write-in or draw-in exclusion. -/
def freeUseOfLearningMaterials (c : Context) (coveredLearningMaterial documentWrittenOrDrawnIn : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (coveredLearningMaterial ∧ ¬ documentWrittenOrDrawnIn)

/-- Section 9. Care and return of supplied property. -/
def pupilPropertyDuty (c : Context) (propertySupplied takesCare returnedAtEnd : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (propertySupplied → takesCare ∧ returnedAtEnd)

/-- Section 10. Archived recourse to Public Protector to protect pupil rights. -/
def publicProtectorAppeal (c : Context) (pupilOrParent rightsConcern : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (pupilOrParent ∧ rightsConcern)

/-- Section 11. Investigation grounds concerning school-body administrative wrong. -/
def publicProtectorInvestigation (c : Context) (reasonableBelief schoolBodyOfficeHolder administrativeWrong affectsRecognizedPupilRight : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (reasonableBelief ∧ schoolBodyOfficeHolder ∧ administrativeWrong ∧ affectsRecognizedPupilRight)

/-- Section 12. Application deemed made under the Public Protector Act. -/
def publicProtectorApplicationDeeming (c : Context) (pupilOrParentApplicationToPublicProtector : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (pupilOrParentApplicationToPublicProtector)

/-- Section 13. Parental authority or de facto custody unless authority holder objects. -/
def statutoryParent (c : Context) (parentalAuthority deFactoCustody authorityHolderObjects : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (parentalAuthority ∨ (deFactoCustody ∧ ¬ authorityHolderObjects))

/-- Section 14. Attendance beginning at age five with parental request exception for under six and verified calendar window. -/
def ordinaryCompulsoryAttendance (c : Context) (ageAtApplicableCutoff : Nat) (withinAttendanceCalendar parentsRequestedUnderSixExcusal : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (5 ≤ ageAtApplicableCutoff ∧ withinAttendanceCalendar ∧ ¬ (ageAtApplicableCutoff < 6 ∧ parentsRequestedUnderSixExcusal))

/-- Section 15. Archived private school, illness and home instruction routes. -/
def publicSchoolAttendanceExcusal (c : Context) (qualifyingPrivateSchool illnessExcusedByBoard equivalentHomeInstruction otherBoardDeterminedServices : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (qualifyingPrivateSchool ∨ illnessExcusedByBoard ∨ (equivalentHomeInstruction ∧ otherBoardDeterminedServices))

/-- Section 16. Archived employment prohibition and fine range excluding costs. -/
def historicEmploymentOffenceFineRange (c : Context) (employedPupilDuringSchoolHours beforeLastDayOfAgeFifteenSchoolYear : Prop) (fineDollars : Nat) : Prop :=
  c.sectionApplies "16" ∧
    (employedPupilDuringSchoolHours ∧ beforeLastDayOfAgeFifteenSchoolYear ∧ 50 ≤ fineDollars ∧ fineDollars ≤ 200)

/-- Section 17. Archived prosecutor, forum and summary conviction procedure. -/
def historicEmploymentProceedings (c : Context) (schoolBoardOrAttorneyGeneral competentCourtOfQuebec followsHistoricalP15 : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (schoolBoardOrAttorneyGeneral ∧ competentCourtOfQuebec ∧ followsHistoricalP15)

/-- Section 18. Parent duty to take measures for regular attendance. -/
def requiredParentalMeasures (c : Context) (parent childAttendanceMeasuresTaken : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (parent → childAttendanceMeasuresTaken)

/-- Section 19. Monitoring and parental advice on repeated absence. -/
def principalAttendanceMonitoring (c : Context) (ascertainsRegularAttendance repeatedAbsence advisesParents : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (ascertainsRegularAttendance ∧ (repeatedAbsence → advisesParents))

/-- Section 20. Referral where parents fail to ensure regular attendance. -/
def schoolHealthOrSocialServiceReferral (c : Context) (parentsFailedToEnsureRegularAttendance principalReferredToSchoolHealthOrSocialServices : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (parentsFailedToEnsureRegularAttendance → principalReferredToSchoolHealthOrSocialServices)

/-- Section 21. Four statutory categories of educational services. -/
def educationalServicesClass (c : Context) (developmental instructional auxiliary special : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (developmental ∨ instructional ∨ auxiliary ∨ special)

/-- Section 22. Preschool learning objective through wider community participation. -/
def preschoolLearningPurpose (c : Context) (supportsBalancedAbilities throughParticipationBeyondFamilyAndNeighbourhood : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (supportsBalancedAbilities ∧ throughParticipationBeyondFamilyAndNeighbourhood)

/-- Section 23. Instructional services comprise required and elective courses. -/
def instructionalCourseClass (c : Context) (requiredCourse electiveCourse : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (requiredCourse ∨ electiveCourse)

/-- Section 24. Selected legally recognized auxiliary services. -/
def selectedAuxiliaryServiceClass (c : Context) (rightsAndResponsibility schoolInvolvement supervision counsellingOrGuidance healthOrSocialServices : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (rightsAndResponsibility ∨ schoolInvolvement ∨ supervision ∨ counsellingOrGuidance ∨ healthOrSocialServices)

/-- Section 25. Auxiliary services' support and student development functions. -/
def auxiliarySupportPurpose (c : Context) (promotesContinuingProgress supportsOtherEducationalServices nurturesPersonalDevelopment : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (promotesContinuingProgress ∧ supportsOtherEducationalServices ∧ nurturesPersonalDevelopment)

/-- Section 26. Listed examples of special services. -/
def selectedSpecialServiceClass (c : Context) (disabilityOrLearningSupport frenchAdmissionLanguageOrRemediation educationSupport homeHospitalOrReceptionInstruction : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (disabilityOrLearningSupport ∨ frenchAdmissionLanguageOrRemediation ∨ educationSupport ∨ homeHospitalOrReceptionInstruction)

/-- Section 27. Special service purpose for covered pupils needing rehabilitation or remediation. -/
def rehabilitationOrRemediationServiceScope (c : Context) (coveredStudent needsRehabilitationOrRemediation : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (coveredStudent ∧ needsRehabilitationOrRemediation)

/-- Section 28. Three eligibility features of habilitation for French instruction. -/
def frenchLanguageHabilitation (c : Context) (notAdmissibleToEnglish insufficientFrenchForRegularClass firstFrenchEnrollment : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (notAdmissibleToEnglish ∧ insufficientFrenchForRegularClass ∧ firstFrenchEnrollment)

/-- Section 29. Remedial French support outside habilitation route. -/
def remedialFrenchSupport (c : Context) (notEligibleForHabilitation firstFrenchEnrollment insufficientFrenchInParentOrStaffOpinion : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (notEligibleForHabilitation ∧ firstFrenchEnrollment ∧ insufficientFrenchInParentOrStaffOpinion)

/-- Section 30. Purposes of educational support services. -/
def educationalSupportPurpose (c : Context) (identification remediation gradeOrProgramTransfer : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (identification ∨ remediation ∨ gradeOrProgramTransfer)

/-- Section 31. Historical offsite instruction scope for pupils in specialized care. -/
def offsiteInstruction (c : Context) (temporarilyUnableToAttend receivingSpecializedHealthOrSocialServices : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (temporarilyUnableToAttend ∧ receivingSpecializedHealthOrSocialServices)

/-- Section 32. July 1 through June 30 of following year. -/
def schoolYear (c : Context) (startYear startMonth startDay endYear endMonth endDay : Nat) : Prop :=
  c.sectionApplies "32" ∧
    (startMonth = 7 ∧ startDay = 1 ∧ endYear = startYear + 1 ∧ endMonth = 6 ∧ endDay = 30)

/-- Section 33. Teacher participation with parents, staff and pupils in educational plan. -/
def teacherEducationalPlanParticipation (c : Context) (teacher collaboratingWithSchoolCommunity : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (teacher ∧ collaboratingWithSchoolCommunity)

/-- Section 34. Selected teacher pedagogical choices subject to educational plan and Act. -/
def selectedTeacherPedagogicalChoices (c : Context) (respectsPlanAndGoverningAct adaptsOptionalContent selectsMethodsMaterialsOrEvaluation : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (respectsPlanAndGoverningAct ∧ (adaptsOptionalContent ∨ selectsMethodsMaterialsOrEvaluation))

/-- Section 35. Archived conscientious refusal of denominational instruction. -/
def conscientiousInstructionRefusal (c : Context) (religiousDenominationInstruction conscienceGrounds : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (religiousDenominationInstruction ∧ conscienceGrounds)

/-- Section 36. Written notice before April 1 for next school year. -/
def conscienceNoticeForNextYear (c : Context) (writtenToPrincipal beforeAprilFirst : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (writtenToPrincipal ∧ beforeAprilFirst)

/-- Section 37. Teaching permit requirement with three exemptions. -/
def teachingPermitRequired (c : Context) (holdsTeachingPosition oneLesson casualSupply nonDiplomaInstruction : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (holdsTeachingPosition ∧ ¬ (oneLesson ∨ casualSupply ∨ nonDiplomaInstruction))

/-- Section 38. Ministerial issuance duty for qualifying applicant. -/
def ministerIssuesTeachingPermit (c : Context) (regulatoryRequirementsMet ministerIssued : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (regulatoryRequirementsMet → ministerIssued)

/-- Section 39. Discretionary conditional temporary permit route. -/
def temporaryTeachingPermit (c : Context) (missingPermanentRequirement compliesWithMinisterConditionsAndPeriod : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (missingPermanentRequirement ∧ compliesWithMinisterConditionsAndPeriod)

/-- Section 40. Discipline decision with committee recommendation, cause and reasons delivered. -/
def permitDisciplineDecision (c : Context) (committeeRecommended exceptionalCause substantiatedDecisionSentToTeacherAndBoard : Prop) : Prop :=
  c.sectionApplies "40" ∧
    (committeeRecommended ∧ exceptionalCause ∧ substantiatedDecisionSentToTeacherAndBoard)

/-- Section 41. Interested person's complaint to Minister seeking permit withdrawal. -/
def teacherPermitComplaint (c : Context) (interestedPerson filedWithMinister soughtPermitWithdrawal : Prop) : Prop :=
  c.sectionApplies "41" ∧
    (interestedPerson ∧ filedWithMinister ∧ soughtPermitWithdrawal)

/-- Section 42. Written and substantiated complaint with copy to teacher. -/
def teacherPermitComplaintContents (c : Context) (written substantiated copySentToTeacher : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (written ∧ substantiated ∧ copySentToTeacher)

/-- Section 43. Minister can require relief of duties during investigation when necessary. -/
def temporaryTeacherRelief (c : Context) (ministerConsidersNecessary duringInvestigation : Prop) : Prop :=
  c.sectionApplies "43" ∧
    (ministerConsidersNecessary ∧ duringInvestigation)

/-- Section 44. Referral to three-person ministerially appointed committee. -/
def teacherComplaintCommittee (c : Context) (members : Nat) (appointedByMinister complaintReferred : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (members = 3 ∧ appointedByMinister ∧ complaintReferred)

/-- Section 45. Inquiry committee statutory powers with imprisonment excluded. -/
def teacherInquiryCommissionPowers (c : Context) (powerUnderPublicInquiryCommissionsAct imprisonment : Prop) : Prop :=
  c.sectionApplies "45" ∧
    (powerUnderPublicInquiryCommissionsAct ∧ ¬ imprisonment)

/-- Section 46. Three members required for quorum. -/
def investigatingCommitteeQuorum (c : Context) (present : Nat) : Prop :=
  c.sectionApplies "46" ∧
    (present = 3)

/-- Section 47. Teacher receives copy if committee sets procedure or evidence rules. -/
def investigationRulesCopy (c : Context) (committeeEstablishedProcedureOrEvidenceRules copyToTeacher : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (committeeEstablishedProcedureOrEvidenceRules → copyToTeacher)

/-- Section 48. Teacher's right to opportunity to be heard before committee. -/
def teacherOpportunityToBeHeard (c : Context) (opportunityProvided : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (opportunityProvided)

/-- Section 49. Discretion to refuse or discontinue inquiry on prescribed grounds. -/
def refuseTeacherInvestigation (c : Context) (committeeConsidersFrivolous vexatious badFaith : Prop) : Prop :=
  c.sectionApplies "49" ∧
    (committeeConsidersFrivolous ∨ vexatious ∨ badFaith)

/-- Section 50. Notice and reasons to both parties plus report to Minister. -/
def refusalNotification (c : Context) (refusedInquiry noticeAndReasonsToTeacherAndComplainant reportToMinister : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (refusedInquiry → noticeAndReasonsToTeacherAndComplainant ∧ reportToMinister)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050
