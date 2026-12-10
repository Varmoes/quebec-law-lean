namespace QuebecLaw.SustainableForestDevelopment.Provisions208To276

/-- A-18.1, s. 190. -/
def forestFireActivityRequiresPermit
    (coveredForestFireActivity withinStatutoryPermitSeason : Prop) (regulatoryException : Bool) : Prop :=
  coveredForestFireActivity ∧ withinStatutoryPermitSeason ∧ regulatoryException = false

/-- A-18.1, s. 191. -/
def transportCanadaForestRailRulesBinding
    (railwayOperatingInForest : Prop) (provincialRegulatoryRulesDisplace : Bool) : Prop :=
  railwayOperatingInForest ∧ provincialRegulatoryRulesDisplace = false

/-- A-18.1, s. 192. -/
def forestWorkPriorProtectionPlanGate
    (coveredWorkOutsideMinisterialPlan organizationConsidersPlanExpedient : Prop) : Prop :=
  coveredWorkOutsideMinisterialPlan ∧ organizationConsidersPlanExpedient

/-- A-18.1, s. 193. -/
def approvedForestProtectionInstructionsBinding
    (coveredTreatment designatedOrganizationInstructionApprovedByMinister : Prop) : Prop :=
  coveredTreatment ∧ designatedOrganizationInstructionApprovedByMinister

/-- A-18.1, s. 194. -/
def forestProtectionExpensesChargedToOperator
    (fireDuringCoveredOperationOrWork : Prop) (operatorProvedNoRelevantFault : Bool) : Prop :=
  fireDuringCoveredOperationOrWork ∧ operatorProvedNoRelevantFault = false

/-- A-18.1, s. 195. -/
def governmentMayProvideFirePermitExceptions
    (regulationAddressesPermitExceptionsOrNonIssuance : Prop) : Prop :=
  regulationAddressesPermitExceptionsOrNonIssuance

/-- A-18.1, s. 196. -/
def forestProtectionOrganizationCertificationGate
    (nonProfitOrganization ministerDefinedMandateArea : Prop) : Prop :=
  nonProfitOrganization ∧ ministerDefinedMandateArea

/-- A-18.1, s. 196.1. -/
def forestProtectionBylawCoreContents (membershipDuesRules ethicsAndConductRules : Prop) : Prop :=
  membershipDuesRules ∧ ethicsAndConductRules

/-- A-18.1, s. 197. -/
def frameworkPlanApprovalSubmissionDuty
    (forestProtectionOrganizationPreparedPlanOrUpdate : Prop) : Prop :=
  forestProtectionOrganizationPreparedPlanOrUpdate

/-- A-18.1, s. 198. -/
def forestProtectionMembershipRequired
    (coveredTimberGuaranteeHolder coveredTimberPermitHolder coveredLocalForestManagerOrDelegatee : Prop) : Prop :=
  coveredTimberGuaranteeHolder ∨ coveredTimberPermitHolder ∨ coveredLocalForestManagerOrDelegatee

/-- A-18.1, s. 199. -/
def ministerMustRequestActionPlan (coveredStateForestRisk : Prop) : Prop :=
  coveredStateForestRisk

/-- A-18.1, s. 200. -/
def organizationBearsProtectedAreaActionPlanCosts
    (costIncurredForCoveredActionPlanInProtectionArea : Prop) : Prop :=
  costIncurredForCoveredActionPlanInProtectionArea

/-- A-18.1, s. 201. -/
def ministerRequiresPrivateForestActionPlan
    (ministerFindsThreatToNeighbouringStateForest possibleMajorEconomicLosses : Prop) : Prop :=
  ministerFindsThreatToNeighbouringStateForest ∧ possibleMajorEconomicLosses

/-- A-18.1, s. 202. -/
def forestActionExpensesUseParliamentaryAppropriations
    (qualifyingSectionTwoHundredOrTwoHundredOneExpense : Prop) : Prop :=
  qualifyingSectionTwoHundredOrTwoHundredOneExpense

/-- A-18.1, s. 202.1. -/
def forestProtectionOrganizationAnnualAudit (externalAuditOfBooksAndAccounts : Prop) : Prop :=
  externalAuditOfBooksAndAccounts

/-- A-18.1, s. 202.2. -/
def fourMonthReportingDeadline (monthsAfterFiscalYearEnd : Nat) : Prop :=
  monthsAfterFiscalYearEnd ≤ 4

/-- A-18.1, s. 202.3. -/
def budgetEstimatesDueBeforeFiscalYearBegins (sentBeforeNextFiscalYearBegins : Prop) : Prop :=
  sentBeforeNextFiscalYearBegins

/-- A-18.1, s. 202.4. -/
def forestProtectionActivitiesInformationDuty (informationAboutOrganizationActivities : Prop) : Prop :=
  informationAboutOrganizationActivities

/-- A-18.1, s. 203. -/
def nonOrnamentalSeedlingOversightScope
    (nonOrnamentalSeedlings producedSoldOrTransported : Prop) : Prop :=
  nonOrnamentalSeedlings ∧ producedSoldOrTransported

/-- A-18.1, s. 204. -/
def ministerDesignatesSeedlingInspectors (ministerDesignated : Prop) : Prop :=
  ministerDesignated

/-- A-18.1, s. 205. -/
def seedlingInspectorCertificateProductionDue
    (inspectorActingInOffice certificateRequested : Prop) : Prop :=
  inspectorActingInOffice ∧ certificateRequested

/-- A-18.1, s. 206. -/
def seedlingPossessorNotificationDuty
    (possessesCoveredSeedling statutoryConditionRequiresNotice : Prop) : Prop :=
  possessesCoveredSeedling ∧ statutoryConditionRequiresNotice

/-- A-18.1, s. 207. -/
def seedlingProducerAnnualInventoryDuty (nonOrnamentalSeedlingProducer : Prop) : Prop :=
  nonOrnamentalSeedlingProducer

/-- A-18.1, s. 208. -/
def goodFaithInspectorProsecutionBar (inspectorActedInOfficialFunctions goodFaith : Prop) : Prop :=
  inspectorActedInOfficialFunctions ∧ goodFaith

/-- A-18.1, s. 209. -/
def producerBearsRequiredInterventionExpenses
    (expensesForRequiredStatutoryIntervention : Prop) : Prop :=
  expensesForRequiredStatutoryIntervention

/-- A-18.1, s. 210. -/
def governmentMayRegulateForestProtectionReimbursement
    (regulationOnStatutoryExpenseReimbursement : Prop) : Prop :=
  regulationOnStatutoryExpenseReimbursement

/-- A-18.1, s. 211. -/
def stateLandTimberSeizureGate
    (enforcementOfficial stateLandInspectionOrVerification reasonableStatutoryGrounds : Prop) : Prop :=
  enforcementOfficial ∧ stateLandInspectionOrVerification ∧ reasonableStatutoryGrounds

/-- A-18.1, s. 212. -/
def timberSeizureMinutesRequired (publicServantSeizedTimber : Prop) : Prop :=
  publicServantSeizedTimber

/-- A-18.1, s. 213. -/
def timberSeizureDuplicateDeliveryDue (eligibleRecipientAvailable : Prop) : Prop :=
  eligibleRecipientAvailable

/-- A-18.1, s. 214. -/
def timberClerkCustodyTrigger (seizedTimberIntroducedAsEvidence : Prop) : Prop :=
  seizedTimberIntroducedAsEvidence

/-- A-18.1, s. 215. -/
def judicialSaleDeterioratingTimberGate
    (rapidDeteriorationOrDepreciation publicServantApplied judgeAuthorized : Prop) (clearDaysNotice : Nat) : Prop :=
  rapidDeteriorationOrDepreciation ∧ publicServantApplied ∧ judgeAuthorized ∧ 1 ≤ clearDaysNotice

/-- A-18.1, s. 216. -/
def timberOrdinaryRetentionWindow (daysFromSeizure : Nat) : Prop :=
  daysFromSeizure ≤ 120

/-- A-18.1, s. 217. -/
def judicialReleaseOfSeizedTimberGate
    (claimantApplied judgeConvincedOfEntitlement justiceNotHindered : Prop) (clearDaysNotice : Nat) : Prop :=
  claimantApplied ∧ judgeConvincedOfEntitlement ∧ justiceNotHindered ∧ 5 ≤ clearDaysNotice

/-- A-18.1, s. 218. -/
def seizedTimberMustBeReleased
    (officialFindsNoOffence notifiedNoProceedingsOrEvidence retentionExpired releaseOrderEnforceable : Prop) : Prop :=
  officialFindsNoOffence ∨ notifiedNoProceedingsOrEvidence ∨ retentionExpired ∨ releaseOrderEnforceable

/-- A-18.1, s. 219. -/
def competentJudgeForSeizedTimber (canIssueSearchWarrantInSeizureDistrict : Prop) : Prop :=
  canIssueSearchWarrantInSeizureDistrict

/-- A-18.1, s. 220. -/
def unclaimedSeizedTimberTurnedOverToRevenueMinister
    (ownerOrPossessorUnknownOrCannotBeFound : Prop) : Prop :=
  ownerOrPossessorUnknownOrCannotBeFound

/-- A-18.1, s. 221. -/
def penalSearchProcedureAppliesToTimberSeizure (searchToSeizeTimber : Prop) : Prop :=
  searchToSeizeTimber

/-- A-18.1, s. 222. -/
def writtenSeizureReportMustBeFiledPromptly
    (publicServantSeizureDuringInspectionVerificationOrSearch : Prop) : Prop :=
  publicServantSeizureDuringInspectionVerificationOrSearch

/-- A-18.1, s. 223. -/
def illegallyCutSeizedTimberConfiscationGate
    (timberCutInViolation seizedUnderTitle guiltyPleaOrFinding : Prop) : Prop :=
  timberCutInViolation ∧ seizedUnderTitle ∧ guiltyPleaOrFinding

/-- A-18.1, s. 224. -/
def ministerMustPrepareFiveYearReview (ministerResponsible : Prop) : Prop :=
  ministerResponsible

/-- A-18.1, s. 225. -/
def reviewInformationProvisionDuty
    (personOrBodyStatutorilyListed ministerConsidersNeededForReview : Prop) : Prop :=
  personOrBodyStatutorilyListed ∧ ministerConsidersNeededForReview

/-- A-18.1, s. 226. -/
def courtMayOrderRestorationForProtectedAreaDamage
    (damageToProtectedRefugeForestEcosystemOrWetland personResponsible : Prop) : Prop :=
  damageToProtectedRefugeForestEcosystemOrWetland ∧ personResponsible

/-- A-18.1, s. 227. -/
def unauthorizedStateLandTreeFinePerTree (amountDollars : Nat) : Prop :=
  5 ≤ amountDollars ∧ amountDollars ≤ 450

/-- A-18.1, s. 228. -/
def outOfZoneLoggingFinePerHectareUnit (amountDollars : Nat) : Prop :=
  4000 ≤ amountDollars ∧ amountDollars ≤ 50000

/-- A-18.1, s. 229. -/
def excessOrUnauthorizedSpeciesFinePerCubicMetre (amountDollars : Nat) : Prop :=
  40 ≤ amountDollars ∧ amountDollars ≤ 200

/-- A-18.1, s. 230. -/
def divertedTimberDestinationOffenceScope
    (holderOfCoveredPermitOrGuarantee shippedOrAllowedNonSpecifiedDestination : Prop) (otherwiseAuthorized : Bool) : Prop :=
  holderOfCoveredPermitOrGuarantee ∧
    shippedOrAllowedNonSpecifiedDestination ∧ otherwiseAuthorized = false

/-- A-18.1, s. 231. -/
def residualForestConditionFineRange (amountDollars : Nat) : Prop :=
  200 ≤ amountDollars ∧ amountDollars ≤ 10000

/-- A-18.1, s. 232. -/
def section39TreeFinePerTree (amountDollars : Nat) : Prop :=
  10 ≤ amountDollars ∧ amountDollars ≤ 450

/-- A-18.1, s. 233. -/
def section233FineWithinRange (amountDollars : Nat) : Prop :=
  500 ≤ amountDollars ∧ amountDollars ≤ 10000

/-- A-18.1, s. 234. -/
def annualReportOffenceFineMinimum (amountDollars : Nat) : Prop :=
  1000 ≤ amountDollars

/-- A-18.1, s. 235. -/
def ministerialOrderNoncomplianceFineRange (amountDollars : Nat) : Prop :=
  500 ≤ amountDollars ∧ amountDollars ≤ 5000

/-- A-18.1, s. 236. -/
def section75ParagraphThreeOffenceFine (amountDollars : Nat) : Prop :=
  amountDollars = 500

/-- A-18.1, s. 237. -/
def unauthorizedExportFineRange
    (naturalPerson subsequentOffence : Bool) (amountDollars : Nat) : Prop :=
  if subsequentOffence then (if naturalPerson then 12150 ≤ amountDollars ∧
    amountDollars ≤ 60700 else 36425 ≤ amountDollars ∧ amountDollars ≤ 182100) else (if naturalPerson then 2450 ≤ amountDollars ∧ amountDollars ≤ 6075 else 7300 ≤ amountDollars ∧ amountDollars ≤ 18225)

/-- A-18.1, s. 238. -/
def section238FineWithinRange (amountDollars : Nat) : Prop :=
  200 ≤ amountDollars ∧ amountDollars ≤ 1000

/-- A-18.1, s. 239. -/
def section239FineWithinRange (amountDollars : Nat) : Prop :=
  500 ≤ amountDollars ∧ amountDollars ≤ 50000

end QuebecLaw.SustainableForestDevelopment.Provisions208To276
