/-! Partial models for I-14 archive positions 351–400. -/

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions351To400

/-- Section 308. Interest belongs to provider absent breach and pledged funds protected while pledge continues. -/
def pledgeInterestBelongsToSecurityProvider (applies : Prop) (moneyOrBondsPledged securityViolated : Prop) : Prop :=
  applies ∧ (moneyOrBondsPledged ∧ ¬ securityViolated)

/-- Section 308. Interest belongs to provider absent breach and pledged funds protected while pledge continues. -/
def pledgedAssetsProtectedAgainstSeizure (applies : Prop) (moneyOrBondsPledged securityContinues : Prop) : Prop :=
  applies ∧ (moneyOrBondsPledged ∧ securityContinues)

/-- Section 309. Insurance security beneficiary, statutory authorization and acceptance. -/
def insuranceSecurityMeetsConditions (applies : Prop) (boardBeneficiary insurerAuthorized acceptedByBoardResolution : Prop) : Prop :=
  applies ∧ (boardBeneficiary ∧ insurerAuthorized ∧ acceptedByBoardResolution)

/-- Section 310. School municipality pays insurance policy premiums. -/
def municipalityBearsPremium (applies : Prop) (policyUsedAsSecurity : Prop) : Prop :=
  applies ∧ (policyUsedAsSecurity)

/-- Section 311. Prompt transmission and resolution particulars. -/
def insuranceSecurityTransmittalMet (applies : Prop) (policyAndResolutionSentPromptly resolutionIncludesPolicyData minutesHeadingIncluded : Prop) : Prop :=
  applies ∧ (policyAndResolutionSentPromptly ∧ resolutionIncludesPolicyData ∧ minutesHeadingIncluded)

/-- Section 312. Annual August 31 deadline for replacement or renewal receipt. -/
def insuranceRenewalTransmittalMet (applies : Prop) (sentToMinister newPolicyOrRenewalReceipt onOrBeforeAugust31 : Prop) : Prop :=
  applies ∧ (sentToMinister ∧ newPolicyOrRenewalReceipt ∧ onOrBeforeAugust31)

/-- Section 313. Thirty-day condition, continued employment and $10–$20 daily fine. -/
def boardDailyFineAvailable (applies : Prop) (writtenMinisterNotice specifiedDefaultContinues employeeRetained : Prop) (daysFromReceipt amount : Nat) : Prop :=
  applies ∧ (writtenMinisterNotice ∧ specifiedDefaultContinues ∧ employeeRetained ∧ 30 ≤ daysFromReceipt ∧ 10 ≤ amount ∧ amount ≤ 20)

/-- Section 314. Presumption gated by acceptance or duplicate pledge receipt. -/
def securityCompliancePresumptionAvailable (applies : Prop) (ministerAcceptedInsuranceOrReceipt pledgedSecurity financeMinisterTransmittedDuplicateReceipt : Prop) : Prop :=
  applies ∧ (ministerAcceptedInsuranceOrReceipt ∨ (pledgedSecurity ∧ financeMinisterTransmittedDuplicateReceipt))

/-- Section 316. Same-board membership barred until full discharge. -/
def suretyBoardMembershipBarred (applies : Prop) (suretyForCurrentOrFormerSecretaryTreasurer sameBoard dischargedFromAllBondObligations : Prop) : Prop :=
  applies ∧ (suretyForCurrentOrFormerSecretaryTreasurer ∧ sameBoard ∧ ¬ dischargedFromAllBondObligations)

/-- Section 317. All duties under this Act form part of remunerated office. -/
def secretaryTreasurerDutiesRequired (applies : Prop) (officeHolder statutoryDuties : Prop) : Prop :=
  applies ∧ (officeHolder ∧ statutoryDuties)

/-- Section 318. Legal grounds for divesting custody of board archives. -/
def archiveCustodyMayBeRelinquished (applies : Prop) (boardPermission competentCourtOrder ministerOrder : Prop) : Prop :=
  applies ∧ (boardPermission ∨ competentCourtOrder ∨ ministerOrder)

/-- Section 319. Attendance and recording under section 182. -/
def meetingRecordDutyMet (applies : Prop) (attendsEveryMeeting recordsProceedingsInDesignatedBook section182Met : Prop) : Prop :=
  applies ∧ (attendsEveryMeeting ∧ recordsProceedingsInDesignatedBook ∧ section182Met)

/-- Section 320. Authenticity of certified copy or extract. -/
def certifiedCopyAuthentic (applies : Prop) (fromCoveredDocument certifiedBySecretaryTreasurer : Prop) : Prop :=
  applies ∧ (fromCoveredDocument ∧ certifiedBySecretaryTreasurer)

/-- Section 321. Deposits to board credit, or depositary fallback absent eligible local institution. -/
def schoolFundsDepositRouteMet (applies : Prop) (eligibleLocalInstitutionExists depositedToBoardCredit heldAsDepositary boardOrdersOtherwise : Prop) : Prop :=
  applies ∧ ((eligibleLocalInstitutionExists ∧ depositedToBoardCredit) ∨ (¬ eligibleLocalInstitutionExists ∧ (heldAsDepositary ∨ boardOrdersOtherwise)))

/-- Section 322. Ordinary resolution or chair approval up to $50. -/
def ordinarySchoolPaymentAuthorized (applies : Prop) (boardResolution chairAuthorization : Prop) (dollars : Nat) : Prop :=
  applies ∧ (boardResolution ∨ (chairAuthorization ∧ dollars ≤ 50))

/-- Section 323. Statutory payment route without ordinary authorization. -/
def exceptionalSchoolPaymentAuthorized (applies : Prop) (noBoardOrChairAuthorization eligibleStatutoryDraftOrderOrDemand requiredUseSpecifiedForDraftOrOrder : Prop) : Prop :=
  applies ∧ (noBoardOrChairAuthorization ∧ eligibleStatutoryDraftOrderOrDemand ∧ requiredUseSpecifiedForDraftOrOrder)

/-- Section 324. Two prohibited actions and $20 per infraction. -/
def secretaryTreasurerPaymentInfraction (applies : Prop) (dischargeWithoutReceipt loansBoardMoney : Prop) : Prop :=
  applies ∧ (dischargeWithoutReceipt ∨ loansBoardMoney)

/-- Section 324. Two prohibited actions and $20 per infraction. -/
def penaltyPerPaymentInfractionDollars : Nat :=
  20

/-- Section 325. Account books' prescribed chronological entries and counterparties. -/
def booksOfAccountCompliant (applies : Prop) (prescribedForm eachReceiptAndExpenditure chronological counterpartiesNamed : Prop) : Prop :=
  applies ∧ (prescribedForm ∧ eachReceiptAndExpenditure ∧ chronological ∧ counterpartiesNamed)

/-- Section 326. Preserve all expenditure vouchers in the board archives. -/
def businessExpenditureVouchersKept (applies : Prop) (allVouchersInBoardArchives : Prop) : Prop :=
  applies ∧ (allVouchersInBoardArchives)

/-- Section 327. Chronological summary repertory. -/
def documentRepertoryCompliant (applies : Prop) (coveredRecordsSummarized chronological : Prop) : Prop :=
  applies ∧ (coveredRecordsSummarized ∧ chronological)

/-- Section 328. Inspection and examination by any person during regular hours. -/
def archivesOpenForInspection (applies : Prop) (coveredRecord regularWorkingHours : Prop) : Prop :=
  applies ∧ (coveredRecord ∧ regularWorkingHours)

/-- Section 329. Duty to issue copies or extracts from covered archives. -/
def archiveCopiesRequired (applies : Prop) (application coveredArchiveDocument : Prop) : Prop :=
  applies ∧ (application ∧ coveredArchiveDocument)

/-- Section 330. Auditor appointment qualification and oath. -/
def annualAuditorAppointmentMet (applies : Prop) (appointedAnnually accountantOrderMember oathBeforeEnteringOffice : Prop) : Prop :=
  applies ∧ (appointedAnnually ∧ accountantOrderMember ∧ oathBeforeEnteringOffice)

/-- Section 331. Report submitted to commissioners at first publicly called meeting after receipt. -/
def auditorReportPresentationCompliant (applies : Prop) (completedAudit reportReceived firstFollowingMeeting calledByPublicNotice : Prop) : Prop :=
  applies ∧ (completedAudit ∧ reportReceived ∧ firstFollowingMeeting ∧ calledByPublicNotice)

/-- Section 332. One week before the day preceding designated meeting. -/
def auditSummaryNoticeTimely (applies : Prop) (publishedAsPrescribed : Prop) (daysBeforeDayPrecedingMeeting : Nat) : Prop :=
  applies ∧ (publishedAsPrescribed ∧ 7 ≤ daysBeforeDayPrecedingMeeting)

/-- Section 333. Special audit triggers. -/
def specialAuditRequired (applies : Prop) (commissionersDeemNecessary writtenRatepayerApplication secretaryTreasurerApplied : Prop) (ratepayers : Nat) : Prop :=
  applies ∧ (commissionersDeemNecessary ∨ secretaryTreasurerApplied ∨ (writtenRatepayerApplication ∧ 5 ≤ ratepayers))

/-- Section 334. Five-day notice to attend and provide explanations and records. -/
def auditAppearanceNoticeTimely (applies : Prop) (validSpecialNoticeOrBailiffService requestsAttendanceAndProduction : Prop) (daysBeforeAudit : Nat) : Prop :=
  applies ∧ (validSpecialNoticeOrBailiffService ∧ requestsAttendanceAndProduction ∧ 5 ≤ daysBeforeAudit)

/-- Section 335. Auditor retains full responsibility for delegated work. -/
def delegatedAuditResponsibilityPreserved (applies : Prop) (auditorEntrustsWorkToEmployees : Prop) : Prop :=
  applies ∧ (auditorEntrustsWorkToEmployees)

/-- Section 336. Audit and report continue despite noncompliance. -/
def auditContinuesDespiteDefault (applies : Prop) (section334OrderServed refusesOrNeglectsCompliance : Prop) : Prop :=
  applies ∧ (section334OrderServed ∧ refusesOrNeglectsCompliance)

/-- Section 337. Fifteen-day shortfall payment after service. -/
def accountShortfallPaidTimely (applies : Prop) (shortfallEstablished amountPaid : Prop) (daysAfterService : Nat) : Prop :=
  applies ∧ (shortfallEstablished ∧ amountPaid ∧ daysAfterService ≤ 15)

/-- Section 338. Five-year prescription from origin. -/
def administrationClaimPrescriptionReached (applies : Prop) (claimArisesFromAdministration : Prop) (yearsFromOrigin : Nat) : Prop :=
  applies ∧ (claimArisesFromAdministration ∧ 5 ≤ yearsFromOrigin)

/-- Section 339. Budget content categories and submission deadline. -/
def submissionOfNextYearBudgetCompliant (applies : Prop) (operatingInvestmentAndDebtBudget preparedAndSubmittedByMinisterDeadline : Prop) : Prop :=
  applies ∧ (operatingInvestmentAndDebtBudget ∧ preparedAndSubmittedByMinisterDeadline)

/-- Section 339.1. Balance and approval requirements subject to §§339.2 and 339.6. -/
def ordinaryBudgetBalanceMet (applies : Prop) (expenditures allocatedResources ownRevenue : Nat) : Prop :=
  applies ∧ (expenditures = allocatedResources + ownRevenue)

/-- Section 339.1. Balance and approval requirements subject to §§339.2 and 339.6. -/
def budgetApprovalGateMet (applies : Prop) (ministerApproved exemptFromApproval : Prop) : Prop :=
  applies ∧ (ministerApproved ∨ exemptFromApproval)

/-- Section 339.2. Historical exemption for specified boards. -/
def budgetDoesNotRequireMinisterApproval (applies : Prop) (confessionalOrDissentientBoard : Prop) : Prop :=
  applies ∧ (confessionalOrDissentientBoard)

/-- Section 339.3. Permissive treatment of prior surplus. -/
def priorSurplusMayBeBudgetRevenue (applies : Prop) (surplusOfPreviousSchoolYear : Prop) : Prop :=
  applies ∧ (surplusOfPreviousSchoolYear)

/-- Section 339.4. Mandatory treatment of prior deficit. -/
def priorDeficitMustBeBudgetExpense (applies : Prop) (deficitOfPreviousYear : Prop) : Prop :=
  applies ∧ (deficitOfPreviousYear)

/-- Section 339.5. Minister may authorize prior or unbudgeted expenditures. -/
def extraBudgetExpenditureAllowed (applies : Prop) (beforeBudgetApproval outsideBudget ministerAuthorized : Prop) : Prop :=
  applies ∧ ((beforeBudgetApproval ∨ outsideBudget) ∧ ministerAuthorized)

/-- Section 339.6. Minister may authorize otherwise unbalanced budget. -/
def unbalancedBudgetPermissionMet (applies : Prop) (ministerAuthorizes imposedConditionsAndProcedureMet : Prop) : Prop :=
  applies ∧ (ministerAuthorizes ∧ imposedConditionsAndProcedureMet)

/-- Section 340. Government appointment under F-3.1.1 and incompatibility with board-directed office. -/
def examiningAuditorAppointmentCompliant (applies : Prop) (appointedByGovernment publicServiceActMet boardDirectedOffice : Prop) : Prop :=
  applies ∧ (appointedByGovernment ∧ publicServiceActMet ∧ ¬ boardDirectedOffice)

/-- Section 341. Review of compliance with administration legislation and regulations. -/
def administrativeComplianceReviewRequired (applies : Prop) (examiningAuditor coveredSchoolBoardAdministration : Prop) : Prop :=
  applies ∧ (examiningAuditor ∧ coveredSchoolBoardAdministration)

/-- Section 342. Duty to provide information and constructive accounting suggestions. -/
def examiningAuditorSupportDutiesMet (applies : Prop) (necessaryAdministrationInformationGiven effectiveAccountingSuggestionsMade : Prop) : Prop :=
  applies ∧ (necessaryAdministrationInformationGiven ∧ effectiveAccountingSuggestionsMade)

/-- Section 343. Complete report and first regular sitting for observations. -/
def inspectionReportAndObservationsCompliant (applies : Prop) (completeReportToMinister observationsMade observationsConveyedToBoardAtFirstRegularSitting : Prop) : Prop :=
  applies ∧ (completeReportToMinister ∧ (observationsMade → observationsConveyedToBoardAtFirstRegularSitting))

/-- Section 344. Public-interest inquiry on ministerial requirement. -/
def schoolOfficerInquiryAuthorized (applies : Prop) (ministerFindsPublicInterest schoolBoardOfficer examiningAuditorAssigned : Prop) : Prop :=
  applies ∧ (ministerFindsPublicInterest ∧ schoolBoardOfficer ∧ examiningAuditorAssigned)

/-- Section 345. Production for inspection. -/
def schoolBoardProductionAuthority (applies : Prop) (examiningAuditor boardRecordHeldByPerson neededForInspection : Prop) : Prop :=
  applies ∧ (examiningAuditor ∧ boardRecordHeldByPerson ∧ neededForInspection)

/-- Section 346. Deputy and associate deputy hold powers by office. -/
def examiningAuditorPowersExOfficio (applies : Prop) (educationDeputyOrAssociateDeputy : Prop) : Prop :=
  applies ∧ (educationDeputyOrAssociateDeputy)

/-- Section 347. Municipal valuation forms school assessment base. -/
def municipalValuationBasisForSchoolAssessments (applies : Prop) (valuationOrderedByMunicipalAuthorities : Prop) : Prop :=
  applies ∧ (valuationOrderedByMunicipalAuthorities)

/-- Section 348. Fifteen-day certified copy duty upon qualifying request. -/
def certifiedValuationRollCopyTimely (applies : Prop) (municipalRoll qualifyingOverlappingBoardWrittenRequest suppliedCertifiedCopyOrPart : Prop) (daysAfterRequest : Nat) : Prop :=
  applies ∧ (municipalRoll ∧ qualifyingOverlappingBoardWrittenRequest ∧ suppliedCertifiedCopyOrPart ∧ daysAfterRequest ≤ 15)

/-- Section 349. Only relevant portion needed when roll extends farther. -/
def partialRollCopySufficient (applies : Prop) (rollCoversMoreThanSchoolMunicipality suppliedSchoolMunicipalityPart : Prop) : Prop :=
  applies ∧ (rollCoversMoreThanSchoolMunicipality ∧ suppliedSchoolMunicipalityPart)

/-- Section 350. Fifteen-day notice to every affected board secretary-treasurer. -/
def valuationChangeNoticeTimely (applies : Prop) (valuationChanged notifiedEachAffectedSecretaryTreasurer : Prop) (daysAfterChange : Nat) : Prop :=
  applies ∧ (valuationChanged ∧ notifiedEachAffectedSecretaryTreasurer ∧ daysAfterChange ≤ 15)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions351To400
