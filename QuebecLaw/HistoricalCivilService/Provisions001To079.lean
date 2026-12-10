namespace QuebecLaw.HistoricalCivilService.Provisions001To079

/-- Applicability of the archived rule to the facts is supplied separately. -/
def underVerifiedHistoricalEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- F-3, s. 1. Default reference to Commission de la fonction publique du Québec. -/
def statutoryCommissionTerm (contextRequiresDifferentMeaning : Prop) : Prop :=
  ¬ contextRequiresDifferentMeaning

/-- F-3, s. 2. First three membership categories. -/
def civilServiceCategory (insideDepartmentHeadOfficerOrWorker outsideDepartmentOfficerOrWorker legislatureFunctionaryOrEmployee : Prop) : Prop :=
  insideDepartmentHeadOfficerOrWorker ∨ outsideDepartmentOfficerOrWorker ∨ legislatureFunctionaryOrEmployee

/-- F-3, s. 3. Commission may exclude qualifying casual or specified external positions with approval. -/
def casualOfficeExclusionGate (coveredPosition commissionFindsNeitherPracticableNorPublicInterest governmentApproves : Prop) : Prop :=
  coveredPosition ∧ commissionFindsNeitherPracticableNorPublicInterest ∧ governmentApproves

/-- F-3, s. 4. Three government-appointed members. -/
def commissionConstitution (allGovernmentAppointed : Prop) (members : Nat) : Prop :=
  allGovernmentAppointed ∧ members = 3

/-- F-3, s. 5. Government appoints chair from members. -/
def commissionChairAppointment (governmentAppoints appointeeIsCommissioner : Prop) : Prop :=
  governmentAppoints ∧ appointeeIsCommissioner

/-- F-3, s. 6. Commissioner tenure ends on reaching age 70. -/
def commissionerAgeBasedTenureEnds (ageYears : Nat) : Prop :=
  70 ≤ ageYears

/-- F-3, s. 7. Assembly address prerequisite to removal. -/
def commissionerRemovalGate (assemblyAddress : Prop) : Prop :=
  assemblyAddress

/-- F-3, s. 8. Government may temporarily replace absent or ill commissioner. -/
def temporaryCommissionerReplacement (unableBecauseOfAbsenceOrIllness appointedByGovernment forDurationUnable : Prop) : Prop :=
  unableBecauseOfAbsenceOrIllness ∧ appointedByGovernment ∧ forDurationUnable

/-- F-3, s. 9. Government-fixed commissioner salary may not be reduced. -/
def commissionerSalaryProtected (oldSalary proposedSalary : Nat) : Prop :=
  oldSalary ≤ proposedSalary

/-- F-3, s. 10. No other public office or business. -/
def uncompromisedCommissionerOffice (holdsOtherPublicOffice engagesInOtherBusiness : Prop) : Prop :=
  ¬ holdsOtherPublicOffice ∧ ¬ engagesInOtherBusiness

/-- F-3, s. 11. Government appoints secretary and requisite support officers. -/
def commissionSupportAppointments (appointedByGovernment prescribedManner secretaryOrNecessaryOfficer : Prop) : Prop :=
  appointedByGovernment ∧ prescribedManner ∧ secretaryOrNecessaryOfficer

/-- F-3, s. 12. Commission duty to test civil-service candidates. -/
def commissionTestsCandidateQualifications (candidateForAdmissionTransferOrPromotion : Prop) : Prop :=
  candidateForAdmissionTransferOrPromotion

/-- F-3, s. 13. Officials provide access, facilities, information and assistance required for Commission duties. -/
def commissionAccessAndAssistanceDuty (deputyOrFunctionary requestForCommissionDuties : Prop) : Prop :=
  deputyOrFunctionary ∧ requestForCommissionDuties

/-- F-3, s. 14. Inquiry powers and immunities incorporated from C-37. -/
def commissionInquiryPowers (commissionMemberOrDelegate conductingInvestigation : Prop) : Prop :=
  commissionMemberOrDelegate ∧ conductingInvestigation

/-- F-3, s. 15. Protection from suit for good-faith official acts. -/
def commissionGoodFaithImmunity (commissionMemberOfficerOrEmployee officialAct inDuties goodFaith : Prop) : Prop :=
  commissionMemberOfficerOrEmployee ∧ officialAct ∧ inDuties ∧ goodFaith

/-- F-3, s. 16. Archived injunction and extraordinary recourse restriction. -/
def officialRecourseRestriction (commissionMemberOrDelegate officialCapacity extraordinaryRecourseOrInjunction : Prop) : Prop :=
  commissionMemberOrDelegate ∧ officialCapacity ∧ extraordinaryRecourseOrInjunction

/-- F-3, s. 17. Commission regulation subject to approval and publication. -/
def commissionRegulationFormalities (internalGovernmentOrImplementation governmentApproved gazettePublished : Prop) : Prop :=
  internalGovernmentOrImplementation ∧ governmentApproved ∧ gazettePublished

/-- F-3, s. 18. Annual activity report and tabling. -/
def annualCommissionReport (preparedForYear laidBeforeAssembly : Prop) : Prop :=
  preparedForYear ∧ laidBeforeAssembly

/-- F-3, s. 19. Deputy directs and supervises department or body staff. -/
def deputySupervisionRole (deputyHead responsibleForDepartmentStaff : Prop) : Prop :=
  deputyHead ∧ responsibleForDepartmentStaff

/-- F-3, s. 20. Full-time service and assigned duties. -/
def deputyMinisterFullTimeDuty (givesFullTime performsDutiesAssignedByHeadOrGovernment : Prop) : Prop :=
  givesFullTime ∧ performsDutiesAssignedByHeadOrGovernment

/-- F-3, s. 21. Assistant acts or substitute appointed by head if both absent. -/
def deputyHeadTemporarySubstitution (deputyAbsent assistantDeputyAbsent substituteAppointedByHead : Prop) : Prop :=
  deputyAbsent ∧ (¬ assistantDeputyAbsent ∨ substituteAppointedByHead)

/-- F-3, s. 22. Commission classification requires government approval. -/
def civilServiceClassificationApproval (establishedByCommission approvedByGovernment : Prop) : Prop :=
  establishedByCommission ∧ approvedByGovernment

/-- F-3, s. 23. Commission may amend classification with approval. -/
def classificationAmendmentAuthority (commissionAmends governmentApproves : Prop) : Prop :=
  commissionAmends ∧ governmentApproves

/-- F-3, s. 24. Classification groups similar positions and describes character and rank. -/
def classificationTitleAndCoverage (classIncludesSimilarPositions titleReflectsCharacterAndRank : Prop) : Prop :=
  classIncludesSimilarPositions ∧ titleReflectsCharacterAndRank

/-- F-3, s. 25. Right of appeal from prejudicial classification decision. -/
def classificationAppeal (employeeConsidersClassificationDecisionPrejudicial conformsToCommissionRegulations : Prop) : Prop :=
  employeeConsidersClassificationDecisionPrejudicial ∧ conformsToCommissionRegulations

/-- F-3, s. 26. Classification descriptions do not restrict independent statutory authority. -/
def classificationDoesNotRestrictLegalPowers (legalPowerOtherwiseAvailable classificationDescription : Prop) : Prop :=
  legalPowerOtherwiseAvailable ∧ classificationDescription

/-- F-3, s. 27. Classification title required in specified records and documents. -/
def requiredClassificationTitle (recordWithinListedCategories usesSection24Title : Prop) : Prop :=
  recordWithinListedCategories → usesSection24Title

/-- F-3, s. 28. Government determination and appropriation condition for increased cost. -/
def compensationDecisionEffective (governmentFixesAfterCommissionRecommendation raisesExpenditure necessaryFundsVoted : Prop) : Prop :=
  governmentFixesAfterCommissionRecommendation ∧ (raisesExpenditure → necessaryFundsVoted)

/-- F-3, s. 29. Class salary may have range with intermediate rates. -/
def classCompensationScale (minimum maximum : Nat) : Prop :=
  minimum ≤ maximum

/-- F-3, s. 30. Above-minimum exceptions capped at class maximum. -/
def appointmentAboveMinimumGate (incumbentFromPermanentPosition commissionPermitsAboveMinimum : Prop) (salary classMaximum : Nat) : Prop :=
  (incumbentFromPermanentPosition ∨ commissionPermitsAboveMinimum) ∧ salary ≤ classMaximum

/-- F-3, s. 31. Increase for eligible permanent functionary below maximum. -/
def permanentOfficerRaiseGate (permanentCivilServant notAtMaximum compliesWithClassificationAndRegulations : Prop) : Prop :=
  permanentCivilServant ∧ notAtMaximum ∧ compliesWithClassificationAndRegulations

/-- F-3, s. 32. Additional compensation must have agreement or prescribed authority. -/
def extraCompensationGate (collectiveAgreementProvides authorizedPerRegulations : Prop) : Prop :=
  collectiveAgreementProvides ∨ authorizedPerRegulations

/-- F-3, s. 33. Existing salary continues pending lawful replacement. -/
def priorSalaryContinues (priorSalaryCompetentlyGranted replacementSalaryEstablished : Prop) : Prop :=
  priorSalaryCompetentlyGranted ∧ ¬ replacementSalaryEstablished

/-- F-3, s. 34. Appointment route for listed senior classes on Prime Minister’s recommendation. -/
def specifiedSeniorAppointmentGate (madeByGovernment primeMinisterRecommends : Prop) : Prop :=
  madeByGovernment ∧ primeMinisterRecommends

/-- F-3, s. 35. List eligibility, written plan certification and available appropriations. -/
def ordinaryAppointmentOrPromotionRequirements (eligibleOnCommissionList priorWrittenOrganizationCertification sufficientAppropriation : Prop) : Prop :=
  eligibleOnCommissionList ∧ priorWrittenOrganizationCertification ∧ sufficientAppropriation

/-- F-3, s. 36. Six continuous temporary months and listed working French for ordinary permanency. -/
def ordinaryPermanencyPrerequisites (frenchWorkingKnowledgeOnCommissionList : Prop) (continuousTemporaryMonths : Nat) : Prop :=
  frenchWorkingKnowledgeOnCommissionList ∧ 6 ≤ continuousTemporaryMonths

/-- F-3, s. 37. Regulation may lengthen temporary service or allow immediate permanency for specified positions. -/
def regulationCanVaryPermanency (requiresLongerTemporaryPeriod permitsImmediatePermanency : Prop) : Prop :=
  requiresLongerTemporaryPeriod ∨ permitsImmediatePermanency

/-- F-3, s. 38. Commission extension limited to six months each. -/
def temporaryExtensionLength (extensionGrantedByCommission : Prop) (months : Nat) : Prop :=
  extensionGrantedByCommission ∧ months ≤ 6

/-- F-3, s. 39. Examination prerequisite to listing subject to regulation. -/
def eligibilityListExamination (passedThroughRequiredExamination regulatoryException : Prop) : Prop :=
  passedThroughRequiredExamination ∨ regulatoryException

/-- F-3, s. 40. Initial notice and referral sequence for vacancy. -/
def vacancyReferralChain (deputyNotifiesMinisterWithoutDelay ministerForwardsToCommission : Prop) : Prop :=
  deputyNotifiesMinisterWithoutDelay ∧ ministerForwardsToCommission

/-- F-3, s. 41. Permanent eligibility list for designated classes. -/
def permanentEligibilityList (classDesignatedByCommissionRegulation : Prop) : Prop :=
  classDesignatedByCommissionRegulation

/-- F-3, s. 42. Admission of appointable persons to class examination. -/
def admissionToCommissionExamination (appointableToPositionOfExamClassUnderLawAndRegulations : Prop) : Prop :=
  appointableToPositionOfExamClassUnderLawAndRegulations

/-- F-3, s. 43. Commission-regulated examination notice. -/
def examinationNotice (noticeGivenAsPrescribedByCommissionRegulations : Prop) : Prop :=
  noticeGivenAsPrescribedByCommissionRegulations

/-- F-3, s. 44. Historical fraud or regulation-breach fine range. -/
def examinationFraudFineRange (fineDollars : Nat) : Prop :=
  50 ≤ fineDollars ∧ fineDollars ≤ 200

/-- F-3, s. 45. Historical personation fine range. -/
def examinationPersonationFineRange (fineDollars : Nat) : Prop :=
  100 ≤ fineDollars ∧ fineDollars ≤ 500

/-- F-3, s. 46. Surplus permanent officers become supernumeraries in class. -/
def supernumeraryStatusTrigger (permanentInClass exceedsAllowedOrganizationPositions : Prop) : Prop :=
  permanentInClass ∧ exceedsAllowedOrganizationPositions

/-- F-3, s. 47. Oath prerequisite for designated permanent or office roles. -/
def requiredPriorCivilServiceOath (coveredOfficeholder oathOrAffirmationMadeBeforeDutiesAndSalary : Prop) : Prop :=
  coveredOfficeholder → oathOrAffirmationMadeBeforeDutiesAndSalary

/-- F-3, s. 48. Additional oath applies to enumerated roles or other required functionaries. -/
def additionalOathRequired (coveredClerkEmployeeDeputyOrSeniorOfficer requiredOfOtherFunctionary : Prop) : Prop :=
  coveredClerkEmployeeDeputyOrSeniorOfficer ∨ requiredOfOtherFunctionary

/-- F-3, s. 49. Oath and affirmation before authorized person. -/
def oathAdministratorAuthorized (authorizedUnderGovernmentRegulation : Prop) : Prop :=
  authorizedUnderGovernmentRegulation

/-- F-3, s. 50. Oath certificate forwarded to Clerk. -/
def oathCertificateForwarding (certificateOfOathOrAffirmation sentToExecutiveCouncilClerk : Prop) : Prop :=
  certificateOfOathOrAffirmation ∧ sentToExecutiveCouncilClerk

/-- F-3, s. 51. Clerk keeps oath register. -/
def oathRegisterDuty (coveredOathsAndAffirmationsRecorded : Prop) : Prop :=
  coveredOathsAndAffirmationsRecorded

/-- F-3, s. 52. Immediate dismissal through statutory manner for oath violation. -/
def oathViolationDismissalTrigger (coveredDeputyFunctionaryOrOfficeMember violatesOathOrAffirmation : Prop) : Prop :=
  coveredDeputyFunctionaryOrOfficeMember ∧ violatesOathOrAffirmation

/-- F-3, s. 53. Covered unsuccessful candidate may return within eight days following proclamation. -/
def formerCandidateMayResumePosition (coveredResignationToRun anotherCandidateProclaimedElected : Prop) (daysAfterProclamation : Nat) : Prop :=
  coveredResignationToRun ∧ anotherCandidateProclaimedElected ∧ daysAfterProclamation ≤ 8

/-- F-3, s. 54. Agreement governs listed employment subjects where it provides applicable terms. -/
def coveredCollectiveAgreementPriority (listedSubject relevantCollectiveAgreementProvision : Prop) : Prop :=
  listedSubject ∧ relevantCollectiveAgreementProvision

/-- F-3, s. 55. Sundays and holidays fixed by law are the only observed holidays. -/
def civilServiceObservedHoliday (sunday statutoryHoliday : Prop) : Prop :=
  sunday ∨ statutoryHoliday

/-- F-3, s. 56. Proportional daily salary deduction. -/
def unauthorizedAbsenceSalaryDeduction (employeeAbsent withoutPermission : Prop) : Prop :=
  employeeAbsent ∧ withoutPermission

/-- F-3, s. 57. Government may make ethics and discipline standards on recommendation. -/
def ethicsRegulationGovernmentAuthority (civilServiceMinisterRecommends governmentMakesRegulation : Prop) : Prop :=
  civilServiceMinisterRecommends ∧ governmentMakesRegulation

/-- F-3, s. 58. Historical restriction on partisan election work. -/
def partisanWorkProhibited (coveredOfficerOrPermanentWorker partisanWorkInFederalOrProvincialElection : Prop) : Prop :=
  coveredOfficerOrPermanentWorker ∧ partisanWorkInFederalOrProvincialElection

/-- F-3, s. 59. Bars intimidation into political partisanship or retaliation for refusal. -/
def politicalIntimidationOrRetaliation (targetCovered intimidationOrThreatsToInduce punishesRefusal : Prop) : Prop :=
  targetCovered ∧ (intimidationOrThreatsToInduce ∨ punishesRefusal)

/-- F-3, s. 60. Conflicting holdings with prompt-disposal inheritance/gift exception. -/
def conflictInterestForfeitureGate (officeholder conflictingInterest inheritsOrReceivesGift promptlyRenouncesOrDisposes : Prop) : Prop :=
  officeholder ∧ conflictingInterest ∧ ¬ (inheritsOrReceivesGift ∧ promptlyRenouncesOrDisposes)

/-- F-3, s. 61. Restricts external professional practice of specified officials. -/
def professionalPracticeRestriction (coveredProfessionalOrDegreePosition practicesOutsideGovernmentOrBodyAccount : Prop) : Prop :=
  coveredProfessionalOrDegreePosition ∧ practicesOutsideGovernmentOrBodyAccount

/-- F-3, s. 62. Suspension for misconduct or negligent duty performance. -/
def departmentHeadMaySuspend (actorDepartmentHead employeeOrDeputyMisconductOrNegligence : Prop) : Prop :=
  actorDepartmentHead ∧ employeeOrDeputyMisconductOrNegligence

/-- F-3, s. 63. Deputy authority and designated officer route for external employees. -/
def alternateSuspensionAuthority (deputyHead outsideServiceEmployee speciallyAuthorizedOfficerInWriting : Prop) : Prop :=
  deputyHead ∨ (outsideServiceEmployee ∧ speciallyAuthorizedOfficerInWriting)

/-- F-3, s. 64. Immediate written reasons and two-month limit absent Commission assent. -/
def suspensionReportingAndDuration (immediateWrittenReasonsToCommission commissionAssentsLonger : Prop) (months : Nat) : Prop :=
  immediateWrittenReasonsToCommission ∧ (months ≤ 2 ∨ commissionAssentsLonger)

/-- F-3, s. 65. Unpaid suspension subject to order. -/
def suspensionSalaryWithheld (underSuspension commissionOrHeadOrdersPay : Prop) : Prop :=
  underSuspension ∧ ¬ commissionOrHeadOrdersPay

/-- F-3, s. 66. Inquiry with hearing and written recommendation for specified covered dismissal. -/
def permanentDismissalProcedure (coveredOfficersOutsideCollectiveAgreement writtenCommissionRecommendation opportunityToBeHeardWithWitnesses : Prop) : Prop :=
  coveredOfficersOutsideCollectiveAgreement ∧ writtenCommissionRecommendation ∧ opportunityToBeHeardWithWitnesses

/-- F-3, s. 67. Cancellation without Commission written recommendation. -/
def temporaryAppointmentCancellation (appointmentTemporary : Prop) : Prop :=
  appointmentTemporary

/-- F-3, s. 68. Salary and wage payments from voted funds. -/
def civilServicePayAppropriations (paymentForDeputyOfficerOrWorker fromAnnualVotedFunds : Prop) : Prop :=
  paymentForDeputyOfficerOrWorker ∧ fromAnnualVotedFunds

/-- F-3, s. 69. Prompt notice to Comptroller of Finance for listed actions. -/
def staffActionNotification (appointmentPromotionSuspensionOrDismissal : Prop) : Prop :=
  appointmentPromotionSuspensionOrDismissal

/-- F-3, s. 70. One year of continuous private-office service and written recommendation for permanency. -/
def privateSecretaryPermanencyGate (coveredPrivateOfficeAppointment writtenRecommendationByAppointor : Prop) (continuousYears : Nat) : Prop :=
  coveredPrivateOfficeAppointment ∧ writtenRecommendationByAppointor ∧ 1 ≤ continuousYears

/-- F-3, s. 71. Extra salary for qualifying serving private office employee. -/
def privateSecretarySalarySupplement (alreadyCivilServant actsAsPrivateOrAssociateSecretary supplementFixedByCompetentAuthority : Prop) : Prop :=
  alreadyCivilServant ∧ actsAsPrivateOrAssociateSecretary ∧ supplementFixedByCompetentAuthority

/-- F-3, s. 72. Excluded divisions subject to express carvebacks. -/
def privateSecretaryDivisionException (coveredPrivateSecretaryOrAssistant withinDivision6Or10 isSection53Paragraph2OrSection59 : Prop) : Prop :=
  coveredPrivateSecretaryOrAssistant ∧ withinDivision6Or10 ∧ ¬ isSection53Paragraph2OrSection59

/-- F-3, s. 73. Statutory union recognition for nonexcluded Labour Code civil-service employees. -/
def recognizedUnionRepresentation (civilServiceEmployeeUnderLabourCode withinListedExcludedGroup : Prop) : Prop :=
  civilServiceEmployeeUnderLabourCode ∧ ¬ withinListedExcludedGroup

/-- F-3, s. 74. Two separate certified-equivalent groups for §73. -/
def recognizedSeparateBargainingGroups (employeeIsFunctionary employeeIsWorkman : Prop) : Prop :=
  employeeIsFunctionary ∨ employeeIsWorkman

/-- F-3, s. 75. Certification on qualifying joint committee recommendation. -/
def excludedGroupCertification (eligibleSection73Group governmentActs jointCommitteeRecommends halfCommitteeRepresentsGroup : Prop) : Prop :=
  eligibleSection73Group ∧ governmentActs ∧ jointCommitteeRecommends ∧ halfCommitteeRepresentsGroup

/-- F-3, s. 76. Majority consent for multi-professional certification and absolute majority for addition of clause c group. -/
def multiProfessionalGroupCertification (majorityOfRelevantProfessionEmployeesConsent includesClauseCGroup clauseCAbsoluteMajorityConsent : Prop) : Prop :=
  majorityOfRelevantProfessionEmployeesConsent ∧ (includesClauseCGroup → clauseCAbsoluteMajorityConsent)

/-- F-3, s. 77. Affiliation conditional on political and party financing restrictions. -/
def civilServiceAssociationAffiliation (constitutionForbidsPartyPoliticsAndFinancing affiliateRespectsProhibitions : Prop) : Prop :=
  constitutionForbidsPartyPoliticsAndFinancing ∧ affiliateRespectsProhibitions

/-- F-3, s. 78. Affiliation prohibited for covered associations. -/
def peaceOfficerAssociationAffiliationBar (associationWithinSection73ClauseD : Prop) : Prop :=
  associationWithinSection73ClauseD

/-- F-3, s. 79. Section 78 group cannot strike. Other groups need prescribed essential-service determination. -/
def statutoryStrikeRestriction (section78Group priorAgreementOrLabourCourtDecisionSetsEssentialServices : Prop) : Prop :=
  section78Group ∨ ¬ priorAgreementOrLabourCourtDecisionSetsEssentialServices

end QuebecLaw.HistoricalCivilService.Provisions001To079
