import Std.Internal.Rat
import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions301To360

open Std.Internal (Rat)
open QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050 (Context)

/-- Section 301. Separate reporting lines for school board management and school-assigned personnel. -/
def personnelAuthority (c : Context) (managementStaff schoolAssignedStaff directorGeneralSupervises principalSupervises : Prop) : Prop :=
  c.sectionApplies "301" ∧
    ((managementStaff → directorGeneralSupervises) ∧ (schoolAssignedStaff → principalSupervises))

/-- Section 302. Archived appointments and qualifications for Catholic and Protestant support roles. -/
def historicalConfessionalServiceAppointments (c : Context) (catholicExecutiveAppointee authorizedByDiocesanBishop protestantExecutiveAppointee recommendedByProtestantCommittee : Prop) : Prop :=
  c.sectionApplies "302" ∧
    (catholicExecutiveAppointee ∧ authorizedByDiocesanBishop ∧ protestantExecutiveAppointee ∧ recommendedByProtestantCommittee)

/-- Section 303. Designated adult education lead when board provides those services. -/
def adultEducationAppointment (c : Context) (adultEducationProvided responsiblePersonAppointed : Prop) : Prop :=
  c.sectionApplies "303" ∧
    (adultEducationProvided → responsiblePersonAppointed)

/-- Section 304. Personnel assignments account for requirements and collective agreements. -/
def staffAssignmentConsiderations (c : Context) (schoolCouncilStaffingRequirementsConsidered collectiveAgreementsConsidered : Prop) : Prop :=
  c.sectionApplies "304" ∧
    (schoolCouncilStaffingRequirementsConsidered ∧ collectiveAgreementsConsidered)

/-- Section 305. Management responsibility for board-owned property. -/
def boardPropertyManagement (c : Context) (propertyOwnedByBoard : Prop) : Prop :=
  c.sectionApplies "305" ∧
    (propertyOwnedByBoard)

/-- Section 306. By-law authority for use of school premises. -/
def premisesUseNorms (c : Context) (schoolPremisesUse establishedByBylaw : Prop) : Prop :=
  c.sectionApplies "306" ∧
    (schoolPremisesUse ∧ establishedByBylaw)

/-- Section 307. Board duty to ensure repair of property supplied to schools. -/
def schoolPropertyRepair (c : Context) (propertyProvidedToSchool keptInGoodRepair : Prop) : Prop :=
  c.sectionApplies "307" ∧
    (propertyProvidedToSchool → keptInGoodRepair)

/-- Section 308. Board power to regulate supply, maintenance and replacement. -/
def supplyAndMaintenanceBylaw (c : Context) (governsSupplyMaintenanceOrReplacement adoptedByBylaw : Prop) : Prop :=
  c.sectionApplies "308" ∧
    (governsSupplyMaintenanceOrReplacement ∧ adoptedByBylaw)

/-- Section 309. Board supplies required materials free to pupils. -/
def freeInstructionalMaterialDuty (c : Context) (requiredInstructionalResources providedFree : Prop) : Prop :=
  c.sectionApplies "309" ∧
    (requiredInstructionalResources → providedFree)

/-- Section 310. Board ensures documentary resources are available. -/
def documentaryResourcesAvailable (c : Context) (resourcesAvailableToPupils : Prop) : Prop :=
  c.sectionApplies "310" ∧
    (resourcesAvailableToPupils)

/-- Section 311. Expropriation gate for board purposes and ministerial authorization. -/
def schoolBoardExpropriation (c : Context) (immovableForBoardPurposes ministerAuthorized : Prop) : Prop :=
  c.sectionApplies "311" ∧
    (immovableForBoardPurposes ∧ ministerAuthorized)

/-- Section 312. Fiscal year from July 1 through June 30 of following year. -/
def boardFiscalYear (c : Context) (startYear startMonth startDay endYear endMonth endDay : Nat) : Prop :=
  c.sectionApplies "312" ∧
    (startMonth = 7 ∧ startDay = 1 ∧ endYear = startYear + 1 ∧ endMonth = 6 ∧ endDay = 30)

/-- Section 313. Annual allocations include council and committee operation. -/
def annualSchoolResourceRules (c : Context) (annualRulesAndModalities amountsForSchoolCouncilsAndCommittees : Prop) : Prop :=
  c.sectionApplies "313" ∧
    (annualRulesAndModalities ∧ amountsForSchoolCouncilsAndCommittees)

/-- Section 314. Approval of estimates and advance notice of proposed amendment. -/
def approveSchoolBudgetEstimates (c : Context) (boardApproved proposesAmendments noticeToSchoolCouncilInAdvance : Prop) : Prop :=
  c.sectionApplies "314" ∧
    (boardApproved ∧ (proposesAmendments → noticeToSchoolCouncilInAdvance))

/-- Section 315. Board approval before estimates become effective. -/
def schoolBudgetEffect (c : Context) (boardApproved : Prop) : Prop :=
  c.sectionApplies "315" ∧
    (boardApproved)

/-- Section 316. Annual budget adoption, transmission and contents. -/
def annualBoardBudgetContents (c : Context) (adopted forwardedInPrescribedFormAndDate schoolEstimatesIncluded committeeOperationFunding : Prop) : Prop :=
  c.sectionApplies "316" ∧
    (adopted ∧ forwardedInPrescribedFormAndDate ∧ schoolEstimatesIncluded ∧ committeeOperationFunding)

/-- Section 317. Public notice at least fifteen days before contemplated adoption. -/
def boardBudgetNotice (c : Context) (publicNotice : Prop) (daysBeforeProposedAdoption : Nat) : Prop :=
  c.sectionApplies "317" ∧
    (publicNotice ∧ 15 ≤ daysBeforeProposedAdoption)

/-- Section 318. Budgetary balance of expenses and financial resources plus own revenue. -/
def balancedBoardBudget (c : Context) (expenses allocatedResources ownRevenue : Nat) : Prop :=
  c.sectionApplies "318" ∧
    (expenses = allocatedResources + ownRevenue)

/-- Section 319. Discretionary prior-year surplus inclusion as revenue. -/
def priorSurplusTreatment (c : Context) (precedingYearSurplus includedAsRevenue : Prop) : Prop :=
  c.sectionApplies "319" ∧
    (precedingYearSurplus ∧ includedAsRevenue)

/-- Section 320. Ordinary deficit inclusion as expenditure absent ministerial spreading authorization. -/
def priorDeficitTreatment (c : Context) (precedingYearDeficit authorizedSpreading includedAsExpense : Prop) : Prop :=
  c.sectionApplies "320" ∧
    (precedingYearDeficit ∧ ¬ authorizedSpreading → includedAsExpense)

/-- Section 321. Authority for necessary unbudgeted expenditure. -/
def necessaryUnbudgetedExpenditure (c : Context) (necessary beforeAdoptionOrOutsideBudget : Prop) : Prop :=
  c.sectionApplies "321" ∧
    (necessary ∧ beforeAdoptionOrOutsideBudget)

/-- Section 322. Accountability extends to board and school financial operations. -/
def financialAccountability (c : Context) (boardOperations coveredSchoolOperations : Prop) : Prop :=
  c.sectionApplies "322" ∧
    (boardOperations ∨ coveredSchoolOperations)

/-- Section 323. Financial statements for each principal periodically or upon request. -/
def principalFinancialStatement (c : Context) (regularOrRequested statementOfRevenueExpensesCommitmentsProvided : Prop) : Prop :=
  c.sectionApplies "323" ∧
    (regularOrRequested → statementOfRevenueExpensesCommitmentsProvided)

/-- Section 324. External auditor appointment and report scope. -/
def boardExternalAuditor (c : Context) (appointedAtFiscalYearStart externalAuditor reportsBoardAndSchoolFinancialTransactions : Prop) : Prop :=
  c.sectionApplies "324" ∧
    (appointedAtFiscalYearStart ∧ externalAuditor ∧ reportsBoardAndSchoolFinancialTransactions)

/-- Section 325. Annual financial and auditor reports to Minister. -/
def annualFinancialReportTransmission (c : Context) (annualReport externalAuditReport transmittedToMinisterInPrescribedFormAndDate : Prop) : Prop :=
  c.sectionApplies "325" ∧
    (annualReport ∧ externalAuditReport ∧ transmittedToMinisterInPrescribedFormAndDate)

/-- Section 326. Minister-authorized borrowing through lawful means. -/
def boardBorrowing (c : Context) (ministerAuthorized lawfulBorrowingMode followsMinisterConditionsAndModalities : Prop) : Prop :=
  c.sectionApplies "326" ∧
    (ministerAuthorized ∧ lawfulBorrowingMode ∧ followsMinisterConditionsAndModalities)

/-- Section 327. Dual prior approval for foreign market or foreign currency borrowing. -/
def foreignBorrowingAuthorization (c : Context) (nonCanadianMarket foreignCurrencyRepayment financeMinisterPriorApproval educationMinisterPriorApproval : Prop) : Prop :=
  c.sectionApplies "327" ∧
    ((nonCanadianMarket ∨ foreignCurrencyRepayment) → financeMinisterPriorApproval ∧ educationMinisterPriorApproval)

/-- Section 328. Board disclosure and authorization of financial institution disclosures. -/
def financialInformationOnRequest (c : Context) (requestedByMinister suppliedInformation authorizedFinancialInstitutions : Prop) : Prop :=
  c.sectionApplies "328" ∧
    (requestedByMinister → suppliedInformation ∧ authorizedFinancialInstitutions)

/-- Section 329. Government subsidy for repayment of loan principal or interest through approved funds. -/
def loanPaymentSubsidy (c : Context) (ministerGranted meetsMinisterTerms annuallyVotedFunds coversLoanPrincipalOrInterest : Prop) : Prop :=
  c.sectionApplies "329" ∧
    (ministerGranted ∧ meetsMinisterTerms ∧ annuallyVotedFunds ∧ coversLoanPrincipalOrInterest)

/-- Section 330. Board transportation authority for direct or contracted service with ministerial authorization. -/
def schoolTransportationAuthority (c : Context) (pupilTransportationInTerritory transportMinisterAuthorized ownOrContractedArrangement : Prop) : Prop :=
  c.sectionApplies "330" ∧
    (pupilTransportationInTerritory ∧ transportMinisterAuthorized ∧ ownOrContractedArrangement)

/-- Section 331. Ordinary free transportation with optional noon home-meal service exception. -/
def schoolTransportationChargeException (c : Context) (boardTransport feeClaimed optionalNoonHomeMealService : Prop) : Prop :=
  c.sectionApplies "331" ∧
    (boardTransport ∧ feeClaimed → optionalNoonHomeMealService)

/-- Section 332. Transportation agreement for pupils of eligible partner institution. -/
def crossInstitutionTransportAgreement (c : Context) (agreement withOtherBoardPrivateSchoolOrCollege : Prop) : Prop :=
  c.sectionApplies "332" ∧
    (agreement ∧ withOtherBoardPrivateSchoolOrCollege)

/-- Section 333. Written and regulated negotiated or tendered contract with ministerial or default three-year ceiling. -/
def transportContractFormalities (c : Context) (negotiatedOrPublicTender written compliesWithRegulations : Prop) (termSchoolYears : Nat) (ministerSetLimit : Option Nat) : Prop :=
  c.sectionApplies "333" ∧
    (negotiatedOrPublicTender ∧ written ∧ compliesWithRegulations ∧ termSchoolYears ≤ ministerSetLimit.getD 3)

/-- Section 334. Minister-authorized non-pupil use up to available seats. -/
def nonPupilUseOfTransport (c : Context) (seatsAvailable : Nat) (additionalUsers : Nat) (ministerAuthorized : Prop) : Prop :=
  c.sectionApplies "334" ∧
    (ministerAuthorized ∧ additionalUsers ≤ seatsAvailable)

/-- Section 335. Board may pay pupil directly toward costs regardless of contract. -/
def transportCostPaymentToPupils (c : Context) (paymentToPupil coversAllOrPartTransportation : Prop) : Prop :=
  c.sectionApplies "335" ∧
    (paymentToPupil ∧ coversAllOrPartTransportation)

/-- Section 336. Transportation subsidy based on budgetary rules with consultation and approval. -/
def transportSubsidyBasis (c : Context) (providesPupilTransportation amountUnderTransportationRules consultedEducationMinister treasuryBoardApproved : Prop) : Prop :=
  c.sectionApplies "336" ∧
    (providesPupilTransportation ∧ amountUnderTransportationRules ∧ consultedEducationMinister ∧ treasuryBoardApproved)

/-- Section 337. Grounds for withholding or reducing transport subsidy. -/
def transportSubsidyAdjustment (c : Context) (refusedLegalCompliance serviceUnprovided subsidyConditionsUnmet : Prop) : Prop :=
  c.sectionApplies "337" ∧
    (refusedLegalCompliance ∨ serviceUnprovided ∨ subsidyConditionsUnmet)

/-- Section 338. Joint request by at least two boards and creation of nonprofit shared-services company. -/
def sharedServicesCompanyEstablishment (c : Context) (requestingSchoolBoards : Nat) (ministerRecommended greatSealLettersPatent nonprofitTechnicalSupportPurpose : Prop) : Prop :=
  c.sectionApplies "338" ∧
    (2 ≤ requestingSchoolBoards ∧ ministerRecommended ∧ greatSealLettersPatent ∧ nonprofitTechnicalSupportPurpose)

/-- Section 339. Application and by-law content for membership, financing and dissolution. -/
def sharedServicesApplicationContents (c : Context) (objectsAndOperations describedBylawsAttached openMembership expenseApportionment dissolutionPropertyDistribution : Prop) : Prop :=
  c.sectionApplies "339" ∧
    (objectsAndOperations ∧ describedBylawsAttached ∧ openMembership ∧ expenseApportionment ∧ dissolutionPropertyDistribution)

/-- Section 340. Required patent particulars. -/
def sharedServicesPatentContents (c : Context) (name administrators headOffice objects : Prop) : Prop :=
  c.sectionApplies "340" ∧
    (name ∧ administrators ∧ headOffice ∧ objects)

/-- Section 341. Member board majority request and recommendation before amendment or cancellation. -/
def amendOrCancelCompanyPatent (c : Context) (requestingBoards members : Nat) (ministerRecommended : Prop) : Prop :=
  c.sectionApplies "341" ∧
    (requestingBoards ≤ members ∧ members < 2 * requestingBoards ∧ ministerRecommended)

/-- Section 342. Gazette publication upon issuance or cancellation. -/
def patentNoticePublication (c : Context) (issueOrCancellationOfOriginalOrSupplementaryPatent gazetteNotice : Prop) : Prop :=
  c.sectionApplies "342" ∧
    (issueOrCancellationOfOriginalOrSupplementaryPatent → gazetteNotice)

/-- Section 343. Legal person powers confined to patent objects. -/
def sharedServicesCompanyAuthority (c : Context) (companyEstablished actNecessaryForPatentObjects : Prop) : Prop :=
  c.sectionApplies "343" ∧
    (companyEstablished ∧ actNecessaryForPatentObjects)

/-- Section 344. Discretionary allocation of resources to covered company. -/
def supportCompanyFunding (c : Context) (establishedUnder338 ministerConditionsMet : Prop) : Prop :=
  c.sectionApplies "344" ∧
    (establishedUnder338 ∧ ministerConditionsMet)

/-- Section 345. Standardized assessment by multiplying roll value by statutory factor. -/
def standardizedAssessmentFormula (c : Context) (assessment rollFactor standardizedAssessment : Rat) : Prop :=
  c.sectionApplies "345" ∧
    (standardizedAssessment = assessment * rollFactor)

/-- Section 346. Tax authority for unfunded current expense and treatment of owner election. -/
def nonMontrealSchoolTaxScope (c : Context) (offIslandBoard uncoveredCurrentExpenses taxableInTerritory electedOtherBoardWithJurisdiction : Prop) : Prop :=
  c.sectionApplies "346" ∧
    (offIslandBoard ∧ uncoveredCurrentExpenses ∧ taxableInTerritory ∧ ¬ electedOtherBoardWithJurisdiction)

/-- Section 347. Proportionate levy by pupil counts on prior September 30. -/
def apportionedTaxAssessment (c : Context) (qualifyingOwner standardizedAssessmentPupilProportion usedSept30PriorYear jointDetermination : Prop) : Prop :=
  c.sectionApplies "347" ∧
    (qualifyingOwner ∧ standardizedAssessmentPupilProportion ∧ usedSept30PriorYear ∧ jointDetermination)

/-- Section 348. Elector approval above six-percent expense or 25-cents-per-100-dollar rate threshold. -/
def electorApprovalSchoolTaxTrigger (c : Context) (expenses netQualifyingSubsidies rateNumerator rateDenominator : Nat) : Prop :=
  c.sectionApplies "348" ∧
    (0 < rateDenominator ∧ (6 * netQualifyingSubsidies < 100 * expenses ∨ rateDenominator < 400 * rateNumerator))

/-- Section 349. Tax base equals municipal standardized assessment of taxable immovables. -/
def schoolTaxBase (c : Context) (municipalStandardizedAssessmentOfTaxableImmovables : Prop) : Prop :=
  c.sectionApplies "349" ∧
    (municipalStandardizedAssessmentOfTaxableImmovables)

/-- Section 350. True copy of relevant roll within fifteen days of covered request. -/
def standardizedRollDelivery (c : Context) (coveredBoardWrittenRequest trueCopyOfCorrespondingRollSent : Prop) (daysAfterRequest : Nat) : Prop :=
  c.sectionApplies "350" ∧
    (coveredBoardWrittenRequest → trueCopyOfCorrespondingRollSent ∧ daysAfterRequest ≤ 15)

/-- Section 351. Rate after budget by elected commissioners and replacement budget if unbalanced. -/
def taxRateAndBudgetSequence (c : Context) (commissionersElectedUniversally rateFixedAfterBudget balanceFails newBudgetAdopted : Prop) : Prop :=
  c.sectionApplies "351" ∧
    (commissionersElectedUniversally ∧ rateFixedAfterBudget ∧ (balanceFails → newBudgetAdopted))

/-- Section 352. Uniform board tax rate across taxable immovables. -/
def uniformSchoolTaxRate (c : Context) (sameRateOnAllTaxableImmovables : Prop) : Prop :=
  c.sectionApplies "352" ∧
    (sameRateOnAllTaxableImmovables)

/-- Section 353. School tax payable by owner. -/
def schoolTaxOwnerObligation (c : Context) (taxableImmovable owner : Prop) : Prop :=
  c.sectionApplies "353" ∧
    (taxableImmovable ∧ owner)

/-- Section 354. Director general prepares collection roll after levy. -/
def taxCollectionRollPreparation (c : Context) (taxLevied directorGeneralPreparedRoll : Prop) : Prop :=
  c.sectionApplies "354" ∧
    (taxLevied → directorGeneralPreparedRoll)

/-- Section 355. School collection roll prepared from then-current municipal roll. -/
def collectionRollMunicipalBasis (c : Context) (usesMunicipalAssessmentRollInForceWhenPrepared : Prop) : Prop :=
  c.sectionApplies "355" ∧
    (usesMunicipalAssessmentRollInForceWhenPrepared)

/-- Section 356. Review notice for fifteen days and approval meeting within ten days afterward. -/
def collectionRollNotice (c : Context) (rollDeposited placeAndReviewPeriodStated approvalMeetingDateStated : Prop) (reviewDays daysFromReviewEndToMeeting : Nat) : Prop :=
  c.sectionApplies "356" ∧
    (rollDeposited ∧ placeAndReviewPeriodStated ∧ approvalMeetingDateStated ∧ reviewDays = 15 ∧ 0 < daysFromReviewEndToMeeting ∧ daysFromReviewEndToMeeting ≤ 10)

/-- Section 357. Written or oral complaint about collection roll excluding municipal data. -/
def collectionRollAmendmentRequest (c : Context) (owner writtenByDayOfApproval oralAtMeeting concernsMunicipalRollData : Prop) : Prop :=
  c.sectionApplies "357" ∧
    (owner ∧ (writtenByDayOfApproval ∨ oralAtMeeting) ∧ ¬ concernsMunicipalRollData)

/-- Section 358. Trustees examine roll on appointed date. -/
def trusteesReviewCollectionRoll (c : Context) (appointedDate examinedRoll : Prop) : Prop :=
  c.sectionApplies "358" ∧
    (appointedDate → examinedRoll)

/-- Section 359. Council records all complaints and hears interested persons. -/
def commissionersHearRollComplaints (c : Context) (allComplaintsNoted interestedPersonsHeard : Prop) : Prop :=
  c.sectionApplies "359" ∧
    (allComplaintsNoted ∧ interestedPersonsHeard)

/-- Section 360. Recording and initialing roll amendments. -/
def collectionRollAmendmentRecord (c : Context) (enteredOnRollOrAttachment directorGeneralInitialled : Prop) : Prop :=
  c.sectionApplies "360" ∧
    (enteredOnRollOrAttachment ∧ directorGeneralInitialled)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions301To360
