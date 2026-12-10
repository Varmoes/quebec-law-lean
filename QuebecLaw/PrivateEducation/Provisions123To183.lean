namespace QuebecLaw.PrivateEducation.Provisions123To183

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 74. Contract cancellation refund in ten days. -/
def cancellationRefundTimely (c : Context) (returnedAmountsInExcessOfEntitlement : Prop) (daysAfterCancellation : Nat) : Prop :=
  c.applicableEditionVerified ∧ (returnedAmountsInExcessOfEntitlement ∧ daysAfterCancellation ≤ 10)

/-- Section 75. Client may demand annulment after learning of unlawful admission. -/
def annulmentMayBeDemanded (c : Context) (clientLearnedOfContravention applicableAdmissionRulesBreached : Prop) : Prop :=
  c.applicableEditionVerified ∧ (clientLearnedOfContravention ∧ applicableAdmissionRulesBreached)

/-- Section 76. Rights under chapter cannot be waived. -/
def clientWaiverProhibited (c : Context) (clientWaivesRightGrantedByChapter : Prop) : Prop :=
  c.applicableEditionVerified ∧ (clientWaivesRightGrantedByChapter)

/-- Section 77. Ministerial accreditation for covered services after consultation. -/
def subsidyAccreditationMayBeGranted (c : Context) (privateEducationInstitution commissionConsulted categoryEligible dispensedAtInstitutionFacility : Prop) : Prop :=
  c.applicableEditionVerified ∧ (privateEducationInstitution ∧ commissionConsulted ∧ categoryEligible ∧ dispensedAtInstitutionFacility)

/-- Section 78. Two statutory accreditation considerations. -/
def accreditationFactorsConsidered (c : Context) (educationalOrganizationAndPersonnelCriteria consideredIdentifiedNeed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (educationalOrganizationAndPersonnelCriteria ∧ consideredIdentifiedNeed)

/-- Section 78.1. Grant prohibition in the first paragraph. -/
def accreditationGrantProhibited (c : Context) (servicesBasedOnProscribedReligiousCriteria religiousSelectionSegregation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (servicesBasedOnProscribedReligiousCriteria ∨ religiousSelectionSegregation)

/-- Section 79. Written accreditation gives grounds and may cap qualifying vocational or technical program students. -/
def accreditationDeterminationComplies (c : Context) (groundsSpecified capSet capLimitedToEligibleFullTimeStudentsInSpecifiedProgram : Prop) : Prop :=
  c.applicableEditionVerified ∧ (groundsSpecified ∧ (capSet → capLimitedToEligibleFullTimeStudentsInSpecifiedProgram))

/-- Section 80. Written application within regulatory time and with required material. -/
def accreditationApplicationComplies (c : Context) (writtenToMinister regulatoryDeadlineMet requiredInformationAndDocumentsIncluded : Prop) : Prop :=
  c.applicableEditionVerified ∧ (writtenToMinister ∧ regulatoryDeadlineMet ∧ requiredInformationAndDocumentsIncluded)

/-- Section 81. Accreditation follows permit term, including renewal or no expiry. -/
def accreditationTermMatchesPermit (c : Context) (sameInstitutionAndServices durationAlignedWithPermit : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sameInstitutionAndServices ∧ durationAlignedWithPermit)

/-- Section 82. Modification on holder request after consultation and consideration of factors. -/
def accreditationModificationMayBeGranted (c : Context) (requestedByPermitHolder commissionConsulted section78FactorsConsidered : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requestedByPermitHolder ∧ commissionConsulted ∧ section78FactorsConsidered)

/-- Section 83. Term defined by reference to College Education Regulations. -/
def subsidyTermUsesCollegeDefinition (c : Context) (termConformsToCollegeEducationRegulations : Prop) : Prop :=
  c.applicableEditionVerified ∧ (termConformsToCollegeEducationRegulations)

/-- Section 84. Annual budgetary rules with consultation and Treasury Board approval process. -/
def annualSubsidyBudgetRulesProcessComplies (c : Context) (establishedAnnually accreditedInstitutionsConsulted submittedForTreasuryBoardApproval : Prop) : Prop :=
  c.applicableEditionVerified ∧ (establishedAnnually ∧ accreditedInstitutionsConsulted ∧ submittedForTreasuryBoardApproval)

/-- Section 84.1. Budget rules may provide nonresident contribution and exemptions. -/
def nonresidentContributionRuleMayApply (c : Context) (nonresidentUnderRegulations contributionInBudgetRules applicableExceptionOrExemption : Prop) : Prop :=
  c.applicableEditionVerified ∧ (nonresidentUnderRegulations ∧ contributionInBudgetRules ∧ ¬ applicableExceptionOrExemption)

/-- Section 85. Base minimum-hours criterion for non-college subsidy count. -/
def nonCollegeFullTimeCountCriterionMet (c : Context) (nonCollege meetsPrescribedMinimumAnnualActivityHours : Prop) : Prop :=
  c.applicableEditionVerified ∧ (nonCollege ∧ meetsPrescribedMinimumAnnualActivityHours)

/-- Section 86. Distance education excluded from section 85 student count. -/
def distanceStudentExcludedFromSubsidyCount (c : Context) (enrolledInDistanceEducation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (enrolledInDistanceEducation)

/-- Section 87. Prior base adjusted by comparable public subsidy variation excluding inherent public education expenses. -/
def baseAmountVariationComplies (c : Context) (priorYearBaseAndComparableServiceVariation appliedExcludingPublicEducationSpecificExpenses : Prop) : Prop :=
  c.applicableEditionVerified ∧ (priorYearBaseAndComparableServiceVariation ∧ appliedExcludingPublicEducationSpecificExpenses)

/-- Section 88. Institution-specific budgetary rules displace section 87 for covered students. -/
def specialStudentSubsidyRulesApply (c : Context) (coveredStudentNeeds authorizationUnderSection14Paragraph2 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredStudentNeeds ∧ authorizationUnderSection14Paragraph2)

/-- Section 89. Deduction for specified third-party contribution above section 93 standard charge. -/
def thirdPartyExcessContributionDeducted (c : Context) (coveredThirdParty financialContributionBeyondSection93FirstParagraph deductedExcessFromStudentBase : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredThirdParty ∧ financialContributionBeyondSection93FirstParagraph ∧ deductedExcessFromStudentBase)

/-- Section 90. Nonresident contribution deducted from student's subsidy. -/
def nonresidentContributionDeducted (c : Context) (nonresidentUnderRegulations section93AdditionalContributionCharged deductedFromStudentSubsidy : Prop) : Prop :=
  c.applicableEditionVerified ∧ (nonresidentUnderRegulations ∧ section93AdditionalContributionCharged ∧ deductedFromStudentSubsidy)

/-- Section 91. Minister may subsidize independently organized transportation for eligible accredited students. -/
def transportSubsidyMayBeGranted (c : Context) (accreditedInstitution authorizedIndependentTransport coveredAccreditedStudents : Prop) : Prop :=
  c.applicableEditionVerified ∧ (accreditedInstitution ∧ authorizedIndependentTransport ∧ coveredAccreditedStudents)

/-- Section 92. Required subsidy information delivered in Minister's form and time. -/
def subsidyDocumentsProvidedAsRequired (c : Context) (requiredInformationAndDocumentsPrepared forwardedToMinister atRequiredTimeAndForm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requiredInformationAndDocumentsPrepared ∧ forwardedToMinister ∧ atRequiredTimeAndForm)

/-- Section 93. Regulatory maximum for ordinary accredited service charges including related fees. -/
def accreditedServiceChargeWithinCap (c : Context) (accreditedService : Prop) (ordinaryCharge regulatoryMaximum : Nat) : Prop :=
  c.applicableEditionVerified ∧ (accreditedService ∧ ordinaryCharge ≤ regulatoryMaximum)

/-- Section 94. Annual independent auditor and report with financial statements. -/
def auditedFinancialSubmissionComplies (c : Context) (accreditedInstitution appointedIndependentAuditorForFiscalYear reportSentWithAnnualFinancialStatements : Prop) : Prop :=
  c.applicableEditionVerified ∧ (accreditedInstitution ∧ appointedIndependentAuditorForFiscalYear ∧ reportSentWithAnnualFinancialStatements)

/-- Section 95. Continuation of predecessor advisory Commission. -/
def commissionContinued (c : Context) (commissionEstablishedUnder1968PrivateEducationAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (commissionEstablishedUnder1968PrivateEducationAct)

/-- Section 96. One chair, five preschool to secondary members, three college members. -/
def commissionCompositionComplies (c : Context) (governmentAppointed : Prop) (chairCount preschoolElementarySecondaryCount collegeCount : Nat) : Prop :=
  c.applicableEditionVerified ∧ (governmentAppointed ∧ chairCount = 1 ∧ preschoolElementarySecondaryCount = 5 ∧ collegeCount = 3)

/-- Section 97. Three-year maximum per term and two consecutive terms maximum. -/
def commissionTermWithinLimits (c : Context) (termYears consecutiveTerms : Nat) : Prop :=
  c.applicableEditionVerified ∧ (termYears ≤ 3 ∧ consecutiveTerms ≤ 2)

/-- Section 98. Four consecutive absences constitute vacancy. -/
def attendanceVacancyTriggered (c : Context) (consecutiveMeetingsMissed : Nat) : Prop :=
  c.applicableEditionVerified ∧ (4 ≤ consecutiveMeetingsMissed)

/-- Section 99. Remuneration exception and expense reimbursement subject to government conditions. -/
def commissionMemberCompensationComplies (c : Context) (remunerated underGovernmentRemunerationConditions reimbursed withinGovernmentExpenseConditions : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((remunerated → underGovernmentRemunerationConditions) ∧ (reimbursed → withinGovernmentExpenseConditions))

/-- Section 100. Chair presides and manages Commission activities. -/
def chairDutyComplies (c : Context) (presidesAtMeetings managesCommissionActivities : Prop) : Prop :=
  c.applicableEditionVerified ∧ (presidesAtMeetings ∧ managesCommissionActivities)

/-- Section 101. Majority quorum. -/
def commissionQuorumMet (c : Context) (present members : Nat) : Prop :=
  c.applicableEditionVerified ∧ (members < 2 * present)

/-- Section 102. Commission may meet anywhere in Québec. -/
def commissionMeetingLocationPermitted (c : Context) (withinQuebec : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinQuebec)

/-- Section 103. Public Service Act appointment for secretary and staff. -/
def commissionStaffAppointmentComplies (c : Context) (appointedUnderPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (appointedUnderPublicServiceAct)

/-- Section 104. Principal advisory mandate for matters in ministers' respective jurisdictions. -/
def commissionAdvisoryRoleApplies (c : Context) (privateEducationGovernedByAct withinRelevantMinistersJurisdiction : Prop) : Prop :=
  c.applicableEditionVerified ∧ (privateEducationGovernedByAct ∧ withinRelevantMinistersJurisdiction)

/-- Section 105. On expiry of 90 days without advice, required ministerial consultation is deemed satisfied. -/
def requiredConsultationDeemedFulfilled (c : Context) (requiredAdviceRequested ninetyDayPeriodExpired adviceGivenWithin90Days : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requiredAdviceRequested ∧ ninetyDayPeriodExpired ∧ ¬ adviceGivenWithin90Days)

/-- Section 106. Commission must hear permit or accreditation applicant upon written request. -/
def commissionHearingRequired (c : Context) (permitOrAccreditationApplicant writtenHearingRequest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (permitOrAccreditationApplicant ∧ writtenHearingRequest)

/-- Section 107. Commission may refer matters to competent minister. -/
def commissionMayReferPrivateEducationMatter (c : Context) (concernsPrivateEducation addressedToCompetentMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (concernsPrivateEducation ∧ addressedToCompetentMinister)

/-- Section 108. Commission must prescribe internal management rules by by-law. -/
def internalManagementRulesRequired (c : Context) (prescribedByCommissionBylaw : Prop) : Prop :=
  c.applicableEditionVerified ∧ (prescribedByCommissionBylaw)

/-- Section 109. Annual report to both ministers by December 1. -/
def commissionAnnualReportTimely (c : Context) (previousSchoolYearActivityReport forwardedToBothMinisters byDecember1 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (previousSchoolYearActivityReport ∧ forwardedToBothMinisters ∧ byDecember1)

/-- Section 110. Thirty-day tabling requirement with sitting-dependent trigger. -/
def commissionReportTablingTimely (c : Context) (assemblySitting tabledWithin30DaysOfReceipt tabledWithin30DaysOfResumption : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((assemblySitting ∧ tabledWithin30DaysOfReceipt) ∨ (¬ assemblySitting ∧ tabledWithin30DaysOfResumption))

/-- Section 111. Government regulation on covered subjects on recommendation of competent minister. -/
def governmentRegulationMayBeMade (c : Context) (recommendationByCompetentMinister subjectWithinEnumeratedMatters : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recommendationByCompetentMinister ∧ subjectWithinEnumeratedMatters)

/-- Section 112. Ministerial regulation-making power for specified subjects. -/
def ministerialRegulationMayBeMade (c : Context) (subjectWithinEnumeratedMinisterialMatters : Prop) : Prop :=
  c.applicableEditionVerified ∧ (subjectWithinEnumeratedMinisterialMatters)

/-- Section 113. Regulations may vary across authorized categories. -/
def regulatoryVariationPermitted (c : Context) (madeUnder111Or112 variationByAuthorizedCategory : Prop) : Prop :=
  c.applicableEditionVerified ∧ (madeUnder111Or112 ∧ variationByAuthorizedCategory)

/-- Section 114. Commission examination of specified draft regulations. -/
def commissionMustExamineDraftRegulation (c : Context) (draftUnder111Or112 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (draftUnder111Or112)

/-- Section 115. Dwelling access limited by consent or warrant and baseline statutory conditions. -/
def designatedPersonMayEnterCoveredDwelling (c : Context) (designatedPerson otherwiseWithinEntryScope reasonableTime occupantAuthorized penalProcedureWarrant : Prop) : Prop :=
  c.applicableEditionVerified ∧ (designatedPerson ∧ otherwiseWithinEntryScope ∧ reasonableTime ∧ (occupantAuthorized ∨ penalProcedureWarrant))

/-- Section 115.1. Statutory documents request by registered mail or personal service with reasonable time. -/
def documentRequestComplies (c : Context) (designatedUnder115 requestWithinActScope requestByRegisteredMailOrPersonalService reasonableTimeSpecified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (designatedUnder115 ∧ requestWithinActScope ∧ requestByRegisteredMailOrPersonalService ∧ reasonableTimeSpecified)

/-- Section 115.2. Minister may designate person to inquire about application of Act. -/
def ministerialInquiryDesignationPermitted (c : Context) (matterRelatesToActApplication : Prop) : Prop :=
  c.applicableEditionVerified ∧ (matterRelatesToActApplication)

/-- Section 116. Identification and ministerial certificate on request. -/
def designatedPersonIdentificationComplies (c : Context) (identityRequested identified ministerSignedCertificateShown : Prop) : Prop :=
  c.applicableEditionVerified ∧ (identityRequested ∧ identified ∧ ministerSignedCertificateShown)

/-- Section 117. Immunity from prosecution for good-faith acts in performance of duties. -/
def goodFaithDesignatedActProtected (c : Context) (ministeriallyDesignated actInPerformanceOfDuties goodFaith : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministeriallyDesignated ∧ actInPerformanceOfDuties ∧ goodFaith)

/-- Section 118. Inquiry about covered education quality or institution administration. -/
def educationQualityOrInstitutionInquiryPermitted (c : Context) (ministerOrDesignate concernsCoveredEducationQualityOrInstitutionOperation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerOrDesignate ∧ concernsCoveredEducationQualityOrInstitutionOperation)

/-- Section 118.1. Prohibits reprisals and deterrent threats in covered reporting or complaint process. -/
def reprisalProhibited (c : Context) (goodFaithCoveredReportComplaintCooperationOrAccompaniment reprisalOrDeterrentThreat : Prop) : Prop :=
  c.applicableEditionVerified ∧ (goodFaithCoveredReportComplaintCooperationOrAccompaniment ∧ reprisalOrDeterrentThreat)

/-- Section 119. Discretionary permit modification or revocation based on listed grounds after consultation. -/
def permitModificationMayProceedOnListedGround (c : Context) (commissionConsulted section119GroundSatisfied : Prop) : Prop :=
  c.applicableEditionVerified ∧ (commissionConsulted ∧ section119GroundSatisfied)

/-- Section 119.1. Permit action ground based on relevant record or missing required material. -/
def judicialRecordPermitActionGroundMet (c : Context) (relevantJudicialRecord requiredRecordInformationMissing : Prop) : Prop :=
  c.applicableEditionVerified ∧ (relevantJudicialRecord ∨ requiredRecordInformationMissing)

/-- Section 120. Discretionary corrective order instead of permit action on covered grounds. -/
def discretionaryCorrectiveOrderMayIssue (c : Context) (groundsUnderSection119Paragraph1To3Or119_1 coveredMeasuresAndDeadlineFixed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (groundsUnderSection119Paragraph1To3Or119_1 ∧ coveredMeasuresAndDeadlineFixed)

/-- Section 120.1. Permit action on section 119(8) ground follows corrective order and noncompliance. -/
def mandatoryCorrectiveOrderGateSatisfied (c : Context) (section119Paragraph8Ground correctiveOrderIssued holderFailedToComply : Prop) : Prop :=
  c.applicableEditionVerified ∧ (section119Paragraph8Ground ∧ correctiveOrderIssued ∧ holderFailedToComply)

/-- Section 120.2. Public-interest modification or revocation power and section 121.1 exception. -/
def publicInterestPermitActionGroundMet (c : Context) (ministerConsidersActionWarrantedInPublicInterest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerConsidersActionWarrantedInPublicInterest)

/-- Section 121. Prior notice and minimum ten-day response opportunity. -/
def permitActionObservationOpportunityComplies (c : Context) (writtenNoticeUnderAdministrativeJusticeAct : Prop) (daysAllowedForObservations : Nat) : Prop :=
  c.applicableEditionVerified ∧ (writtenNoticeUnderAdministrativeJusticeAct ∧ 10 ≤ daysAllowedForObservations)

/-- Section 121.1. Sixty-day tribunal contest deadline with public-interest exception. -/
def permitDecisionContestTimely (c : Context) (qualifyingMinisterialDecision notified section120_2Exception : Prop) (daysAfterNotification : Nat) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingMinisterialDecision ∧ notified ∧ ¬ section120_2Exception ∧ daysAfterNotification ≤ 60)

/-- Section 122. Automatic revocation on permit revocation or refusal or neglect to receive subsidy. -/
def accreditationRevokedByOperationOfLaw (c : Context) (permitRevoked refusedOrNeglectedSchoolYearSubsidy : Prop) : Prop :=
  c.applicableEditionVerified ∧ (permitRevoked ∨ refusedOrNeglectedSchoolYearSubsidy)

/-- Section 122.1. Ordinary July 1 effective date and January 1 exception for specified pensions. -/
def refusalRevocationTimingComplies (c : Context) (pensionPlanPurpose july1OfFollowingSchoolYear january1FollowingUsualDate : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((pensionPlanPurpose ∧ january1FollowingUsualDate) ∨ (¬ pensionPlanPurpose ∧ july1OfFollowingSchoolYear))

/-- Section 123. Modification or revocation under first paragraph with Commission consultation. -/
def accreditationActionAllowedOnOrdinaryGrounds (c : Context) (commissionConsulted falseOrMisleadingOriginalInformation applicableConditionBreached changeMakesActionNecessary : Prop) : Prop :=
  c.applicableEditionVerified ∧ (commissionConsulted ∧ (falseOrMisleadingOriginalInformation ∨ applicableConditionBreached ∨ changeMakesActionNecessary))

/-- Sections 78.1(2) and 123(2). Both archives mark the additional
revocation route for commencement on 2 April 2029. Verify commencement
and applicability independently. -/
def revocationMayProceedForSection78_1Noncompliance (c : Context)
    (bothSecondParagraphsInForce ministerActsOnOwnInitiative
      ministerConsidersSection78_1FirstParagraphUnmet : Prop) : Prop :=
  c.applicableEditionVerified ∧ bothSecondParagraphsInForce ∧ ministerActsOnOwnInitiative ∧
    ministerConsidersSection78_1FirstParagraphUnmet

/-- Section 124. Prior written notice and at least ten days for observations before accreditation action. -/
def accreditationActionObservationOpportunityComplies (c : Context) (writtenNoticeUnderAdministrativeJusticeAct : Prop) (daysAllowedForObservations : Nat) : Prop :=
  c.applicableEditionVerified ∧ (writtenNoticeUnderAdministrativeJusticeAct ∧ 10 ≤ daysAllowedForObservations)

end QuebecLaw.PrivateEducation.Provisions123To183
