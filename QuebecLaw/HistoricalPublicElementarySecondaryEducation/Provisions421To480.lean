namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions421To480

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- E-8.1, s. 420. Council borrowing gate for own purposes or those of a requesting island board. -/
def councilBorrowingPower (law : Applicability)
    (ministerAuthorizationAndTerms : Prop)
    (councilPurpose : Prop)
    (islandBoardRequestForBoardPurpose : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ministerAuthorizationAndTerms ∧ (councilPurpose ∨ islandBoardRequestForBoardPurpose))

/-- E-8.1, s. 421. Qualifying debt funded from general revenue and ranked equally with unsecured loans. -/
def councilDebtRevenueAndRanking (law : Applicability)
    (issuedOrIncludedInBondedDebtOnStatutoryDate : Prop)
    (generalRevenueFunding : Prop)
    (directGeneralUnconditionalAndEqualUnsecuredRank : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (issuedOrIncludedInBondedDebtOnStatutoryDate ∧ generalRevenueFunding ∧ directGeneralUnconditionalAndEqualUnsecuredRank)

/-- E-8.1, s. 422. Indefeasibility on prescribed approval, seal and certificate with temporal cutoff. -/
def councilBondIndefeasibility (law : Applicability)
    (noIssueOrLoanAfterMarch7_1982 : Prop)
    (ministerApprovedResolution : Prop)
    (ministerSeal : Prop)
    (authorizedCertificateOfApprovalAndConformity : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (noIssueOrLoanAfterMarch7_1982 ∧ ministerApprovedResolution ∧ ministerSeal ∧ authorizedCertificateOfApprovalAndConformity)

/-- E-8.1, s. 423. Authority for designated holder of foreign-currency debt register outside Québec, subject to cutoff. -/
def foreignCurrencyRegisterAuthority (law : Applicability)
    (designeeAuthorizedByCouncil : Prop)
    (qualifyingForeignCurrencyDebt : Prop)
    (issueNotAfterMarch7_1982 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (designeeAuthorizedByCouncil ∧ qualifyingForeignCurrencyDebt ∧ issueNotAfterMarch7_1982)

/-- E-8.1, s. 424. Council classified as school corporation for former Civil Code art. 981 o. -/
def councilSchoolCorporationClassification (law : Applicability)
    (institutionIsCouncil : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (institutionIsCouncil)

/-- E-8.1, s. 425. By-law to improve instruction in underprivileged areas of covered island boards. -/
def instructionUpgradeByLawDuty (law : Applicability)
    (councilAdoptsByLaw : Prop)
    (measuresForCoveredUnderprivilegedAreas : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (councilAdoptsByLaw ∧ measuresForCoveredUnderprivilegedAreas)

/-- E-8.1, s. 426. Requested technical support must be provided to island boards. -/
def technicalSupportDuty (law : Applicability)
    (islandSchoolBoard : Prop)
    (technicalSupportRequested : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (islandSchoolBoard ∧ technicalSupportRequested)

/-- E-8.1, s. 427. Council determines resources a recipient board allocates for support. -/
def supportAllocationDetermination (law : Applicability)
    (technicalSupportProvidedToBoard : Prop)
    (councilDeterminesBoardAllocation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (technicalSupportProvidedToBoard ∧ councilDeterminesBoardAllocation)

/-- E-8.1, s. 428. Tax levy power for uncovered current-year expenses. -/
def islandLevyAuthority (law : Applicability)
    (expensesForCouncilOrIslandBoards : Prop)
    (unfundedByOtherCurrentYearRevenue : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (expensesForCouncilOrIslandBoards ∧ unfundedByOtherCurrentYearRevenue)

/-- E-8.1, s. 429. Uniform island rate with notice to municipal clerks within ten days. -/
def islandRateNotification (law : Applicability)
    (uniformTaxRate : Prop)
    (eachMunicipalClerkInformed : Prop)
    (daysAfterAdoptionOrApproval : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (uniformTaxRate ∧ eachMunicipalClerkInformed ∧ daysAfterAdoptionOrApproval ≤ 10)

/-- E-8.1, s. 430. Local collection for Council in one payment. -/
def municipalSchoolTaxCollection (law : Applicability)
    (islandMunicipality : Prop)
    (collectsOnCouncilBehalf : Prop)
    (singlePaymentDemanded : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (islandMunicipality ∧ collectsOnCouncilBehalf ∧ singlePaymentDemanded)

/-- E-8.1, s. 431. Annual remittance by April 1 regardless of collection. -/
def municipalSchoolTaxRemittance (law : Applicability)
    (amountRemittedByApril1 : Prop)
    (councilReceivedRemittance : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (amountRemittedByApril1 ∧ councilReceivedRemittance)

/-- E-8.1, s. 432. Council receives proceeds and determines allocations and dates. -/
def councilTaxProceedsAllocation (law : Applicability)
    (receivedForCouncilAndSchoolBoards : Prop)
    (annualLanguageBoardAmountDatesAndDivisionFixed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (receivedForCouncilAndSchoolBoards ∧ annualLanguageBoardAmountDatesAndDivisionFixed)

/-- E-8.1, s. 433. Approval above six percent of net eligible subsidies or 25 cents per $100. -/
def islandTaxElectorApproval (law : Applicability)
    (estimatedExpenditure netEligibleSubsidies rateCentsPerHundred : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (100 * estimatedExpenditure > 6 * netEligibleSubsidies ∨ rateCentsPerHundred > 25)

/-- E-8.1, s. 434. Annual preparation and distribution of budget. -/
def councilAnnualBudgetPreparation (law : Applicability)
    (preparedOnMinisterialDateForNextYear : Prop)
    (sentToMinister : Prop)
    (copySentToBoards : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (preparedOnMinisterialDateForNextYear ∧ sentToMinister ∧ copySentToBoards)

/-- E-8.1, s. 435. Fiscal year runs July 1 through following June 30. -/
def councilFiscalYear (law : Applicability)
    (july1ToNextJune30 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (july1ToNextJune30)

/-- E-8.1, s. 436. Expenditure balances allocated resources and own revenues. -/
def councilBalancedBudget (law : Applicability)
    (expenditure allocatedFunds ownRevenue : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (expenditure = allocatedFunds + ownRevenue)

/-- E-8.1, s. 437. Budget may include preceding surplus as revenue. -/
def priorSurplusMayBeRevenue (law : Applicability)
    (surplusFromPriorFiscalYear : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (surplusFromPriorFiscalYear)

/-- E-8.1, s. 438. Prior deficit as expense or averaging with ministerial authorization. -/
def priorDeficitTreatment (law : Applicability)
    (priorDeficit : Prop)
    (incorporatedAsExpenditure : Prop)
    (averagedUnderMinisterAuthorizationAndTerms : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (priorDeficit → incorporatedAsExpenditure ∨ averagedUnderMinisterAuthorizationAndTerms)

/-- E-8.1, s. 439. Imported section numbers for the Council. -/
def councilAdaptedProvisions (law : Applicability)
    (sectionNumber : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sectionNumber ∈ [305, 324, 325] ∨ (440 ≤ sectionNumber ∧ sectionNumber ≤ 446) ∨ (475 ≤ sectionNumber ∧ sectionNumber ≤ 477))

/-- E-8.1, s. 440. Public notice and draft transmission before school board by-law adoption. -/
def draftByLawNotice (law : Applicability)
    (fifteenDayPublicNoticeWithRequiredContents : Prop)
    (draftSentToEachCouncilWithinSamePeriod : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (fifteenDayPublicNoticeWithRequiredContents ∧ draftSentToEachCouncilWithinSamePeriod)

/-- E-8.1, s. 441. Effect after ten days or later delay specified in notice. -/
def byLawEffectiveDate (law : Applicability)
    (daysSinceNotice effectiveDelay : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (10 ≤ effectiveDelay ∧ effectiveDelay ≤ daysSinceNotice)

/-- E-8.1, s. 442. Director general transmits true copy within five days. -/
def byLawCopySentTimely (law : Applicability)
    (trueCopySentToEachCouncilByDirectorGeneral : Prop)
    (daysSinceNotice : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (trueCopySentToEachCouncilByDirectorGeneral ∧ daysSinceNotice ≤ 5)

/-- E-8.1, s. 443. Registration and signatures on by-law entries. -/
def byLawEntryComplies (law : Applicability)
    (registeredAtHeadOffice : Prop)
    (chairAndDirectorGeneralSigned : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (registeredAtHeadOffice ∧ chairAndDirectorGeneralSigned)

/-- E-8.1, s. 444. Any person may inspect during office hours. -/
def byLawRegisterInspection (law : Applicability)
    (withinBoardOfficeHours : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (withinBoardOfficeHours)

/-- E-8.1, s. 445. Posting and territorial newspaper publication. -/
def schoolBoardPublicNoticePublication (law : Applicability)
    (postedInEachSchool : Prop)
    (publishedInNewspaperCirculatedInBoardTerritory : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (postedInEachSchool ∧ publishedInNewspaperCirculatedInBoardTerritory)

/-- E-8.1, s. 446. Object and publication timing required. -/
def publicNoticeObjectAndTiming (law : Applicability)
    (objectStated : Prop)
    (timelyUnderActOrAsSoonAsPossible : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (objectStated ∧ timelyUnderActOrAsSoonAsPossible)

/-- E-8.1, s. 447. Mandatory official school policy by regulation and classified core content. -/
def officialSchoolPolicyDuty (law : Applicability)
    (establishedByGovernmentRegulation : Prop)
    (organizesEducationalServices : Prop)
    (addressesSpecifiedMandatorySubjects : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (establishedByGovernmentRegulation ∧ organizesEducationalServices ∧ addressesSpecifiedMandatorySubjects)

/-- E-8.1, s. 448. Official policy power subject to confessional committee powers for designated matters. -/
def confessionalCommitteeRegulatoryPriority (law : Applicability)
    (matterUnder447Paragraph4Through6 : Prop)
    (coveredConfessionalCommitteeRegulatoryPower : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (matterUnder447Paragraph4Through6 ∧ coveredConfessionalCommitteeRegulatoryPower)

/-- E-8.1, s. 449. Government may regulate school board immovable disposal and contracts for covered work/services. -/
def immovableRegulatoryScope (law : Applicability)
    (alienationNormsOrNominalSale : Prop)
    (coveredWorksOrProfessionalServiceContract : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (alienationNormsOrNominalSale ∨ coveredWorksOrProfessionalServiceContract)

/-- E-8.1, s. 450. Government powers for pupil transportation contracts. -/
def pupilTransportRegulatoryScope (law : Applicability)
    (contractAwardStagesOrTerms : Prop)
    (carrierEligibility : Prop)
    (minimumContractStipulations : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contractAwardStagesOrTerms ∨ carrierEligibility ∨ minimumContractStipulations)

/-- E-8.1, s. 451. Government can regulate municipal collection costs on disagreement. -/
def collectionCostsRegulatoryPower (law : Applicability)
    (costsOfMunicipalSchoolTaxCollection : Prop)
    (amountDisputed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (costsOfMunicipalSchoolTaxCollection ∧ amountDisputed)

/-- E-8.1, s. 452. Ministerial authority over covered staff conditions, permit and training standards. -/
def ministerPersonnelAndPermitRegulation (law : Applicability)
    (coveredStaffOutsideCertifiedAssociation : Prop)
    (teachingPermitRequirementsOrProcedure : Prop)
    (formalTrainingEvaluation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredStaffOutsideCertifiedAssociation ∨ teachingPermitRequirementsOrProcedure ∨ formalTrainingEvaluation)

/-- E-8.1, s. 453. Minister may define special education services for qualifying pupils. -/
def specialServicesRegulatoryPower (law : Applicability)
    (specialEducationalServicesForCoveredPupils : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (specialEducationalServicesForCoveredPupils)

/-- E-8.1, s. 454. Ministerial duty to regulate parent consultation after confessional committee consultation. -/
def confessionalParentConsultationRegulation (law : Applicability)
    (confessionalCommitteesConsulted : Prop)
    (regulatesParentConsultationOnRecognitionOrWithdrawal : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (confessionalCommitteesConsulted ∧ regulatesParentConsultationOnRecognitionOrWithdrawal)

/-- E-8.1, s. 455. Minister sets eligible expenses and reimbursement ceiling by regulation. -/
def electionReimbursementRegulation (law : Applicability)
    (setsEligibleExpenseNature : Prop)
    (setsMaximumReimbursement : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (setsEligibleExpenseNature ∧ setsMaximumReimbursement)

/-- E-8.1, s. 456. Publication, 60-day comment period and required prior review for named drafts. -/
def draftRegulationAdoptionGate (law : Applicability)
    (gazetteDraftWithCommentNotice : Prop)
    (commentPeriodElapsed : Prop)
    (priorReviewRequired : Prop)
    (superiorEducationCouncilReviewed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (gazetteDraftWithCommentNotice ∧ commentPeriodElapsed ∧ (priorReviewRequired → superiorEducationCouncilReviewed))

/-- E-8.1, s. 457. Consultation mechanisms after national group input. -/
def ministerConsultationMechanismDuty (law : Applicability)
    (nationalGroupsConsulted : Prop)
    (consultationMechanismsEstablished : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (nationalGroupsConsulted ∧ consultationMechanismsEstablished)

/-- E-8.1, s. 458. Gazette publication plus ten days or designated later delay. -/
def regulationCommencement (law : Applicability)
    (daysSinceGazettePublication effectiveDelay : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (10 ≤ effectiveDelay ∧ effectiveDelay ≤ daysSinceGazettePublication)

/-- E-8.1, s. 459. Ministerial programs and required compulsory and optional contents. -/
def officialProgramRequirements (law : Applicability)
    (preschoolAndSchoolProgramsEstablished : Prop)
    (includeCompulsoryAndOptionalObjectivesAndContent : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (preschoolAndSchoolProgramsEstablished ∧ includeCompulsoryAndOptionalObjectivesAndContent)

/-- E-8.1, s. 460. Minister establishes list of approved instructional equipment and supplies. -/
def approvedInstructionalEquipmentListDuty (law : Applicability)
    (ministerEstablishedListForOfficialPrograms : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ministerEstablishedListForOfficialPrograms)

/-- E-8.1, s. 461. Minister may list electives, uniform exam subjects and vocational training components. -/
def electiveAndVocationalListPowers (law : Applicability)
    (electivesOutsidePolicyOrUniformExamSubjects : Prop)
    (technicalOrVocationalProgramsSubjectsAndCredits : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electivesOutsidePolicyOrUniformExamSubjects ∨ technicalOrVocationalProgramsSubjectsAndCredits)

/-- E-8.1, s. 462. Gazette adoption notice states application date and object. -/
def programListAdoptionNotice (law : Applicability)
    (citedProgramOrList : Prop)
    (gazetteNoticeStatesStartDateAndObject : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (citedProgramOrList ∧ gazetteNoticeStatesStartDateAndObject)

/-- E-8.1, s. 463. Programs and lists distributed free of charge to named recipients. -/
def freeProgramListDistribution (law : Applicability)
    (distributedFreeToAllStatutoryRecipients : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (distributedFreeToAllStatutoryRecipients)

/-- E-8.1, s. 464. Minister establishes conditions for equivalence certificates based on nonstandard acquisition. -/
def equivalencyCertificateCriteriaDuty (law : Applicability)
    (nonstandardKnowledgeAcquisition : Prop)
    (criteriaOrConditionsEstablishedByMinister : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (nonstandardKnowledgeAcquisition ∧ criteriaOrConditionsEstablishedByMinister)

/-- E-8.1, s. 465. Uniform examination result review for error or ambiguity. -/
def uniformExaminationReviewPower (law : Applicability)
    (ministerialUniformExam : Prop)
    (errorOrAmbiguityRaisedAfterExam : Prop)
    (reviewPreventsUnduePenalty : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ministerialUniformExam ∧ errorOrAmbiguityRaisedAfterExam ∧ reviewPreventsUnduePenalty)

/-- E-8.1, s. 466. Minister issues secondary and vocational secondary diplomas. -/
def ministerDiplomaIssueDuty (law : Applicability)
    (secondaryOrSecondaryVocationalDiploma : Prop)
    (issuedByMinister : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (secondaryOrSecondaryVocationalDiploma ∧ issuedByMinister)

/-- E-8.1, s. 467. Annual allocation rules after consultation and Treasury Board submission. -/
def annualFundingRulesProcess (law : Applicability)
    (boardsConsulted : Prop)
    (allocationRulesEstablishedAnnually : Prop)
    (sentToTreasuryBoard : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (boardsConsulted ∧ allocationRulesEstablishedAnnually ∧ sentToTreasuryBoard)

/-- E-8.1, s. 468. Funding rules must provide fair, nondiscriminatory distribution. -/
def fairFundingRules (law : Applicability)
    (fairGrantAndSubsidyApportionment : Prop)
    (nonDiscriminatoryApportionment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (fairGrantAndSubsidyApportionment ∧ nonDiscriminatoryApportionment)

/-- E-8.1, s. 469. Equalization uses relative standardized taxable assessments. -/
def schoolBoardEqualizationRule (law : Applicability)
    (allowancesProvided : Prop)
    (basedOnRelativeStandardizedAssessment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (allowancesProvided ∧ basedOnRelativeStandardizedAssessment)

/-- E-8.1, s. 470. Free allocation rules to boards and school councils. -/
def freeFundingRuleDistribution (law : Applicability)
    (freeCopySentToBoardsAndCouncils : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (freeCopySentToBoardsAndCouncils)

/-- E-8.1, s. 471. Ministerial subrogation capped by grant paid for covered damage. -/
def propertyDamageSubrogationCeiling (law : Applicability)
    (paidQualifyingPropertyDamageSubsidy : Prop)
    (thirdPartyResponsible : Prop)
    (subsidy recovery : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (paidQualifyingPropertyDamageSubsidy ∧ thirdPartyResponsible ∧ recovery ≤ subsidy)

/-- E-8.1, s. 472. Covered boards enforce applicable copyright agreement. -/
def copyrightAgreementBindingScope (law : Applicability)
    (boardRepresentedByPartyOrganization : Prop)
    (unrepresentedAndDesignatedByMinister : Prop)
    (agreementApplicable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ((boardRepresentedByPartyOrganization ∨ unrepresentedAndDesignatedByMinister) ∧ agreementApplicable)

/-- E-8.1, s. 473. Distinct withholding and reduction conditions and protected authorized-loan grants. -/
def fundingInterventionPower (law : Applicability)
    (withholding : Bool)
    (loanDebtServiceGrant : Prop)
    (pupilTransportGrant : Prop)
    (boardRefusesOrNeglectsCompliance : Prop)
    (serviceNotRenderedOrAllocationConditionsBreached : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (¬ loanDebtServiceGrant ∧ (if withholding then ¬ pupilTransportGrant ∧ boardRefusesOrNeglectsCompliance else serviceNotRenderedOrAllocationConditionsBreached))

/-- E-8.1, s. 474. Minister may request creation of nonprofit for materials evaluation or non-textbook production. -/
def teachingMaterialsCompanyRequest (law : Applicability)
    (ministerialRequest : Prop)
    (nonprofitWithTeacherMajority : Prop)
    (evaluationOrNonTextbookMaterialsPurpose : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ministerialRequest ∧ nonprofitWithTeacherMajority ∧ evaluationOrNonTextbookMaterialsPurpose)

/-- E-8.1, s. 475. Inquiry commission powers for designated investigation with imprisonment excluded. -/
def investigationPowers (law : Applicability)
    (ministerDesignatedInvestigator : Prop)
    (exercisingInvestigationPowersUnderC37 : Prop)
    (impositionOfImprisonment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ministerDesignatedInvestigator ∧ exercisingInvestigationPowersUnderC37 ∧ ¬ impositionOfImprisonment)

/-- E-8.1, s. 476. Government can temporarily suspend and appoint administrator for incompatible practices or situations. -/
def boardSuspensionAuthority (law : Applicability)
    (duringOrAfterVerificationOrInvestigation : Prop)
    (incompatiblePracticeOrToleratedSituation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (duringOrAfterVerificationOrInvestigation ∧ incompatiblePracticeOrToleratedSituation)

/-- E-8.1, s. 477. Administrator annulment subject to good-faith third-party rights. -/
def administratorDecisionAnnulment (law : Applicability)
    (governmentAppointedAdministrator : Prop)
    (boardDecision : Prop)
    (goodFaithThirdPartyRightsRespected : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (governmentAppointedAdministrator ∧ boardDecision ∧ goodFaithThirdPartyRightsRespected)

/-- E-8.1, s. 478. Preserves classified historic confessional-school rights and privileges. -/
def confessionalPrivilegesPreserved (law : Applicability)
    (heldAtCommencementOfConstitutionAct1867 : Prop)
    (confessionalSchoolRightOrPrivilege : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (heldAtCommencementOfConstitutionAct1867 ∧ confessionalSchoolRightOrPrivilege)

/-- E-8.1, s. 479. I-14 confessionality provisions for classified boards prevail to extent of inconsistency. -/
def confessionalBoardRulePriority (law : Applicability)
    (coveredScheduleOrNewDissentientBoard : Prop)
    (inconsistentConfessionalityProvision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredScheduleOrNewDissentientBoard ∧ inconsistentConfessionalityProvision)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions421To480
