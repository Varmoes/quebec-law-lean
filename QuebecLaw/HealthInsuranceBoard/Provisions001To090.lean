namespace QuebecLaw.HealthInsuranceBoard.Provisions001To090

/-- Verify the legal edition, legal applicability and applicable statutory or transitional rules. -/
def inApplicableEdition (editionVerified legalApplicabilityVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ legalApplicabilityVerified ∧ scopedRule

/-- R-5, s. 1. Establishes the Board under its statutory name. -/
def section1 (name : String) : Prop :=
  name = "Régie de l’assurance maladie du Québec"

/-- R-5, s. 2. Board administration mandate for health insurance and other entrusted programs. -/
def section2 (programUnderHealthInsuranceAct otherProgramEntrustedByLawOrGovernment : Prop) : Prop :=
  programUnderHealthInsuranceAct ∨ otherProgramEntrustedByLawOrGovernment

/-- R-5, s. 2.0.1. At least annual vulnerability portrait without information identifying an insured person. -/
def section2_0_1 (reportsPerYear : Nat) (identifiesAnInsuredPerson : Prop) : Prop :=
  1 ≤ reportsPerYear ∧ ¬ identifiesAnInsuredPerson

/-- R-5, s. 2.0.8. Consent may be given on Board form after registration application. -/
def section2_0_8 (afterRegistrationApplication consentInWritingOnBoardForm : Prop) : Prop :=
  afterRegistrationApplication ∧ consentInWritingOnBoardForm

/-- R-5, s. 2.0.9. Four required statements in consent form or accompanying notice. -/
def section2_0_9 (disclosesTransplantPurpose disclosesDesignatedOrganizationDisclosure disclosesRevocation disclosesNoFurtherSolicitation : Prop) : Prop :=
  disclosesTransplantPurpose ∧ disclosesDesignatedOrganizationDisclosure ∧ disclosesRevocation ∧ disclosesNoFurtherSolicitation

/-- R-5, s. 2.0.10. Free consent and personal signature, with authorizing signature when under 14. -/
def section2_0_10 (age : Nat) (freeConsent personSigned parentalAuthorityOrTutorSigned : Prop) : Prop :=
  freeConsent ∧ personSigned ∧ (age < 14 → parentalAuthorityOrTutorSigned)

/-- R-5, s. 2.0.11. Ministerial designation of coordinating organizations for disclosure. -/
def section2_0_11 (organizationCoordinatesOrganOrTissueDonations ministerDesignated : Prop) : Prop :=
  organizationCoordinatesOrganOrTissueDonations ∧ ministerDesignated

/-- R-5, s. 2.0.12. Board disclosure duty on request of designated organization. -/
def section2_0_12 (designationUnder2_0_11 organizationRequestsConsentInformation : Prop) : Prop :=
  designationUnder2_0_11 ∧ organizationRequestsConsentInformation

/-- R-5, s. 2.0.13. Board may require prescribed form and documents necessary to process covered application. -/
def section2_0_13 (applicationUnderCoveredInstrument boardRequiresFormAndNecessaryDocuments : Prop) : Prop :=
  applicationUnderCoveredInstrument ∧ boardRequiresFormAndNecessaryDocuments

/-- R-5, s. 2.1. Cost-recovery gateway for goods and services under entrusted program. -/
def section2_1 (lawOrGovernmentEntrustedProgram boardAssumedCost : Prop) : Prop :=
  lawOrGovernmentEntrustedProgram ∧ boardAssumedCost

/-- R-5, s. 3. Board has legal personality. -/
def section3 (entityIsBoard : Prop) : Prop :=
  entityIsBoard

/-- R-5, s. 4. Property of Board as State mandatary falls within State domain. -/
def section4 (entityIsBoard propertyHeldByBoard : Prop) : Prop :=
  entityIsBoard ∧ propertyHeldByBoard

/-- R-5, s. 5. Board acting in own name binds itself only. -/
def section5 (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- R-5, s. 6. Head office default and government approval to relocate. -/
def section6 (headOfficeInVilleDeQuebec transferApprovedByGovernment : Prop) : Prop :=
  headOfficeInVilleDeQuebec ∨ transferApprovedByGovernment

/-- R-5, s. 7. Fifteen government-appointed members including chair and chief executive. -/
def section7 (members : Nat) (chairAndChiefExecutiveIncluded allAppointedByGovernment : Prop) : Prop :=
  members = 15 ∧ chairAndChiefExecutiveIncluded ∧ allAppointedByGovernment

/-- R-5, s. 7.0.1. Term ends when member ceases to meet appointment qualifications. -/
def section7_0_1 (memberLosesAppointmentQualifications : Prop) : Prop :=
  memberLosesAppointmentQualifications

/-- R-5, s. 7.0.5. Vice-president appointment term at most five years. -/
def section7_0_5 (termYears : Nat) (vicePresidentAppointedByGovernment : Prop) : Prop :=
  termYears ≤ 5 ∧ vicePresidentAppointedByGovernment

/-- R-5, s. 7.0.6. Both named offices are full-time positions. -/
def section7_0_6 (isChiefExecutive isVicePresident : Prop) : Prop :=
  isChiefExecutive ∨ isVicePresident

/-- R-5, s. 7.0.7. Board vacancies filled under appointment rules. -/
def section7_0_7 (vacancyOnBoard filledUnderAppointmentRules : Prop) : Prop :=
  vacancyOnBoard → filledUnderAppointmentRules

/-- R-5, s. 7.1. Government sets vice-president employment terms. -/
def section7_1 (isVicePresident governmentDeterminesCompensationAndBenefits : Prop) : Prop :=
  isVicePresident → governmentDeterminesCompensationAndBenefits

/-- R-5, s. 9. Board can designate employee to act for unavailable chief executive. -/
def section9 (chiefExecutiveAbsentOrUnable designatedPersonIsBoardEmployee : Prop) : Prop :=
  chiefExecutiveAbsentOrUnable ∧ designatedPersonIsBoardEmployee

/-- R-5, s. 11. Public Service Act governs appointments. -/
def section11 (secretaryOfficerOrEmployee appointedUnderPublicServiceAct : Prop) : Prop :=
  secretaryOfficerOrEmployee → appointedUnderPublicServiceAct

/-- R-5, s. 12. Professional fees alone do not create board member conflict. -/
def section12 (professionalFeesOnlyReason : Prop) : Prop :=
  professionalFeesOnlyReason

/-- R-5, s. 13. Chief executive exclusively serves Board work and duties. -/
def section13 (chiefExecutiveDevotesTimeExclusively : Prop) : Prop :=
  chiefExecutiveDevotesTimeExclusively

/-- R-5, s. 14. Effective date cannot precede website publication. -/
def section14 (publicationDate specifiedEffectiveDate : Nat) : Prop :=
  publicationDate ≤ specifiedEffectiveDate

/-- R-5, s. 14.1. Delegation power to named roles for statutory powers. -/
def section14_1 (delegateAuthorizedRole powerUnderEnumeratedActs : Prop) : Prop :=
  delegateAuthorizedRole ∧ powerUnderEnumeratedActs

/-- R-5, s. 15. Board quorum rules set by internal by-law. -/
def section15 (quorumRulesSpecifiedByInternalBylaw : Prop) : Prop :=
  quorumRulesSpecifiedByInternalBylaw

/-- R-5, s. 16. Approved minutes certified by competent person. -/
def section16 (minutesApproved minutesCertifiedByAuthorizedPerson : Prop) : Prop :=
  minutesApproved ∧ minutesCertifiedByAuthorizedPerson

/-- R-5, s. 16.0.1. Authorized signers for writing binding or attributable to Board. -/
def section16_0_1 (signedByChair signedByChiefExecutive signedByRegulationAuthorizedPerson : Prop) : Prop :=
  signedByChair ∨ signedByChiefExecutive ∨ signedByRegulationAuthorizedPerson

/-- R-5, s. 16.2. Certified intelligible transcript counts as documentary evidence. -/
def section16_2 (intelligibleWrittenTranscription certifiedByAuthorizedPerson : Prop) : Prop :=
  intelligibleWrittenTranscription ∧ certifiedByAuthorizedPerson

/-- R-5, s. 17. Good-faith immunity for official acts within function. -/
def section17 (coveredBoardActor officialAct withinFunctions goodFaith : Prop) : Prop :=
  coveredBoardActor ∧ officialAct ∧ withinFunctions ∧ goodFaith

/-- R-5, s. 18. Protection against specified judicial review and injunction proceedings within statutory scope. -/
def section18 (coveredActor actingInOfficialCapacity requestedReviewOrInjunction : Prop) : Prop :=
  coveredActor ∧ actingInOfficialCapacity ∧ requestedReviewOrInjunction

/-- R-5, s. 19. Court of Appeal judge may summarily annul contrary order on application. -/
def section19 (applicationToCourtOfAppealJudge orderContraryTo17Or18 : Prop) : Prop :=
  applicationToCourtOfAppealJudge ∧ orderContraryTo17Or18

/-- R-5, s. 19.1. Board inspection authority for compliance with listed Acts. -/
def section19_1 (boardAuthorizesInspector complianceWithinListedActs : Prop) : Prop :=
  boardAuthorizesInspector ∧ complianceWithinListedActs

/-- R-5, s. 19.2. Formal information demand with reasonable specified time. -/
def section19_2 (formalDemandNotified reasonableTimeSpecified informationWithinStatutoryScope : Prop) : Prop :=
  formalDemandNotified ∧ reasonableTimeSpecified ∧ informationWithinStatutoryScope

/-- R-5, s. 20. Board or appointee inquiry into matter within competence. -/
def section20 (inquiryWithinBoardCompetence undertakenByBoardOrAppointee : Prop) : Prop :=
  inquiryWithinBoardCompetence ∧ undertakenByBoardOrAppointee

/-- R-5, s. 20.1. No refusal to disclose covered records during inspection or inquiry. -/
def section20_1 (inspectionOrInvestigation coveredRecordsRequested refusalToCommunicate : Prop) : Prop :=
  inspectionOrInvestigation ∧ coveredRecordsRequested → ¬ refusalToCommunicate

/-- R-5, s. 21. Prohibition on obstruction or misleading authorized officer. -/
def section21 (authorizedInspectorOrInvestigator performingDuties obstructedOrMisled : Prop) : Prop :=
  authorizedInspectorOrInvestigator ∧ performingDuties ∧ obstructedOrMisled

/-- R-5, s. 21.1. Board may ask Superior Court for injunction on covered matter. -/
def section21_1 (coveredMatter boardAppliesToSuperiorCourt : Prop) : Prop :=
  coveredMatter ∧ boardAppliesToSuperiorCourt

/-- R-5, s. 22. Government department or agency disclosure gateway. -/
def section22 (boardAssumesProfessionalRemuneration authorizedBoardRequest : Prop) : Prop :=
  boardAssumesProfessionalRemuneration ∧ authorizedBoardRequest

/-- R-5, s. 22.1. Statutory information exchange with CNESST. -/
def section22_1 (boardRequestsCoveredInformation fromCNESST : Prop) : Prop :=
  boardRequestsCoveredInformation ∧ fromCNESST

/-- R-5, s. 22.2. Continuing insured-file update purpose for authorized data collection. -/
def section22_2 (purposeIsUpdatingCoveredInsuredFiles statutoryInformationRequest : Prop) : Prop :=
  purposeIsUpdatingCoveredInsuredFiles ∧ statutoryInformationRequest

/-- R-5, s. 23. Agreement power with listed external governmental counterparties. -/
def section23 (counterpartyOtherGovernmentOrCoveredBody compliesWithApplicableLaw : Prop) : Prop :=
  counterpartyOtherGovernmentOrCoveredBody ∧ compliesWithApplicableLaw

/-- R-5, s. 23.1. Government may authorize additional lawful agreements. -/
def section23_1 (governmentAuthorizes agreementConformsToLaw : Prop) : Prop :=
  governmentAuthorizes ∧ agreementConformsToLaw

/-- R-5, s. 24. Board fiscal year ends March 31. -/
def section24 (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- R-5, s. 24.1. Annual physician payments report no later than October 15. -/
def section24_1 (reportDate year : Nat) : Prop :=
  reportDate ≤ year * 10000 + 1015

/-- R-5, s. 24.3. Required information to Board on chief executive request for stated purpose. -/
def section24_3 (coveredPublicEntity requestedByChiefExecutive neededForStatutoryPurpose : Prop) : Prop :=
  coveredPublicEntity ∧ requestedByChiefExecutive ∧ neededForStatutoryPurpose

/-- R-5, s. 24.4. Board must report its §24.1 figures to the Minister for the two named statutory purposes. -/
def section24_4 (purposeWithinNamedStatutorySections reportTransmittedToMinister : Prop) : Prop :=
  purposeWithinNamedStatutorySections → reportTransmittedToMinister

/-- R-5, s. 25. Previous fiscal year management report to Minister by July 31. -/
def section25 (reportDate year : Nat) (submittedToMinister : Prop) : Prop :=
  reportDate ≤ year * 10000 + 731 ∧ submittedToMinister

/-- R-5, s. 26. Auditor General audits annually and when Government so orders. -/
def section26 (annualAudit governmentOrderedAdditionalAudit : Prop) : Prop :=
  annualAudit ∨ governmentOrderedAdditionalAudit

/-- R-5, s. 27. Previous government authorization for qualifying Board borrowing. -/
def section27 (governmentAuthorizedInAdvance qualifyingSecuritiesOrLoan : Prop) : Prop :=
  governmentAuthorizedInAdvance ∧ qualifyingSecuritiesOrLoan

/-- R-5, s. 28. Government guarantee for Board loan or obligation on prescribed terms. -/
def section28 (boardLoanOrObligation governmentGuaranteeConditionsMet : Prop) : Prop :=
  boardLoanOrObligation ∧ governmentGuaranteeConditionsMet

/-- R-5, s. 30. Covered funds restricted to obligations and statutory administration. -/
def section30 (fundsWithinProvision usedForObligationsOrStatutoryAdministration : Prop) : Prop :=
  fundsWithinProvision → usedForObligationsOrStatutoryAdministration

/-- R-5, s. 32. Minister’s action bounded by listed responsibility areas. -/
def section32 (ministerActsWithinEnumeratedResponsibilities : Prop) : Prop :=
  ministerActsWithinEnumeratedResponsibilities

/-- R-5, s. 33. Taxation Act source of base-period definition. -/
def section33 (basePeriodSource : String) : Prop :=
  basePeriodSource = "I-3, s. 737.18.6"

/-- R-5, s. 33.0.2. Statutory payroll rules scoped to definition and enumerated applications. -/
def section33_0_2 (purposeIsTotalPayrollOrEnumeratedApplication : Prop) : Prop :=
  purposeIsTotalPayrollOrEnumeratedApplication

/-- R-5, s. 33.0.3. Deemed association where reduction of total payroll is a principal reason for arrangement. -/
def section33_0_3 (separateEmployersOrBusinessTransfer mainPurposeReducesPayrollForYear : Prop) : Prop :=
  separateEmployersOrBusinessTransfer ∧ mainPurposeReducesPayrollForYear

/-- R-5, s. 33.0.4. Merger and other covered reorganization as payroll successor triggers. -/
def section33_0_4 (mergerOfCorporations coveredBusinessReorganization : Prop) : Prop :=
  mergerOfCorporations ∨ coveredBusinessReorganization

/-- R-5, s. 33.1. Civil Code article 77 does not govern covered contribution residency determination. -/
def section33_1 (residencyDeterminationUnderContributionDivision : Prop) : Prop :=
  residencyDeterminationUnderContributionDivision

/-- R-5, s. 33.2. Paid wages reference includes deemed payment. -/
def section33_2 (coveredWages paidOrDeemedPaid : Prop) : Prop :=
  coveredWages ∧ paidOrDeemedPaid

/-- R-5, s. 34. Exact contribution formula for covered wages with independently verified applicable rate. -/
def section34 (coveredWages rateNumerator rateDenominator : Nat) : Nat × Nat :=
  (coveredWages * rateNumerator, rateDenominator)

/-- R-5, s. 34.0.0.0.1. Payment schedule applies to covered employer wage contribution. -/
def section34_0_0_0_1 (employerSubjectToSection34 wagesPaidOrDeemedPaidInYear : Prop) : Prop :=
  employerSubjectToSection34 ∧ wagesPaidOrDeemedPaidInYear

/-- R-5, s. 34.0.0.0.2. Unpaid contribution at reconciliation deadline triggers interest branch. -/
def section34_0_0_0_2 (contributionUnpaid atReconciliationDeadline : Prop) : Prop :=
  contributionUnpaid ∧ atReconciliationDeadline

/-- R-5, s. 34.0.0.0.3. Instalment interest period ends at the earlier of payment and annual-interest liability. -/
def section34_0_0_0_3 (paymentDay annualInterestStart : Nat) : Nat :=
  min paymentDay annualInterestStart

/-- R-5, s. 34.0.0.1. Work reporting relationship affects §34 establishment attribution. -/
def section34_0_0_1 (employeeReportsAtEmployerEstablishment verifiedReportingBranch : Prop) : Prop :=
  employeeReportsAtEmployerEstablishment ∧ verifiedReportingBranch

/-- R-5, s. 34.0.0.2. Deemed Québec work reporting when no ordinary reporting or Québec payroll and employee is reasonably attributed to a Québec establishment. -/
def section34_0_0_2 (notRequiredToReportAtEmployerEstablishment wagesNotPaidFromQuebecEstablishment reasonablyAttributedToQuebecEstablishment : Prop) : Prop :=
  notRequiredToReportAtEmployerEstablishment ∧ wagesNotPaidFromQuebecEstablishment ∧ reasonablyAttributedToQuebecEstablishment

/-- R-5, s. 34.0.0.3. Covered services in Québec by employee of outside establishment enter special payroll rule. -/
def section34_0_0_3 (employeeEstablishmentOutsideQuebec providesCoveredServiceInQuebec : Prop) : Prop :=
  employeeEstablishmentOutsideQuebec ∧ providesCoveredServiceInQuebec

end QuebecLaw.HealthInsuranceBoard.Provisions001To090
