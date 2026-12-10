namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions551To600

/-- I-14 s. 477. Copyright acquisition for Québec. -/
def governmentMayAcquirePublicationCopyright (governmentAcquiresForQuebec
    copyrightInBookMapOrOtherPublication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAcquiresForQuebec ∧
    copyrightInBookMapOrOtherPublication)

/-- I-14 s. 478. Free distribution of publications to pupils under imposed conditions. -/
def schoolPublicationDistributionAuthorized (governmentDistributesToSchoolPupils listedPublication
    distributedFree imposedConditionsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentDistributesToSchoolPupils ∧ listedPublication ∧
    distributedFree ∧ imposedConditionsMet)

/-- I-14 s. 479. Government exhibition regulation and Gazette publication. -/
def schoolExhibitionRegulationCoreComplies (governmentRegulation ministerReport
    exhibitionEstablishmentOrAdministration publishedInGazette : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ ministerReport ∧
    exhibitionEstablishmentOrAdministration ∧ publishedInGazette)

/-- I-14 s. 480. Duty to offer special services for children unable to benefit from regular
    instruction for the stated reason. -/
def specialEducationalServicesDutyApplies (schoolBoard
    childUnableToAccessRegularInstructionBecauseOfPhysicalOrMentalDisability : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (schoolBoard ∧
    childUnableToAccessRegularInstructionBecauseOfPhysicalOrMentalDisability)

/-- I-14 s. 481. Gazette publication or later specified date for regulation concerning the nature
    of services. -/
def specialEducationRegulationEffective (governmentRegulation definesServicesUnder480
    publishedInGazette laterSpecifiedDateReachedIfAny : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ definesServicesUnder480 ∧
    publishedInGazette ∧ laterSpecifiedDateReachedIfAny)

/-- I-14 s. 482. Consultation of all three categories before admission. -/
def specialEducationAdmissionConsultationComplies (parentsConsulted relevantTeachersConsulted
    concernedStaffConsulted allBeforeAdmission : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (parentsConsulted ∧ relevantTeachersConsulted ∧
    concernedStaffConsulted ∧ allBeforeAdmission)

/-- I-14 s. 483. Duty to take necessary measures for appropriate classes. -/
def furtherEducationAdmissionMeasuresRequired (personWithDisabilityUnderE20_1
    needsFurtherGeneralAndVocationalEducationForIntegration withinStatutorySchoolYearWindow16To21 :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (personWithDisabilityUnderE20_1 ∧
    needsFurtherGeneralAndVocationalEducationForIntegration ∧
    withinStatutorySchoolYearWindow16To21)

/-- I-14 s. 484. Authority for other educational services. -/
def otherEducationalServicesMayBeOrganized (schoolOrRegionalSchoolBoard personsOutsideSection33 :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (schoolOrRegionalSchoolBoard ∧ personsOutsideSection33)

/-- I-14 s. 487. Archived confessional framework directs parity of treatment, rights, privileges
    and obligations with Protestant persons. -/
def schoolTreatmentParityUnderArchivedPart (partAppliesToMunicipality
    personWithinJewishReligiousCategory schoolPurpose : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partAppliesToMunicipality ∧ personWithinJewishReligiousCategory
    ∧ schoolPurpose)

/-- I-14 s. 488. Archived routing to Protestant public board or sole board. -/
def confessionalSchoolTaxRecipientMatches (partApplies qualifyingTaxpayer
    protestantPublicSchoolBoardExists paidToProtestantBoard paidToSoleExistingBoard : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partApplies ∧ qualifyingTaxpayer ∧
    ((protestantPublicSchoolBoardExists ∧ paidToProtestantBoard) ∨ (¬
    protestantPublicSchoolBoardExists ∧ paidToSoleExistingBoard)))

/-- I-14 s. 489. Reallocation between assessment statements under archived confessional system. -/
def propertyRollReclassificationRequired (partApplies
    propertyOfPersonInStatedJewishReligiousCategory
    propertyListedOnNeitherCatholicNorProtestantRoll : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partApplies ∧ propertyOfPersonInStatedJewishReligiousCategory ∧
    propertyListedOnNeitherCatholicNorProtestantRoll)

/-- I-14 s. 490. Population counted for the archived Protestant-board share of school tax. -/
def protestantTaxAllocationIncludesSpecifiedPopulation (partApplies
    taxMoneyDividedBetweenConfessionalBoardsByPopulation subjectInJewishReligiousCategory : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partApplies ∧
    taxMoneyDividedBetweenConfessionalBoardsByPopulation ∧ subjectInJewishReligiousCategory)

/-- I-14 s. 491. Counting under the annual grant distribution rule, using the latest census. -/
def protestantGrantAllocationIncludesSpecifiedPopulation (partApplies
    annualGrantDividedByMinisterBasedOnLatestCensus lastCensusShowsJewishReligiousCategory : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partApplies ∧ annualGrantDividedByMinisterBasedOnLatestCensus ∧
    lastCensusShowsJewishReligiousCategory)

/-- I-14 s. 492. Compulsion safeguard on objection. -/
def religiousParticipationCompulsionProhibited (partApplies jewishPupil
    prescribedReligiousReadingStudyOrPractice parentTutorOrPersonResponsibleObjects : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (partApplies ∧ jewishPupil ∧
    prescribedReligiousReadingStudyOrPractice ∧ parentTutorOrPersonResponsibleObjects)

/-- I-14 s. 493. Territorial exception. -/
def confessionalPartTerritoriallyExcluded (withinGreaterMontrealProtestantSchoolBoardJurisdiction :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (withinGreaterMontrealProtestantSchoolBoardJurisdiction)

/-- I-14 s. 494. Part-specific territory definition excluding confessional-board municipalities. -/
def islandOfMontrealWithinPartDefinition (schoolMunicipalityEstablishedUnder1972Chapter60Section1
    underConfessionalBoardAuthority : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (schoolMunicipalityEstablishedUnder1972Chapter60Section1 ∧ ¬
    underConfessionalBoardAuthority)

/-- I-14 s. 495. Identity of statutory council established by this provision. -/
def isMontrealIslandSchoolCouncil (bodyNamedConseilScolaireDeLIleDeMontreal : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bodyNamedConseilScolaireDeLIleDeMontreal)

/-- I-14 s. 496. Council legal status. -/
def councilHasLegalPersonality (entityIsMontrealIslandSchoolCouncil : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (entityIsMontrealIslandSchoolCouncil)

/-- I-14 s. 497. Head office must be in Ville de Montréal. -/
def councilHeadOfficeLocationComplies (officeWithinVilleDeMontreal : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (officeWithinVilleDeMontreal)

/-- I-14 s. 498. Seventeen-member allocation by institution. -/
def councilMemberAllocationComplies (members catholicMontrealMembers protestantMontrealMembers
    governmentMembers : Nat) (otherBoardsOneMemberEach designeesMeetApplicableRules : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (members = 17 ∧ catholicMontrealMembers = 6 ∧
    protestantMontrealMembers = 2 ∧ governmentMembers = 3 ∧ otherBoardsOneMemberEach ∧
    designeesMeetApplicableRules)

/-- I-14 s. 498.1. Confessional representatives’ permitted voting scope. -/
def confessionalRepresentativeMayVote (designatedByConfessionalSchoolBoard
    matterWithinCouncilJurisdictionRespectingConfessionalBoards : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedByConfessionalSchoolBoard ∧
    matterWithinCouncilJurisdictionRespectingConfessionalBoards)

/-- I-14 s. 499. Government fixes remuneration in listed categories. -/
def governmentSetsCouncilCompensation (councilMemberOrSubstitute feesAllowancesSalaryOrSupplement :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (councilMemberOrSubstitute ∧ feesAllowancesSalaryOrSupplement)

/-- I-14 s. 500. Disqualification for appointment as member or substitute. -/
def councilAppointmentDisqualification (officerOrEmployeeOfBoardOrCouncil
    undertakingOrContractWithBoardOrCouncil qualifyingSurety : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (officerOrEmployeeOfBoardOrCouncil ∨
    undertakingOrContractWithBoardOrCouncil ∨ qualifyingSurety)

/-- I-14 s. 501. Term duration for board-designated members. -/
def schoolBoardDesigneeTermMatchesCommissionerTerm (designatedBySchoolBoard
    termMatchesCommissionerTerm : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedBySchoolBoard ∧ termMatchesCommissionerTerm)

/-- I-14 s. 502. Listed cessation events, including four consecutive months of absence. -/
def councilMembershipEnds (died lostNecessaryQualifications refusedOffice resignedInWriting
    absentFromSittingsFourConsecutiveMonths : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (died ∨ lostNecessaryQualifications ∨ refusedOffice ∨
    resignedInWriting ∨ absentFromSittingsFourConsecutiveMonths)

/-- I-14 s. 503. Fallback after school board inaction. -/
def governmentMayFillBoardVacancy (responsibleSchoolBoardFailedToReplaceWithin30Days
    ministerRecommended governmentCandidateFromSameBoard : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (responsibleSchoolBoardFailedToReplaceWithin30Days ∧
    ministerRecommended ∧ governmentCandidateFromSameBoard)

/-- I-14 s. 504. Transfer to confessional boards within 30 days. -/
def councilConfessionalTaxRemittanceTimely (daysAfterReceipt : Nat) (schoolTaxProceedsReceived
    sumsLeviedForConfessionalBoardsUnder567_11 paidToBoards : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (schoolTaxProceedsReceived ∧
    sumsLeviedForConfessionalBoardsUnder567_11 ∧ paidToBoards ∧ daysAfterReceipt ≤ 30)

/-- I-14 s. 504.1. Council by-law for improving instruction in covered disadvantaged areas. -/
def underprivilegedAreaInstructionBylawDutyComplies (councilBylaw
    measuresToUpgradeInstructionInCoveredUnderprivilegedAreas : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (councilBylaw ∧
    measuresToUpgradeInstructionInCoveredUnderprivilegedAreas)

/-- I-14 s. 504.2. Council jurisdiction by agreement and to the extent delegated. -/
def confessionalBoardDelegationAvailable (agreementWithConfessionalSchoolBoard
    particularRightPowerOrObligationDelegated : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (agreementWithConfessionalSchoolBoard ∧
    particularRightPowerOrObligationDelegated)

/-- I-14 s. 505. Value thresholds are expressed in cents. -/
def immovableOperationNeedsMinisterialAuthorization (operationCostCents annualRentCents : Nat)
    (coveredPurchaseDispositionOrWorks coveredImmovableLease leaseExceedsThreeYears
      verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    ((coveredPurchaseDispositionOrWorks ∧ 10000000 < operationCostCents) ∨
      (coveredImmovableLease ∧ (leaseExceedsThreeYears ∨ 10000000 < annualRentCents)))

/-- I-14 s. 506. Borrowing gate. -/
def councilBorrowingAuthorized (ministerAuthorized ministerialTermsMet
    legallyRecognizedBorrowingMode forCouncilOrSchoolBoardNeeds : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerAuthorized ∧ ministerialTermsMet ∧
    legallyRecognizedBorrowingMode ∧ forCouncilOrSchoolBoardNeeds)

/-- I-14 s. 507. Agreement gate for confessional-board revenue under debt financing. -/
def confessionalBoardRevenueCanBeUsedForCouncilDebt (section504_2AgreementExists
    principalAmortizationOrInterestOnCouncilDebt : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (section504_2AgreementExists ∧
    principalAmortizationOrInterestOnCouncilDebt)

/-- I-14 s. 508. Seal and certificate validity rule with the statutory cutoff. -/
def legacyCouncilBondValidityConclusive (bondOrLoanWithinCutoffMarch7_1982
    ministerApprovedIssuanceResolution prescribedSealAndCertificate : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bondOrLoanWithinCutoffMarch7_1982 ∧
    ministerApprovedIssuanceResolution ∧ prescribedSealAndCertificate)

/-- I-14 s. 509. Loan subsidy authority and appropriations. -/
def councilDebtSubsidyAvailable (ministerActsForGovernment appropriatedFunds
    paymentOfPrincipalOrInterestOnCouncilLoan ministerialConditionsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerActsForGovernment ∧ appropriatedFunds ∧
    paymentOfPrincipalOrInterestOnCouncilLoan ∧ ministerialConditionsMet)

/-- I-14 s. 510. Registration displaces D-7 ss. -/
def foreignCurrencyDebtRegistrationDisplacesMunicipalRules (eligibleForeignCurrencyCouncilDebt
    bondIssueNotAfterMarch7_1982 recordedInAuthorizedRegister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (eligibleForeignCurrencyCouncilDebt ∧
    bondIssueNotAfterMarch7_1982 ∧ recordedInAuthorizedRegister)

/-- I-14 s. 511. Purpose-limited school board characterization under Civil Code art. -/
def councilDeemedSchoolBoardForCivilCode (isCouncil civilCodeArticle1339Purpose : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (isCouncil ∧ civilCodeArticle1339Purpose)

/-- I-14 s. 512. One-year revision or replacement route. -/
def councilPlanRevisionTimely (ministerRequestedRevision revisionOrNewPlanNecessary withinOneYear
    ofExistingPlanOrReplacement : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequestedRevision ∧ revisionOrNewPlanNecessary ∧
    withinOneYear ∧ ofExistingPlanOrReplacement)

/-- I-14 s. 513. Express applicability required for other Parts. -/
def otherPartAppliesToCouncil (otherPartExpresslyMadeApplicableToCouncil : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (otherPartExpresslyMadeApplicableToCouncil)

/-- I-14 s. 514. Signature equivalence and distinct signatories by instrument type. -/
def facsimileHasCouncilSignatureEffect (coveredEngravedLithographedOrPrintedFacsimile
    presidentFacsimileOnCouncilBond authorizedFacsimilesOnCouncilNoteCouponOrCheque : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredEngravedLithographedOrPrintedFacsimile ∧
    (presidentFacsimileOnCouncilBond ∨ authorizedFacsimilesOnCouncilNoteCouponOrCheque))

/-- I-14 s. 515. Incorporation of s. -/
def councilSection237PowerApplies (exerciseForCouncilPurposes necessaryAdaptationsUsed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (exerciseForCouncilPurposes ∧ necessaryAdaptationsUsed)

/-- I-14 s. 516. Age and territorial scope, plus relevant information condition. -/
def councilCensusScopePermitted (ageYears : Nat) (domiciledInCoveredSchoolBoardTerritory
    informationUsefulOrNecessaryToCouncilObjects : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (ageYears < 21 ∧ domiciledInCoveredSchoolBoardTerritory ∧
    informationUsefulOrNecessaryToCouncilObjects)

/-- I-14 s. 517. Retirement plan governed by adapted s. -/
def councilStaffRetirementPlanAuthorized (forCouncilStaff compliesWithAdaptedSection232Terms :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (forCouncilStaff ∧ compliesWithAdaptedSection232Terms)

/-- I-14 s. 518. Group insurance governed by adapted s. -/
def councilGroupInsuranceAuthorized (forCouncilStaffAndDependants
    compliesWithAdaptedSection233Terms : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (forCouncilStaffAndDependants ∧
    compliesWithAdaptedSection233Terms)

/-- I-14 s. 519. Exceptions to minimum school board estimate. -/
def belowMinimumBudgetReductionAvailable (boardAgreed
    councilAssumesCoveredExpenditureAndServiceInWholeOrPart : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardAgreed ∨
    councilAssumesCoveredExpenditureAndServiceInWholeOrPart)

/-- I-14 s. 519.1. Specified incorporated sections and adaptations. -/
def incorporatedCouncilBudgetRuleApplies (isSection339_339_1Or339_3To339_6 necessaryAdaptationsMade
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (isSection339_339_1Or339_3To339_6 ∧ necessaryAdaptationsMade)

/-- I-14 s. 520. Annual school board funding on Council-set dates. -/
def councilAnnualFundingDutyComplies (paymentsAtDatesSetByCouncil
    coversAmountsRequiredForBoardBudgetAdministration : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (paymentsAtDatesSetByCouncil ∧
    coversAmountsRequiredForBoardBudgetAdministration)

/-- I-14 s. 521. Financial reporting and attachments. -/
def councilFinancialStatementsSubmissionComplies (daysAfterSchoolYearEnd : Nat)
    (councilSentStatementsToMinister eachBoardFinancialStatementsAttached copiesSentToSchoolBoards
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (councilSentStatementsToMinister ∧ daysAfterSchoolYearEnd ≤ 90 ∧
    eachBoardFinancialStatementsAttached ∧ copiesSentToSchoolBoards)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions551To600
