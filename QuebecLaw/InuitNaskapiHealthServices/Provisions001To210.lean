namespace QuebecLaw.InuitNaskapiHealthServices.Provisions001To210

/-- Verify the archived version, territorial scope and transition rules before application. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- S-4.2, s. 0.1. Tracks the territorial extent of the Act’s continued application. -/
def territorialApplication (law : Applicability)
    (inPartIV1 inPartIV3 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inPartIV1 ∨ inPartIV3)

/-- S-4.2, s. 0.2. Models ministerial substitution for the agency in Part IV.3 territory. -/
def ministerReplacesAgency (law : Applicability)
    (inPartIV3 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inPartIV3)

/-- S-4.2, s. 1. Models the plan’s capacity objective. -/
def planObjectives (law : Applicability)
    (maintainAndImprovePhysicalMentalSocialCapacity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (maintainAndImprovePhysicalMentalSocialCapacity)

/-- S-4.2, s. 2. Models the resources covered by the organizational structure. -/
def organizationalResources (law : Applicability)
    (structuresHumanMaterialAndFinancialResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (structuresHumanMaterialAndFinancialResources)

/-- S-4.2, s. 3. Models the user-centered principle guiding management and delivery. -/
def userCenteredManagement (law : Applicability)
    (interestsAndNeedsOfUsersGuideDecisions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (interestsAndNeedsOfUsersGuideDecisions)

/-- S-4.2, s. 4. Models information entitlement for available services and access terms. -/
def serviceAccessInformation (law : Applicability)
    (informationAboutCommunityServices accessTermsProvided : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informationAboutCommunityServices ∧ accessTermsProvided)

/-- S-4.2, s. 5. Models selected qualities of owed services. -/
def serviceQuality (law : Applicability)
    (continuous personalized safe adequateScientificHumanSocial : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (continuous ∧ personalized ∧ safe ∧ adequateScientificHumanSocial)

/-- S-4.2, s. 6. Models the statutory choice rights. -/
def chooseProfessionalOrInstitution (law : Applicability)
    (choiceOfProfessional choiceOfInstitution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (choiceOfProfessional ∧ choiceOfInstitution)

/-- S-4.2, s. 7. Models trigger for institution’s duty to ensure required care. -/
def emergencyCareDuty (law : Applicability)
    (lifeEndangered integrityEndangered institutionRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((lifeEndangered ∨ integrityEndangered) ∧ institutionRequested)

/-- S-4.2, s. 8. Models selected information entitlements before consent. -/
def preConsentInformation (law : Applicability)
    (informedOfState informedAsFarAsPossibleOfOptionsAndRisks : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informedOfState ∧ informedAsFarAsPossibleOfOptionsAndRisks)

/-- S-4.2, s. 9. Models authorization of care on classified consent facts. -/
def careConsentGate (law : Applicability)
    (consented validRepresentativeApproval : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (consented ∨ validRepresentativeApproval)

/-- S-4.2, s. 9.2. Models interference with a right of access to a covered services location. -/
def accessInterferenceProhibition (law : Applicability)
    (hindersAccess rightOfAccess qualifyingPlace : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (hindersAccess ∧ rightOfAccess ∧ qualifyingPlace)

/-- S-4.2, s. 10. Models trigger for participating in health or welfare decisions. -/
def userParticipation (law : Applicability)
    (user decisionAffectsHealthOrWelfare : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∧ decisionAffectsHealthOrWelfare)

/-- S-4.2, s. 11. Models right to accompaniment and assistance in covered circumstances. -/
def userCompanion (law : Applicability)
    (user seeksInformationOrStepsRegardingCoveredService : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∧ seeksInformationOrStepsRegardingCoveredService)

/-- S-4.2, s. 12. Recognizes exercise of rights by a qualified representative. -/
def rightsByRepresentative (law : Applicability)
    (representativeRecognizedUnderApplicablePriority : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (representativeRecognizedUnderApplicablePriority)

/-- S-4.2, s. 13. Models organizational and resource limits on specified §§5–6 rights. -/
def rightsResourceConstraints (law : Applicability)
    (withinOrganizationalAndOperationalFramework withinResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinOrganizationalAndOperationalFramework ∧ withinResources)

/-- S-4.2, s. 14. Models two permission routes to cease lodging after discharge. -/
def postDischargeLodgingCessation (law : Applicability)
    (homeReturnOrIntegrationPossible alternateAdmissionAssured requiredServicesAvailableThere : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (homeReturnOrIntegrationPossible ∨ alternateAdmissionAssured ∧ requiredServicesAvailableThere)

/-- S-4.2, s. 15. Models the qualified English-language service entitlement. -/
def englishServices (law : Applicability)
    (englishSpeaking consistentWithResourcesAndStructure withinAccessProgram : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (englishSpeaking ∧ consistentWithResourcesAndStructure ∧ withinAccessProgram)

/-- S-4.2, s. 16. Models preservation of fault remedies against classified actors. -/
def faultRemedyPreserved (law : Applicability)
    (remedyAgainstCoveredActorForFault : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (remedyAgainstCoveredActorForFault)

/-- S-4.2, s. 16.1. Models the spatial and facility scope of the protected-area paragraph. -/
def protectedZoneGate (law : Applicability)
    (distanceMetres : Nat)
    (qualifyingFacilityOrPremises : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (distanceMetres ≤ 50 ∧ qualifyingFacilityOrPremises)

/-- S-4.2, s. 29. Models duty to enact an institutional complaint-procedure by-law. -/
def institutionalComplaintBylaw (law : Applicability)
    (boardMadeComplaintProcedureBylaw : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (boardMadeComplaintProcedureBylaw)

/-- S-4.2, s. 30. Models appointment authority for local commissioner. -/
def localCommissionerAppointment (law : Applicability)
    (appointedByInstitutionBoard : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedByInstitutionBoard)

/-- S-4.2, s. 30.1. Models board’s independent-person test. -/
def localCommissionerIndependence (law : Applicability)
    (boardFindsPersonIndependent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (boardFindsPersonIndependent)

/-- S-4.2, s. 31. Models continuing board independence duty. -/
def boardSafeguardsIndependence (law : Applicability)
    (measuresMaintainLocalCommissionerIndependenceAtAllTimes : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresMaintainLocalCommissionerIndependenceAtAllTimes)

/-- S-4.2, s. 32. Models the relevance of commissioner’s assessment for expert consultation. -/
def commissionerExpertConsultation (law : Applicability)
    (considersExpertiseNecessary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (considersExpertiseNecessary)

/-- S-4.2, s. 33. Models commissioner responsibility to board for user rights and complaint processing. -/
def localCommissionerAccountability (law : Applicability)
    (answerableToBoardForRightsAndComplaints : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (answerableToBoardForRightsAndComplaints)

/-- S-4.2, s. 33.1. Models threatened health or welfare threshold for commissioner intervention. -/
def riskInterventionThreshold (law : Applicability)
    (reasonableGroundsForThreatToHealthOrWelfare : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableGroundsForThreatToHealthOrWelfare)

/-- S-4.2, s. 34. Models the requirement for both local complaint formats. -/
def localComplaintFormats (law : Applicability)
    (allowsVerbal allowsWritten : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (allowsVerbal ∧ allowsWritten)

/-- S-4.2, s. 35. Models alternative commissioner grounds assessed on summary review. -/
def localSummaryDismissal (law : Applicability)
    (frivolous vexatious badFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (frivolous ∨ vexatious ∨ badFaith)

/-- S-4.2, s. 36. Models trigger for required relevant information from a covered person. -/
def localExaminationInformation (law : Applicability)
    (commissionerRequiresInformationForExamination : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commissionerRequiresInformationForExamination)

/-- S-4.2, s. 37. Models referral trigger for a practice or conduct disciplinary review. -/
def localPracticeDisciplineGate (law : Applicability)
    (commissionerBroughtPracticeOrConductToAttentionUnder33 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commissionerBroughtPracticeOrConductToAttentionUnder33)

/-- S-4.2, s. 39. Models order membership and seriousness gates for transmitting complaint. -/
def employeeProfessionalOrderReferral (law : Applicability)
    (employeeBelongsToOrder boardFindsGravityWarrants : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeBelongsToOrder ∧ boardFindsGravityWarrants)

/-- S-4.2, s. 40. Models delayed response trigger for further review avenue. -/
def localComplaintDelay (law : Applicability)
    (noConclusionsCommunicatedWithin45DaysAfterReceipt : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noConclusionsCommunicatedWithin45DaysAfterReceipt)

/-- S-4.2, s. 41. Models inclusion of a resident in the defined category subject to context. -/
def professionalIncludesResident (law : Applicability)
    (resident contextIndicatesOtherwise : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (resident ∧ ¬ contextIndicatesOtherwise)

/-- S-4.2, s. 42. Models the professional subject scope for examiner procedure. -/
def medicalExaminerProfessionalComplaints (law : Applicability)
    (concernsPhysicianDentistPharmacistOrResident : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (concernsPhysicianDentistPharmacistOrResident)

/-- S-4.2, s. 43. Models continuing independence protection. -/
def boardProtectsMedicalExaminerIndependence (law : Applicability)
    (measuresProtectIndependenceThroughoutFunctions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresProtectIndependenceThroughoutFunctions)

/-- S-4.2, s. 44. Models extension of the medical examiner process to a complaint by someone other than a user or representative. -/
def medicalExaminerNonuserComplaints (law : Applicability)
    (concernsPhysicianDentistPharmacistOrResident madeByOtherThanUserOrRepresentative : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (concernsPhysicianDentistPharmacistOrResident ∧ madeByOtherThanUserOrRepresentative)

/-- S-4.2, s. 45. Models the referral trigger for the specified professional complaint. -/
def professionalComplaintReferral (law : Applicability)
    (userMadeComplaint concernsPhysicianDentistPharmacistOrResident : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userMadeComplaint ∧ concernsPhysicianDentistPharmacistOrResident)

/-- S-4.2, s. 46. Models factors in choosing how to handle a professional complaint. -/
def examinerComplaintRouteFactors (law : Applicability)
    (considersNatureOfFacts considersCareQualitySignificance : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (considersNatureOfFacts ∧ considersCareQualitySignificance)

/-- S-4.2, s. 47. Models trigger for conclusions communication in that complaint route. -/
def examinerConclusionsScope (law : Applicability)
    (proceedsUnder46FirstParagraphSubparagraph1 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedsUnder46FirstParagraphSubparagraph1)

/-- S-4.2, s. 48. Models selected scope conditions on the medical complaint disciplinary rule. -/
def medicalComplaintDisciplineScope (law : Applicability)
    (examiningComplaint professionalServesOnRelevantCouncil : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (examiningComplaint ∧ professionalServesOnRelevantCouncil)

/-- S-4.2, s. 49. Models the examiner-delay trigger. -/
def medicalComplaintDelay (law : Applicability)
    (noConclusionsWithin45DaysAfterReferral : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noConclusionsWithin45DaysAfterReferral)

/-- S-4.2, s. 50. Models two triggers for medical examiner reporting. -/
def examinerReportFrequency (law : Applicability)
    (annualDue examinerFindsAdditionalReportWarranted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ examinerFindsAdditionalReportWarranted)

/-- S-4.2, s. 51. Models required size of the review committee. -/
def reviewCommitteeMemberCount (law : Applicability)
    (appointedMembers : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedMembers = 3)

/-- S-4.2, s. 52. Models discipline exception to review of examiner handling. -/
def reviewCommitteeDisciplineException (law : Applicability)
    (referredForDisciplinaryInvestigation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ referredForDisciplinaryInvestigation)

/-- S-4.2, s. 53. Models disagreement as a basis to request committee review. -/
def userReviewDisagreement (law : Applicability)
    (userDisagreesWithMedicalExaminerConclusions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userDisagreesWithMedicalExaminerConclusions)

/-- S-4.2, s. 53.0.1. Models application of §53 to the professional with adaptations. -/
def professionalMaySeekReview (law : Applicability)
    (professionalConcernedByComplaint : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalConcernedByComplaint)

/-- S-4.2, s. 54. Models the forwarding deadline and full complaint record. -/
def complaintRecordTransmission (law : Applicability)
    (daysSinceReceivingCopy : Nat)
    (entireRecordForwarded : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceReceivingCopy ≤ 5 ∧ entireRecordForwarded)

/-- S-4.2, s. 55. Models three opportunities to present observations. -/
def reviewParticipation (law : Applicability)
    (userAllowed professionalAllowed examinerAllowed : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userAllowed ∧ professionalAllowed ∧ examinerAllowed)

/-- S-4.2, s. 56. Models the scope of finality for a committee opinion. -/
def committeeConclusionFinality (law : Applicability)
    (isLocalAuthorityReviewCommitteeOpinion : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (isLocalAuthorityReviewCommitteeOpinion)

/-- S-4.2, s. 57. Models annual or discretionary report triggers. -/
def reviewCommitteeReports (law : Applicability)
    (annualDue committeeFindsReportWarranted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ committeeFindsReportWarranted)

/-- S-4.2, s. 58. Models the cited referral basis for the disciplinary branch. -/
def professionalComplaintDisciplinaryScope (law : Applicability)
    (pursuantTo46FirstParagraphSubparagraph2 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (pursuantTo46FirstParagraphSubparagraph2)

/-- S-4.2, s. 59. Models the board’s gravity assessment as referral trigger. -/
def boardProfessionalOrderReferral (law : Applicability)
    (gravityWarrantsInBoardOpinion : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (gravityWarrantsInBoardOpinion)

/-- S-4.2, s. 60. Models one route to direct agency complaint. -/
def communityOrganizationAgencyComplaint (law : Applicability)
    (usesServicesOfCoveredCommunityOrganization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (usesServicesOfCoveredCommunityOrganization)

/-- S-4.2, s. 62. Models duty to adopt the regional complaint procedure. -/
def agencyComplaintBylaw (law : Applicability)
    (agencyBoardMadeExaminationBylaw : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyBoardMadeExaminationBylaw)

/-- S-4.2, s. 63. Models regional commissioner appointing authority. -/
def regionalCommissionerAppointment (law : Applicability)
    (appointedByAgencyBoard : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedByAgencyBoard)

/-- S-4.2, s. 64. Models board’s continuing independence safeguard duty. -/
def regionalCommissionerIndependence (law : Applicability)
    (measuresPreserveIndependenceAtAllTimes : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresPreserveIndependenceAtAllTimes)

/-- S-4.2, s. 65. Models necessity assessment for consultation. -/
def regionalCommissionerExpertGate (law : Applicability)
    (commissionerConsidersExpertiseNecessary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commissionerConsidersExpertiseNecessary)

/-- S-4.2, s. 66. Models regional commissioner responsibility to the board regarding protected rights. -/
def regionalCommissionerAccountability (law : Applicability)
    (accountableToAgencyBoardForProtectedRights : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accountableToAgencyBoardForProtectedRights)

/-- S-4.2, s. 67. Models verbal and written options for covered regional complainants. -/
def regionalComplaintFormats (law : Applicability)
    (allowsVerbal allowsWritten : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (allowsVerbal ∧ allowsWritten)

/-- S-4.2, s. 68. Models alternative grounds for regional summary dismissal. -/
def regionalSummaryDismissal (law : Applicability)
    (frivolous vexatious badFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (frivolous ∨ vexatious ∨ badFaith)

/-- S-4.2, s. 69. Models trigger for obtaining applicable information. -/
def regionalComplaintEvidence (law : Applicability)
    (commissionerRequiresInformationForComplaint : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commissionerRequiresInformationForComplaint)

/-- S-4.2, s. 70. Models grounding referral in §66 procedure. -/
def regionalPracticeDisciplineGate (law : Applicability)
    (practiceBroughtToAttentionUnder66 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (practiceBroughtToAttentionUnder66)

/-- S-4.2, s. 72. Models delayed conclusions trigger. -/
def regionalConclusionDelay (law : Applicability)
    (noConclusionsWithin45DaysAfterReceipt : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noConclusionsWithin45DaysAfterReceipt)

/-- S-4.2, s. 73. Models prohibition of actual or attempted reprisals against actual or intended complainants. -/
def complaintReprisals (law : Applicability)
    (complainsOrIntendsCoveredComplaint reprisalTakenOrAttempted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (complainsOrIntendsCoveredComplaint ∧ reprisalTakenOrAttempted)

/-- S-4.2, s. 74. Models the civil action bar attributable to a good-faith complaint. -/
def goodFaithComplaintCivilBar (law : Applicability)
    (goodFaithComplaintUnderChapter actionBecauseOfComplaint : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (goodFaithComplaintUnderChapter ∧ actionBecauseOfComplaint)

/-- S-4.2, s. 75. Models conditions for the proceedings bar. -/
def complaintOfficerGoodFaithProtection (law : Applicability)
    (coveredActor actedOrOmittedInFunctions goodFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredActor ∧ actedOrOmittedInFunctions ∧ goodFaith)

/-- S-4.2, s. 76. Models jurisdictional exception to restriction on judicial review. -/
def complaintJudicialReviewException (law : Applicability)
    (questionOfJurisdiction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (questionOfJurisdiction)

/-- S-4.2, s. 76.1. Models when a Court of Appeal judge can summarily annul a disposition. -/
def summaryAnnulmentGate (law : Applicability)
    (applicationMade contravenes75 contravenes76 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationMade ∧ (contravenes75 ∨ contravenes76))

/-- S-4.2, s. 76.2. Models context gate for protection of statements or information. -/
def complaintEvidenceProtection (law : Applicability)
    (statementMadeDuringComplaintOrIntervention : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (statementMadeDuringComplaintOrIntervention)

/-- S-4.2, s. 76.3. Models timing of the oath requirement. -/
def complaintOathBeforeFunctions (law : Applicability)
    (coveredActor startingFunctions oathAlreadyTaken : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredActor ∧ startingFunctions → oathAlreadyTaken)

/-- S-4.2, s. 76.4. Models limitation on compulsion concerning confidential official information. -/
def complaintConfidentialCompulsionBar (law : Applicability)
    (coveredActor confidentialOfficialInformation confirmsOnlyConfidentialNature : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredActor ∧ confidentialOfficialInformation ∧ ¬ confirmsOnlyConfidentialNature)

/-- S-4.2, s. 76.5. Models the bar on construing records as admissions of misconduct for civil liability. -/
def complaintRecordNotAdmission (law : Applicability)
    (materialInComplaintOrInterventionRecord inferenceOfMisconductForCivilLiability : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (materialInComplaintOrInterventionRecord ∧ inferenceOfMisconductForCivilLiability)

/-- S-4.2, s. 76.6. Models region and consultation gates for ministerial mandate. -/
def communityAssistanceMandate (law : Applicability)
    (agencyConsulted communityOrganizationInRegion : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyConsulted ∧ communityOrganizationInRegion)

/-- S-4.2, s. 76.7. Models duty to assist a user on request. -/
def communityComplaintAssistance (law : Applicability)
    (organizationHasMandate userRequestedAssistance : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (organizationHasMandate ∧ userRequestedAssistance)

/-- S-4.2, s. 76.8. Models source of the record-content requirements. -/
def complaintRecordContentRegulation (law : Applicability)
    (recordContentDeterminedBySection505Regulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (recordContentDeterminedBySection505Regulation)

/-- S-4.2, s. 76.9. Models confidentiality scope based on statutory uses of the record. -/
def complaintRecordConfidentiality (law : Applicability)
    (keptForDivisionsIToIII : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (keptForDivisionsIToIII)

/-- S-4.2, s. 76.10. Models institution’s annual or agency-requested reporting. -/
def institutionReportFrequency (law : Applicability)
    (annualDue agencyRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ agencyRequested)

/-- S-4.2, s. 76.11. Models an item in required report contents. -/
def reportActivitySummary (law : Applicability)
    (incorporatesLocalCommissionerSummary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (incorporatesLocalCommissionerSummary)

/-- S-4.2, s. 76.12. Models annual summarization of institutional board reports. -/
def agencySummaryReport (law : Applicability)
    (annualReportSummarizesInstitutionReports : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualReportSummarizesInstitutionReports)

/-- S-4.2, s. 76.13. Models special reporting on ministerial request. -/
def ministerRequestedReport (law : Applicability)
    (ministerRequested requestedItemWithinStatutoryScope : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerRequested ∧ requestedItemWithinStatutoryScope)

/-- S-4.2, s. 76.14. Models 30-day National Assembly tabling period. -/
def agencyReportsTablingDeadline (law : Applicability)
    (daysFromStatutoryReference : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysFromStatutoryReference ≤ 30)

/-- S-4.2, s. 77. Preserves revisory committee powers derived from the cited provision. -/
def revisoryCommitteePowersPreserved (law : Applicability)
    (powerUnderHealthInsuranceAct41 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (powerUnderHealthInsuranceAct41)

/-- S-4.2, s. 78. Models monetary limit on subrogation against a third party. -/
def governmentSubrogationLimit (law : Applicability)
    (recoveryAmount serviceCost : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (recoveryAmount ≤ serviceCost)

/-- S-4.2, s. 78.1. Models the operator classification for claiming recoverable costs. -/
def specializedMedicalCentreRecoveryScope (law : Applicability)
    (operatorOfCentreDefinedIn3333 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatorOfCentreDefinedIn3333)

/-- S-4.2, s. 79. Models alternative statutory centre classes. -/
def recognizedCentreClass (law : Applicability)
    (localCommunity hospital childAndYouthProtection residentialLongTermCare rehabilitation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (localCommunity ∨ hospital ∨ childAndYouthProtection ∨ residentialLongTermCare ∨ rehabilitation)

/-- S-4.2, s. 80. Models basic primary care in local community centre mission. -/
def localCommunityMission (law : Applicability)
    (offersBasicPrimaryLevelHealthAndSocialServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offersBasicPrimaryLevelHealthAndSocialServices)

/-- S-4.2, s. 81. Models core hospital mission components. -/
def hospitalMission (law : Applicability)
    (offersDiagnosticServices offersGeneralAndSpecializedMedicalCare : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offersDiagnosticServices ∧ offersGeneralAndSpecializedMedicalCare)

/-- S-4.2, s. 82. Models one component of regional youth protection centre mission. -/
def youthProtectionMission (law : Applicability)
    (regionalPsychosocialServices includesSocialEmergency : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regionalPsychosocialServices ∧ includesSocialEmergency)

/-- S-4.2, s. 83. Models temporary and permanent residential settings. -/
def residentialCentreMission (law : Applicability)
    (alternativeEnvironment providedTemporarily providedPermanently : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (alternativeEnvironment ∧ (providedTemporarily ∨ providedPermanently))

/-- S-4.2, s. 84. Models service components of rehabilitation centre mission. -/
def rehabilitationCentreMission (law : Applicability)
    (offersAdjustment offersRehabilitation offersSocialIntegration : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offersAdjustment ∧ offersRehabilitation ∧ offersSocialIntegration)

/-- S-4.2, s. 85. Models the hospital centre class alternatives. -/
def hospitalCentreClasses (law : Applicability)
    (generalAndSpecialized psychiatric : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (generalAndSpecialized ∨ psychiatric)

/-- S-4.2, s. 86. Models classification by clientele served. -/
def rehabilitationClassBasis (law : Applicability)
    (classDeterminedByClientele : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (classDeterminedByClientele)

/-- S-4.2, s. 87. Models classification of physical rehabilitation centres by clientele. -/
def physicalRehabilitationTypes (law : Applicability)
    (typesDeterminedByClientele : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (typesDeterminedByClientele)

/-- S-4.2, s. 87.1. Models the two-institutional-operation condition for the specialized arrangement. -/
def youthCombinedCentreGate (law : Applicability)
    (operatesChildProtectionCentre operatesRehabilitationForYoungPersonsWithAdjustmentProblems : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesChildProtectionCentre ∧ operatesRehabilitationForYoungPersonsWithAdjustmentProblems)

/-- S-4.2, s. 88. Models ministerial consultation for hospital university designation. -/
def universityHospitalConsultation (law : Applicability)
    (higherEducationMinisterConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (higherEducationMinisterConsulted)

/-- S-4.2, s. 89. Models discipline and consultation gates for university institute designation. -/
def universityInstituteDiscipline (law : Applicability)
    (singleMedicalDiscipline economyMinisterConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (singleMedicalDiscipline ∧ economyMinisterConsulted)

/-- S-4.2, s. 90. Models consultation for university institute designation. -/
def universityInstituteConsultation (law : Applicability)
    (economyMinisterConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (economyMinisterConsulted)

/-- S-4.2, s. 91. Models consultation for affiliated university centre designation. -/
def affiliatedUniversityCentreConsultation (law : Applicability)
    (higherEducationMinisterConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (higherEducationMinisterConsulted)

/-- S-4.2, s. 93. Models scope and agency permission for complementary activities. -/
def complementaryActivitiesScope (law : Applicability)
    (complementaryToCentreMission agencyPermitted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (complementaryToCentreMission ∧ agencyPermitted)

/-- S-4.2, s. 94. Models the mission link in the institution definition. -/
def institutionMissionCriterion (law : Applicability)
    (carriesOnActivitiesInherentInRecognizedCentreMission : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (carriesOnActivitiesInherentInRecognizedCentreMission)

/-- S-4.2, s. 95. Models two excluded operator classes. -/
def privateFacilityExcluded (law : Applicability)
    (operatesPrivateHealthFacility operatesCoveredSpecializedMedicalCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesPrivateHealthFacility ∨ operatesCoveredSpecializedMedicalCentre)

/-- S-4.2, s. 96. Models one branch of the infirmary exclusion. -/
def infirmaryInstitutionExclusion (law : Applicability)
    (coveredReligiousOrTeachingInstitution operatesInfirmaryForCoveredPopulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredReligiousOrTeachingInstitution ∧ operatesInfirmaryForCoveredPopulation)

/-- S-4.2, s. 97. Models the two institution classes. -/
def institutionPublicOrPrivate (law : Applicability)
    (publicInstitution privateInstitution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicInstitution ∨ privateInstitution)

/-- S-4.2, s. 98. Models one public institution class. -/
def earlyNonprofitPublicInstitution (law : Applicability)
    (nonprofitLegalPerson constitutedBeforeJune1972 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nonprofitLegalPerson ∧ constitutedBeforeJune1972)

/-- S-4.2, s. 99. Models two private institution classes. -/
def privateInstitutionExamples (law : Applicability)
    (unincorporated profitMakingLegalPerson : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (unincorporated ∨ profitMakingLegalPerson)

/-- S-4.2, s. 99.1. Models both circumstances preserving public status for the cited class. -/
def continuedPublicStatus (law : Applicability)
    (publicUnder98Paragraph1 nowCapacityAtMost20 stoppedLodgingMoreThan20AfterReorganization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicUnder98Paragraph1 ∧ (nowCapacityAtMost20 ∨ stoppedLodgingMoreThan20AfterReorganization))

/-- S-4.2, s. 99.2. Models Government order as the constitutive source of local network status. -/
def localNetworkOrder (law : Applicability)
    (establishedUnderGovernmentOrder : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (establishedUnderGovernmentOrder)

/-- S-4.2, s. 99.3. Models a purpose of creating a local network. -/
def localNetworkResponsibility (law : Applicability)
    (fostersResponsibilityAcrossProviders : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (fostersResponsibilityAcrossProviders)

/-- S-4.2, s. 99.4. Models coordinator of local network providers. -/
def localNetworkCoordination (law : Applicability)
    (servicesCoordinatedByLocalAuthority : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (servicesCoordinatedByLocalAuthority)

/-- S-4.2, s. 99.5. Models local authority responsibility for defining the clinical and organizational project. -/
def clinicalAndOrganizationalProject (law : Applicability)
    (localAuthorityDefinedProject : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (localAuthorityDefinedProject)

/-- S-4.2, s. 99.6. Models the general services component of the local authority duty. -/
def localAuthorityGeneralServices (law : Applicability)
    (offersGeneralServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offersGeneralServices)

/-- S-4.2, s. 99.7. Models the mechanism or agreement alternatives with verified commencement. -/
def localNetworkCoordinationAgreements (law : Applicability)
    (applicableSubparagraphCommenced introducesCoordinationMechanisms entersPartnerAgreements : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (applicableSubparagraphCommenced ∧ (introducesCoordinationMechanisms ∨ entersPartnerAgreements))

/-- S-4.2, s. 99.8. Models duty to involve the public through multiple methods. -/
def publicConsultationMethods (law : Applicability)
    (usesMultipleInformationAndConsultationMethods : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (usesMultipleInformationAndConsultationMethods)

/-- S-4.2, s. 100. Models stated requirements of the institution’s service function. -/
def institutionServiceFunction (law : Applicability)
    (safe continuous accessible quality respectsRights : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (safe ∧ continuous ∧ accessible ∧ quality ∧ respectsRights)

/-- S-4.2, s. 101. Models intake and needs-assessment duty. -/
def institutionReceiveAndAssess (law : Applicability)
    (receivesPersonRequiringServices assessesNeeds : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (receivesPersonRequiringServices ∧ assessesNeeds)

/-- S-4.2, s. 102. Models the class gate for individual intervention plan duty. -/
def interventionPlanClassGate (law : Applicability)
    (userWithinRegulatedClass : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userWithinRegulatedClass)

/-- S-4.2, s. 103. Models user class and extended-service gates for individual service planning. -/
def individualizedServicesPlanClassGate (law : Applicability)
    (userWithinRegulatedClass servicesOverExtendedPeriod : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userWithinRegulatedClass ∧ servicesOverExtendedPeriod)

/-- S-4.2, s. 104. Models user participation during plan development. -/
def planDevelopmentUserParticipation (law : Applicability)
    (coveredInterventionOrServicesPlan userParticipated : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredInterventionOrServicesPlan → userParticipated)

/-- S-4.2, s. 105. Models the institutional framework governing service and activity selection. -/
def institutionServiceDetermination (law : Applicability)
    (withinApplicableMissionAndResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinApplicableMissionAndResources)

/-- S-4.2, s. 105.0.1. Models regulatory conditions for remote institution services. -/
def remoteServicesRegulatoryGate (law : Applicability)
    (serviceUnder105 providedRemotely regulatedCaseAndConditions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceUnder105 ∧ providedRemotely → regulatedCaseAndConditions)

/-- S-4.2, s. 105.1. Models the non-local institution gate to significant project contribution. -/
def nonLocalInstitutionProjectContribution (law : Applicability)
    (institutionIsLocalAuthority : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ institutionIsLocalAuthority)

/-- S-4.2, s. 106. Models general by-law scope. -/
def institutionalBylawPurpose (law : Applicability)
    (necessaryForAffairsOrDuties : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (necessaryForAffairsOrDuties)

/-- S-4.2, s. 107. Models alternative request triggers for institutional participation in system assessment. -/
def systemAssessmentParticipation (law : Applicability)
    (ministerRequested agencyRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerRequested ∨ agencyRequested)

/-- S-4.2, s. 107.1. Models institutional duty to obtain accreditation from recognized body. -/
def serviceAccreditation (law : Applicability)
    (accreditedByRecognizedOrganization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accreditedByRecognizedOrganization)

/-- S-4.2, s. 108. Models broad party classes for an institutional agreement. -/
def institutionAgreementCounterparty (law : Applicability)
    (otherInstitution organization otherPerson : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (otherInstitution ∨ organization ∨ otherPerson)

/-- S-4.2, s. 108.3. Models receipt of the specified financial allowance as eligibility criterion. -/
def communityAllowanceAgreement (law : Applicability)
    (communityOrganizationReceivedSpecifiedAllowance : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (communityOrganizationReceivedSpecifiedAllowance)

/-- S-4.2, s. 109. Models examination and validity gates for binding physicians or dentists. -/
def agreementDoesNotBindUnexaminedProfessional (law : Applicability)
    (examinedAgreement agreementValidAtRelevantTime : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (examinedAgreement ∧ agreementValidAtRelevantTime)

/-- S-4.2, s. 110. Models prior consultation and authorization for affiliation contracts. -/
def affiliationContractApproval (law : Applicability)
    (agencyConsulted ministerAuthorized : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyConsulted ∧ ministerAuthorized)

/-- S-4.2, s. 111. Models conditions for institutional governmental agreements. -/
def intergovernmentalAgreementGate (law : Applicability)
    (ministerialConditionsMet agreementAccordingToLaw : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerialConditionsMet ∧ agreementAccordingToLaw)

/-- S-4.2, s. 112. Models consultation gate for ministerial integration measures. -/
def ministerIntegrationConsultation (law : Applicability)
    (agencyConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyConsulted)

/-- S-4.2, s. 113. Models authorization requirement for specified new services. -/
def newSpecializedServicesRestriction (law : Applicability)
    (newServicesNeedDesignatedResourcesOrEquipment authorizationObtained : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (newServicesNeedDesignatedResourcesOrEquipment → authorizationObtained)

/-- S-4.2, s. 114. Models one route for an institution to operate childcare. -/
def publicInstitutionChildCareScope (law : Applicability)
    (publicInstitution compliesWithEducationalChildcareAct : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicInstitution ∧ compliesWithEducationalChildcareAct)

/-- S-4.2, s. 114.1. Models eligibility to exercise delegated Funeral Operations Act responsibilities. -/
def funeralOperationsRole (law : Applicability)
    (publicInstitution ministerConferredResponsibilityUnder73 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicInstitution ∧ ministerConferredResponsibilityUnder73)

/-- S-4.2, s. 114.2. Models conditions triggering a statutory institution duty for a covered donation. -/
def donatedBodyDutyGate (law : Applicability)
    (responsibleForCoveredDonatedBody withinFuneralOperationsActFramework : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (responsibleForCoveredDonatedBody ∧ withinFuneralOperationsActFramework)

/-- S-4.2, s. 115. Models institutional permission for complementary activities. -/
def complementaryInstitutionActivities (law : Applicability)
    (withinObjectsAndPowers complementaryToOfferedHealthOrSocialServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinObjectsAndPowers ∧ complementaryToOfferedHealthOrSocialServices)

/-- S-4.2, s. 116. Models the default ministerial-list criterion. -/
def institutionMedicineListBaseline (law : Applicability)
    (medicineListedByMinister : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (medicineListedByMinister)

/-- S-4.2, s. 116.1. Models timing and counterpart of ministerial listing agreement. -/
def manufacturerListingAgreement (law : Applicability)
    (beforeMedicineListed agreesWithManufacturer : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeMedicineListed ∧ agreesWithManufacturer)

/-- S-4.2, s. 117. Models two institutional classes in the research-related rule. -/
def researchInstitutionScope (law : Applicability)
    (universityHospitalOrInstitute approvedResearchCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (universityHospitalOrInstitute ∨ approvedResearchCentre)

/-- S-4.2, s. 118. Models relation of ministerial medication regulation to prior statutory limits. -/
def medicationRegulationScope (law : Applicability)
    (additionalTo112Paragraph2 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (additionalTo112Paragraph2)

/-- S-4.2, s. 118.1. Models the protective purpose condition on the use of control measures. -/
def controlMeasuresSafetyGate (law : Applicability)
    (purposePreventsInjuryToPersonOrOthers : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (purposePreventsInjuryToPersonOrOthers)

/-- S-4.2, s. 118.2. Models institutions subject to the referenced confinement rule. -/
def confinementProtocolInstitutionScope (law : Applicability)
    (institutionUnderConfinementAct6 institutionUnderConfinementAct9 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (institutionUnderConfinementAct6 ∨ institutionUnderConfinementAct9)

/-- S-4.2, s. 119. Models two institutional types requiring a governing board. -/
def localOrLongTermBoardScope (law : Applicability)
    (localAuthority operatesResidentialLongTermCareCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (localAuthority ∨ operatesResidentialLongTermCareCentre)

/-- S-4.2, s. 120. Models institutional class triggering board formation. -/
def mentalRehabilitationBoardScope (law : Applicability)
    (operatesRehabilitationForCoveredMentalOrPervasiveDisorders : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesRehabilitationForCoveredMentalOrPervasiveDisorders)

/-- S-4.2, s. 121. Models institutional class triggering board formation. -/
def physicalRehabilitationBoardScope (law : Applicability)
    (operatesPhysicalRehabilitationCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesPhysicalRehabilitationCentre)

/-- S-4.2, s. 124. Models institutional class triggering board formation. -/
def addictionRehabilitationBoardScope (law : Applicability)
    (operatesAddictionRehabilitationCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesAddictionRehabilitationCentre)

/-- S-4.2, s. 125. Models territory and operation gates for a collective board. -/
def regionalSharedBoardScope (law : Applicability)
    (headOfficeWithinAgencyTerritory operatesCoveredCentres : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (headOfficeWithinAgencyTerritory ∧ operatesCoveredCentres)

/-- S-4.2, s. 126. Models hospital operation as board-formation trigger. -/
def hospitalBoardScope (law : Applicability)
    (operatesHospitalCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesHospitalCentre)

/-- S-4.2, s. 128. Models gate for agency proposal on board reorganization. -/
def agencyAlternativeBoardProposalGate (law : Applicability)
    (agencyConsidersCircumstancesWarrant consultedConcernedInstitutions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyConsidersCircumstancesWarrant ∧ consultedConcernedInstitutions)

/-- S-4.2, s. 129. Models institutional scope of the membership prescription. -/
def boardCompositionScope (law : Applicability)
    (institutionCoveredBy119Through126 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (institutionCoveredBy119Through126)

/-- S-4.2, s. 130. Models statutory parity deeming when the difference is at most two. -/
def boardGenderParityDeemed (law : Applicability)
    (men women : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (men ≤ women + 2 ∧ women ≤ men + 2)

/-- S-4.2, s. 131. Models absence of qualifying disqualifying interests or links. -/
def independentDirectorInterestGate (law : Applicability)
    (hasDirectOrIndirectDisqualifyingRelationOrInterest : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ hasDirectOrIndirectDisqualifyingRelationOrInterest)

/-- S-4.2, s. 132.2. Models legal form and classified purpose in institution-foundation definition. -/
def institutionFoundationLegalPersonGate (law : Applicability)
    (legalPerson establishedForCoveredPurpose : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (legalPerson ∧ establishedForCoveredPurpose)

/-- S-4.2, s. 132.3. Models disclosure to the board of a situation likely to affect independent status. -/
def independentDirectorDisclosure (law : Applicability)
    (independentDirector situationLikelyToAffectStatus writtenDisclosureToBoard : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (independentDirector ∧ situationLikelyToAffectStatus → writtenDisclosureToBoard)

/-- S-4.2, s. 133. Models preservation of decisions or acts against the parity objection alone. -/
def boardParityDoesNotInvalidate (law : Applicability)
    (onlyDefectIsLackOfParity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (onlyDefectIsLackOfParity)

/-- S-4.2, s. 133.0.1. Models the function-based gate for the board selection cross-reference. -/
def nursingAssistantClassification (law : Applicability)
    (performsCoveredNursingAssistantActivities : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (performsCoveredNursingAssistantActivities)

/-- S-4.2, s. 133.2. Models one trigger for new membership designations. -/
def firstFoundationNewDesignation (law : Applicability)
    (firstQualifyingFoundationArises : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (firstQualifyingFoundationArises)

end QuebecLaw.InuitNaskapiHealthServices.Provisions001To210
