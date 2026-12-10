/-! Partial models for C-29 archive positions 43–83. -/

namespace QuebecLaw.GeneralAndVocationalColleges.Provisions043To083

/-- Section 24.1. Two-course threshold for regulated fees and covered residents. -/
def specialFailureFeesChargeable (applies : Prop) (quebecResident fullTimeStudent qualifyingProgram : Prop) (qualifyingFailedCoursesLastFullTimeTerm : Nat) : Prop :=
  applies ∧ (quebecResident ∧ fullTimeStudent ∧ qualifyingProgram ∧ 2 ≤ qualifyingFailedCoursesLastFullTimeTerm)

/-- Section 24.2. Separate part-time and nonresident tuition routes. -/
def partTimeTuitionRequired (applies : Prop) (section24Program partTimeStudent : Prop) : Prop :=
  applies ∧ (section24Program ∧ partTimeStudent)

/-- Section 24.2. Separate part-time and nonresident tuition routes. -/
def nonResidentTuitionRequired (applies : Prop) (nonResident charterAndBudgetRulesPermit : Prop) : Prop :=
  applies ∧ (nonResident ∧ charterAndBudgetRulesPermit)

/-- Section 24.3. Course registration date determines applicable fee law. -/
def feeLawSelection (applies : Prop) (lawInForceAtCourseRegistration : Prop) : Prop :=
  applies ∧ (lawInForceAtCourseRegistration)

/-- Section 24.4. Power to deem reduced course load full-time in prescribed cases. -/
def regulatoryDeemingEligible (applies : Prop) (prescribedDeemingCase : Prop) (courses periods : Nat) : Prop :=
  applies ∧ (prescribedDeemingCase ∧ (courses < 4 ∨ periods < 180))

/-- Section 24.5. Fees by by-law, with approval for instruction-related fees. -/
def feePrescriptionRequirementsMet (applies : Prop) (collegeBylaw collegeInstructionRelated ministerApproved : Prop) : Prop :=
  applies ∧ (collegeBylaw ∧ (collegeInstructionRelated → ministerApproved))

/-- Section 25. Annual rules, college consultation, Treasury Board submission and conditional institute consultation. -/
def annualBudgetaryRulesPrepared (applies : Prop) (annualRules collegesConsulted submittedToTreasuryBoard includesSubsidyForPrescribedInstitute consultedInstitute : Prop) : Prop :=
  applies ∧ (annualRules ∧ collegesConsulted ∧ submittedToTreasuryBoard ∧ (includesSubsidyForPrescribedInstitute → consultedInstitute))

/-- Section 26. Exception limits ministerial-authorization or selected-college restrictions for operating subsidies. -/
def restrictedSubsidyAllocationPermitted (applies : Prop) (coveredBudgetaryRule diplomaProgramOperatingSubsidy exceptionalCircumstances : Prop) : Prop :=
  applies ∧ (coveredBudgetaryRule ∧ (diplomaProgramOperatingSubsidy → exceptionalCircumstances))

/-- Section 26.0.1. Exceptional ministerial exemption. -/
def ministerMayExemptTuition (applies : Prop) (exceptionalMinisterialDecision affectedStudent : Prop) : Prop :=
  applies ∧ (exceptionalMinisterialDecision ∧ affectedStudent)

/-- Section 26.1. One-twelfth monthly allowance without adopted budget. -/
def temporarySpendingWithinMonthlyAllowance (applies : Prop) (budgetNotAdoptedOnFirst : Prop) (monthlyExpenditure priorFiscalYearExpenditure : Nat) : Prop :=
  applies ∧ (budgetNotAdoptedOnFirst ∧ monthlyExpenditure * 12 ≤ priorFiscalYearExpenditure)

/-- Section 26.2. Tests each fiscal-year cost. -/
def paymentsAndObligationsWithinYearBudget (applies : Prop) (costInSameFiscalYear amountsAvailableInYear : Nat) : Prop :=
  applies ∧ (costInSameFiscalYear ≤ amountsAvailableInYear)

/-- Section 26.3. Annual external auditor appointment and professional qualification. -/
def externalAuditAppointmentCompliant (applies : Prop) (appointedForFiscalYear professionalOrderMember : Prop) : Prop :=
  applies ∧ (appointedForFiscalYear ∧ professionalOrderMember)

/-- Section 26.4. Auditor disqualifications, including exception for professional practice under contract. -/
def externalAuditorDisqualified (applies : Prop) (boardMember employee partnerOfEither contractInterestOrBenefit professionalPracticeException : Prop) : Prop :=
  applies ∧ (boardMember ∨ employee ∨ partnerOfEither ∨ (contractInterestOrBenefit ∧ ¬ professionalPracticeException))

/-- Section 27. June 30 year end and financial reporting. -/
def collegeFiscalYearEnds (applies : Prop) (month day : Nat) : Prop :=
  applies ∧ (month = 6 ∧ day = 30)

/-- Section 27. June 30 year end and financial reporting. -/
def financialReportingSubmissionMet (applies : Prop) (submittedToMinister statements requiredReports externalAuditReport timingAndFormMet : Prop) : Prop :=
  applies ∧ (submittedToMinister ∧ statements ∧ requiredReports ∧ externalAuditReport ∧ timingAndFormMet)

/-- Section 27.1. December 1 report and strategic-plan results. -/
def activitiesReportMeetsRequirements (applies : Prop) (previousFiscalPeriod submittedToMinister byDecember1 relatesResultsToStrategicObjectives : Prop) : Prop :=
  applies ∧ (previousFiscalPeriod ∧ submittedToMinister ∧ byDecember1 ∧ relatesResultsToStrategicObjectives)

/-- Section 28. Discretionary government guarantee of loan principal and interest. -/
def governmentMayGuaranteeCollegeLoan (applies : Prop) (collegeContractedLoan governmentConditionsMet : Prop) : Prop :=
  applies ∧ (collegeContractedLoan ∧ governmentConditionsMet)

/-- Section 28.1. Subsidized principal and interest and pre-April 1991 sinking-fund gate. -/
def collegeLoanSubsidyPermitted (applies : Prop) (ministerialConditions metAnnualAppropriation qualifyingCollegeLoan : Prop) : Prop :=
  applies ∧ (ministerialConditions ∧ metAnnualAppropriation ∧ qualifyingCollegeLoan)

/-- Section 28.1. Subsidized principal and interest and pre-April 1991 sinking-fund gate. -/
def legacySinkingFundDateGate (applies : Prop) (loanDate : Nat) : Prop :=
  applies ∧ (loanDate < 19910401)

/-- Section 28.2. Post-April 1991 subsidized-loan principal sinking fund. -/
def post1991SinkingFundGate (applies : Prop) (subsidyGrantedUnder281 loanPrincipalRepayment : Prop) (loanDate : Nat) : Prop :=
  applies ∧ (subsidyGrantedUnder281 ∧ loanPrincipalRepayment ∧ 19910401 ≤ loanDate)

/-- Section 29. Inquiry subjects. -/
def ministerMayDirectInquiry (applies : Prop) (ministerDesignee statutoryCompliance collegeEducationAdministrationOrOperations reasonableStudentSafetyThreat : Prop) : Prop :=
  applies ∧ (ministerDesignee ∧ (statutoryCompliance ∨ collegeEducationAdministrationOrOperations ∨ reasonableStudentSafetyThreat))

/-- Section 29.1. Appointment and countersignature gate. -/
def controllerMayBeAppointed (applies : Prop) (inquiryUnder29 heldInsufficientBudgetControl : Prop) : Prop :=
  applies ∧ (inquiryUnder29 ∧ heldInsufficientBudgetControl)

/-- Section 29.1. Appointment and countersignature gate. -/
def commitmentNotBarredByControllerSignatureRule (applies : Prop) (controllerAppointed countersigned : Prop) : Prop :=
  applies ∧ (controllerAppointed → countersigned)

/-- Section 29.2. Provisional administration hearing, statutory grounds and 120-day cap. -/
def temporaryAdministrationAuthorized (applies : Prop) (opportunityToPresentViews statutoryGroundEstablished : Prop) (days : Nat) : Prop :=
  applies ∧ (opportunityToPresentViews ∧ statutoryGroundEstablished ∧ days ≤ 120)

/-- Section 29.3. Each Government extension no longer than 90 days. -/
def temporaryAdministrationExtensionAuthorized (applies : Prop) (governmentExtension : Prop) (extensionDays : Nat) : Prop :=
  applies ∧ (governmentExtension ∧ extensionDays ≤ 90)

/-- Section 29.4. Board's powers suspended and transferred to Minister. -/
def boardPowersExercisedByMinister (applies : Prop) (ministerAssumesProvisionalAdministration : Prop) : Prop :=
  applies ∧ (ministerAssumesProvisionalAdministration)

/-- Section 29.5. Good-faith immunity from prosecution for official act. -/
def provisionalAdministratorProsecutionImmunity (applies : Prop) (actingUnderMinisterAuthority provisionalAdministrator officialActInDuties goodFaith : Prop) : Prop :=
  applies ∧ (actingUnderMinisterAuthority ∧ provisionalAdministrator ∧ officialActInDuties ∧ goodFaith)

/-- Section 29.6. Report on verified correction or impossibility within time. -/
def ministerMustReportToGovernment (applies : Prop) (situationCorrected cannotCorrectBeforeEnd : Prop) : Prop :=
  applies ∧ (situationCorrected ∨ cannotCorrectBeforeEnd)

/-- Section 29.7. Government dispositions after report. -/
def governmentDispositionAvailable (applies : Prop) (receivedMinisterReport endsOrExtendsAdministration boardForfeitureAndReplacementOrdered : Prop) : Prop :=
  applies ∧ (receivedMinisterReport ∧ (endsOrExtendsAdministration ∨ boardForfeitureAndReplacementOrdered))

/-- Section 29.8. Discretionary withholding or cancellation grounds. -/
def subsidyMayBeWithheldOrCancelled (applies : Prop) (nonComplianceByRefusalOrNeglect failsToUseMeansAgainstReasonableSafetyThreat : Prop) : Prop :=
  applies ∧ (nonComplianceByRefusalOrNeglect ∨ failsToUseMeansAgainstReasonableSafetyThreat)

/-- Section 30. Amalgamation of two or more colleges. -/
def amalgamationAuthorized (applies : Prop) (collegePetitionOrGovernmentInitiative ministerRecommendation lettersPatentUnderSeal : Prop) (colleges : Nat) : Prop :=
  applies ∧ (collegePetitionOrGovernmentInitiative ∧ ministerRecommendation ∧ lettersPatentUnderSeal ∧ 2 ≤ colleges)

/-- Section 30.0.1. Revocation of letters patent by Government order. -/
def collegeRevocationAuthorized (applies : Prop) (collegePetitionOrGovernmentInitiative ministerRecommendation governmentOrder : Prop) : Prop :=
  applies ∧ (collegePetitionOrGovernmentInitiative ∧ ministerRecommendation ∧ governmentOrder)

/-- Section 30.0.2. Gazette draft notice with 45-day period and opportunity to comment. -/
def draftNoticeMeetsConditions (applies : Prop) (draftAmalgamationPatentOrRevocationOrder gazettePublished states45DayMinimum invitesCommentsToDesignatedPersonWithinPeriod : Prop) : Prop :=
  applies ∧ (draftAmalgamationPatentOrRevocationOrder ∧ gazettePublished ∧ states45DayMinimum ∧ invitesCommentsToDesignatedPersonWithinPeriod)

/-- Section 30.1. Société for non-teaching services on application of two or more colleges. -/
def serviceSocieteCreationAuthorized (applies : Prop) (ministerRecommendation lettersPatentUnderSeal applicationSpecifiesNonTeachingServices : Prop) (applicants : Nat) : Prop :=
  applies ∧ (ministerRecommendation ∧ lettersPatentUnderSeal ∧ applicationSpecifiesNonTeachingServices ∧ 2 ≤ applicants)

/-- Section 30.2. Governing by-laws accompany application. -/
def applicationIncludesSocieteBylaws (applies : Prop) (applicantColleges submittedGoverningBylawsWithApplication requiredContents : Prop) : Prop :=
  applies ∧ (applicantColleges ∧ submittedGoverningBylawsWithApplication ∧ requiredContents)

/-- Section 30.3. Ministerial approval necessary for by-law or amendment. -/
def societeBylawMayTakeEffect (applies : Prop) (bylawOrAmendment approvedByMinister : Prop) : Prop :=
  applies ∧ (bylawOrAmendment ∧ approvedByMinister)

/-- Section 30.4. Four mandatory letters patent contents. -/
def societePatentContentsMet (applies : Prop) (societeName firstDirectors headOffice objects : Prop) : Prop :=
  applies ∧ (societeName ∧ firstDirectors ∧ headOffice ∧ objects)

/-- Section 30.5. Supplementary letters patent on request and recommendation. -/
def supplementaryPatentAuthority (applies : Prop) (societeRequest ministerRecommendation governmentIssues : Prop) : Prop :=
  applies ∧ (societeRequest ∧ ministerRecommendation ∧ governmentIssues)

/-- Section 30.6. Gazette notice for original or supplementary patents. -/
def noticeOfPatentIssueRequired (applies : Prop) (patentOrSupplementaryPatentIssued : Prop) : Prop :=
  applies ∧ (patentOrSupplementaryPatentIssued)

/-- Section 30.7. Société subject to same authorizations when exercising powers. -/
def collegeAuthorizationRuleAppliesToSociete (applies : Prop) (exerciseOfSocietePower authorizationAppliesToColleges : Prop) : Prop :=
  applies ∧ (exerciseOfSocietePower ∧ authorizationAppliesToColleges)

/-- Section 30.8. Member-college remuneration and conditions. -/
def societeStaffEmploymentParity (applies : Prop) (societeStaff equivalentMemberCollegeTerms : Prop) : Prop :=
  applies ∧ (societeStaff ∧ equivalentMemberCollegeTerms)

/-- Section 30.9. Member colleges fund required investment and operations from budgets. -/
def memberCollegesFundSociete (applies : Prop) (requiredInvestmentOrOperatingSum paidByMemberCollegeOutOfBudget : Prop) : Prop :=
  applies ∧ (requiredInvestmentOrOperatingSum ∧ paidByMemberCollegeOutOfBudget)

/-- Section 30.10. Requested revocation and effectiveness on sixtieth day after Gazette notice. -/
def societeCharterRevocationAuthorized (applies : Prop) (societeRequest memberCollegeRecommendation ministerRecommendation : Prop) : Prop :=
  applies ∧ (societeRequest ∧ memberCollegeRecommendation ∧ ministerRecommendation)

/-- Section 30.10. Requested revocation and effectiveness on sixtieth day after Gazette notice. -/
def societeRevocationEffective (applies : Prop) (gazetteNoticePublished : Prop) (daysFromPublication : Nat) : Prop :=
  applies ∧ (gazetteNoticePublished ∧ 60 ≤ daysFromPublication)

/-- Section 31. Commencement on fifteenth day or later government-fixed date. -/
def regionalCollegePatentEffective (applies : Prop) (gazetteNoticeIssued : Prop) (daysAfterPublication governmentLaterOffset : Nat) : Prop :=
  applies ∧ (gazetteNoticeIssued ∧ max 15 governmentLaterOffset ≤ daysAfterPublication)

/-- Section 32. Adapted application of sections 4, 5, 30 and 30.0.1. -/
def regionalCollegeCrossReferenceApplies (applies regionalCollege : Prop)
    (sectionLabel : String) : Prop :=
  applies ∧ regionalCollege ∧
    (sectionLabel = "4" ∨ sectionLabel = "5" ∨ sectionLabel = "30" ∨ sectionLabel = "30.0.1")

end QuebecLaw.GeneralAndVocationalColleges.Provisions043To083
