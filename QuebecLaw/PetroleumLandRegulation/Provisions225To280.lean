import Std.Internal.Rat

namespace QuebecLaw.PetroleumLandRegulation.Provisions225To280

open Std.Internal (Rat)

/-- The applicable historical edition and any saving are verified for the case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 223. Continued compliance with the approved protective-barrier requirement through end of work. -/
def protectiveBarrierDutyMet (c : Context) (authorizationHolder
    protectiveBarrierRequirementMetUntilWorkEnds : Prop) : Prop :=
  c.sectionApplies "223" ∧ authorizationHolder ∧ protectiveBarrierRequirementMetUntilWorkEnds

/-- Section 224. Daily verification and required suspension through repair of defects. -/
def dailyPreventionSystemDutyMet (c : Context) (authorizationHolder dailyVerificationCompleted
    defectiveComponent workSuspendedUntilRepair : Prop) : Prop :=
  c.sectionApplies "224" ∧ authorizationHolder ∧ dailyVerificationCompleted ∧ (defectiveComponent
    → workSuspendedUntilRepair)

/-- Section 225. Regular inspection and register retention through permanent closure. -/
def pressureControlInspectionDutyMet (c : Context) (authorizationHolder regularInspections
    registerMaintainedThroughPermanentClosure : Prop) : Prop :=
  c.sectionApplies "225" ∧ authorizationHolder ∧ regularInspections ∧
    registerMaintainedThroughPermanentClosure

/-- Section 226. Duty to install monitoring alerts for onsite personnel. -/
def onsiteAlertDutyMet (c : Context) (authorizationHolder approvedAlertInstallationVerified :
    Prop) : Prop :=
  c.sectionApplies "226" ∧ authorizationHolder ∧ approvedAlertInstallationVerified

/-- Section 227. Daily report preparation, required contents and onsite retention. -/
def dailyReconditioningReportReady (c : Context) (authorizationHolder dailyReportComplete
    keptOnSite : Prop) : Prop :=
  c.sectionApplies "227" ∧ authorizationHolder ∧ dailyReportComplete ∧ keptOnSite

/-- Section 228. Weekly reports due Tuesday or next working day when Tuesday is a holiday. -/
def weeklyReconditioningReportsSent (c : Context) (authorizationHolder duringReconditioning
    precedingWeekReportsSentToMinister tuesdayOrFirstWorkingDayAfterHoliday : Prop) : Prop :=
  c.sectionApplies "228" ∧ authorizationHolder ∧ duringReconditioning ∧
    precedingWeekReportsSentToMinister ∧ tuesdayOrFirstWorkingDayAfterHoliday

/-- Section 229. Engineer-signed completion report and Act section 100 deadline. -/
def reconditioningCompletionReportSent (c : Context) (authorizationHolder engineerSigned
    requiredContents sentWithinActSection100Period : Prop) : Prop :=
  c.sectionApplies "229" ∧ authorizationHolder ∧ engineerSigned ∧ requiredContents ∧
    sentWithinActSection100Period

/-- Section 230. Petroleum extraction test approval submission. -/
def extractionTestProgramSubmissionMet (c : Context) (explorationLicenceHolder
    proposesExtractionTest programSubmittedForApproval : Prop) : Prop :=
  c.sectionApplies "230" ∧ explorationLicenceHolder ∧ proposesExtractionTest ∧
    programSubmittedForApproval

/-- Section 231. Professional authentication and prescribed program contents. -/
def extractionTestProgramFormalitiesMet (c : Context) (signedAndSealedByGeologistOrEngineer
    allRequiredContents : Prop) : Prop :=
  c.sectionApplies "231" ∧ signedAndSealedByGeologistOrEngineer ∧ allRequiredContents

/-- Section 232. Approval submission for underground storage trials. -/
def storageTrialSubmissionMet (c : Context) (explorationLicenceHolder proposesStorageTrial
    programSubmittedForApproval : Prop) : Prop :=
  c.sectionApplies "232" ∧ explorationLicenceHolder ∧ proposesStorageTrial ∧
    programSubmittedForApproval

/-- Section 233. Professional authentication and prescribed storage-trial program contents. -/
def storageTrialProgramFormalitiesMet (c : Context) (signedAndSealedByGeologistOrEngineer
    allRequiredContents : Prop) : Prop :=
  c.sectionApplies "233" ∧ signedAndSealedByGeologistOrEngineer ∧ allRequiredContents

/-- Section 234. Seven-day written advance notice. -/
def testInstallationNoticeTimely (c : Context) (coveredExplorationLicenceHolder
    writtenNoticeToMinister : Prop) (daysBeforeExpectedInstallation : Nat) : Prop :=
  c.sectionApplies "234" ∧ coveredExplorationLicenceHolder ∧ writtenNoticeToMinister ∧ 7 ≤
    daysBeforeExpectedInstallation

/-- Section 235. Consecutive-day ceilings of 240 for extraction tests and 365 for storage trials. -/
def testPeriodWithinMaximum (c : Context) (coveredExplorationLicenceHolder : Prop)
    (petroleumExtraction : Bool) (consecutiveDays : Nat) : Prop :=
  c.sectionApplies "235" ∧ coveredExplorationLicenceHolder ∧ consecutiveDays ≤ (if
    petroleumExtraction then 240 else 365)

/-- Section 236. Approved program and authenticated modification, including urgent route. -/
def testProgramModificationFormalitiesMet (c : Context) (approvedProgram
    professionallySignedAndSealed natureAndReasonsIncluded sentBeforeWork urgentForSafetyOrQuality
    sentImmediatelyWithUrgencyJustified : Prop) : Prop :=
  c.sectionApplies "236" ∧ approvedProgram ∧ professionallySignedAndSealed ∧
    natureAndReasonsIncluded ∧ (sentBeforeWork ∨ (urgentForSafetyOrQuality ∧
    sentImmediatelyWithUrgencyJustified))

/-- Section 237. Legal duty to ensure suitable and protected test equipment. -/
def testEquipmentComplianceVerified (c : Context) (coveredExplorationLicenceHolder
    equipmentAdequacyAndProtectionVerified : Prop) : Prop :=
  c.sectionApplies "237" ∧ coveredExplorationLicenceHolder ∧
    equipmentAdequacyAndProtectionVerified

/-- Section 238. Daily test report contents and onsite retention. -/
def dailyTestReportReady (c : Context) (coveredExplorationLicenceHolder completeDailyReport
    keptOnSite : Prop) : Prop :=
  c.sectionApplies "238" ∧ coveredExplorationLicenceHolder ∧ completeDailyReport ∧ keptOnSite

/-- Section 239. Weekly test reports due Tuesday or next working day when Tuesday is a holiday. -/
def weeklyTestReportsSent (c : Context) (coveredExplorationLicenceHolder inTestPeriod
    sentPrecedingWeekReports tuesdayOrFirstWorkingDayAfterHoliday : Prop) : Prop :=
  c.sectionApplies "239" ∧ coveredExplorationLicenceHolder ∧ inTestPeriod ∧
    sentPrecedingWeekReports ∧ tuesdayOrFirstWorkingDayAfterHoliday

/-- Section 240. Professional signature, complete report and 30-day deadline. -/
def finalTestReportTimely (c : Context) (coveredExplorationLicenceHolder
    sentSignedCompleteReportToMinister : Prop) (daysFromTestPeriodEnd : Nat) : Prop :=
  c.sectionApplies "240" ∧ coveredExplorationLicenceHolder ∧ sentSignedCompleteReportToMinister ∧
    daysFromTestPeriodEnd ≤ 30

/-- Section 241. Production tests required for production wells without prior extraction tests. -/
def productionTestRequired (c : Context) (productionLicenceHolder productionWell
    previousExtractionTest : Prop) : Prop :=
  c.sectionApplies "241" ∧ productionLicenceHolder ∧ productionWell ∧ ¬ previousExtractionTest

/-- Section 242. Required measurements before and after production tests. -/
def productionPressureMeasurementDutyMet (c : Context) (productionLicenceHolder
    verifiedMeasurementsBeforeAndAfterTest : Prop) : Prop :=
  c.sectionApplies "242" ∧ productionLicenceHolder ∧ verifiedMeasurementsBeforeAndAfterTest

/-- Section 243. Quarterly testing or approved reduced frequency. -/
def batteryWellTestingFrequencyMet (c : Context) (productionLicenceHolder connectedBatteryWell
    testedEveryThreeMonths approvedReducedFrequencyFollowed : Prop) : Prop :=
  c.sectionApplies "243" ∧ productionLicenceHolder ∧ connectedBatteryWell ∧
    (testedEveryThreeMonths ∨ approvedReducedFrequencyFollowed)

/-- Section 244. Required interwell measurement during testing. -/
def interwellMeasurementDutyMet (c : Context) (productionLicenceHolder
    verifiedRequiredMeasurementDuringTest : Prop) : Prop :=
  c.sectionApplies "244" ∧ productionLicenceHolder ∧ verifiedRequiredMeasurementDuringTest

/-- Section 245. Seven-day advance notification of date and time. -/
def productionTestNoticeTimely (c : Context) (productionLicenceHolder
    dateAndTimeNotifiedToMinister : Prop) (daysBefore : Nat) : Prop :=
  c.sectionApplies "245" ∧ productionLicenceHolder ∧ dateAndTimeNotifiedToMinister ∧ 7 ≤
    daysBefore

/-- Section 246. Thirty-day deadline for results and requested information. -/
def productionTestResultsSentOnTime (c : Context) (productionLicenceHolder
    resultsAndRequiredInformationSent : Prop) (daysAfterTestEnd : Nat) : Prop :=
  c.sectionApplies "246" ∧ (productionLicenceHolder ∧ resultsAndRequiredInformationSent ∧
    daysAfterTestEnd ≤ 30)

/-- Section 247. Enhanced recovery program submitted for approval. -/
def enhancedRecoveryProgramSubmitted (c : Context) (productionLicenceHolder
    proposedEnhancedRecovery programSubmittedForApproval : Prop) : Prop :=
  c.sectionApplies "247" ∧ productionLicenceHolder ∧ proposedEnhancedRecovery ∧
    programSubmittedForApproval

/-- Section 248. Engineering signature, seal and statutory contents. -/
def enhancedRecoveryProgramFormalitiesMet (c : Context) (engineerSignedAndSealed requiredContents
    : Prop) : Prop :=
  c.sectionApplies "248" ∧ engineerSignedAndSealed ∧ requiredContents

/-- Section 249. Written start notice at least 15 days in advance and separate seven-day cessation notice. -/
def enhancedRecoveryStartNoticeTimely (c : Context) (productionLicenceHolder
    writtenNoticeToMinister : Prop) (daysBeforeStart : Nat) : Prop :=
  c.sectionApplies "249" ∧ productionLicenceHolder ∧ writtenNoticeToMinister ∧ 15 ≤
    daysBeforeStart

/-- Section 250. Start conditioned on verified statutory well condition. -/
def enhancedRecoveryInitialConditionMet (c : Context) (productionLicenceHolder
    statutoryWellConditionVerified : Prop) : Prop :=
  c.sectionApplies "250" ∧ productionLicenceHolder ∧ statutoryWellConditionVerified

/-- Section 251. Written application to Minister for brine authorization. -/
def brineAuthorizationApplicationMade (c : Context) (licenceHolder writtenApplicationToMinister :
    Prop) : Prop :=
  c.sectionApplies "251" ∧ licenceHolder ∧ writtenApplicationToMinister

/-- Section 252. Applicant, licence, well, schedule and cost information. -/
def brineApplicationContentsMet (c : Context) (holderAndLicenceIdentity wellIdentity
    workScheduleAndEstimatedCosts : Prop) : Prop :=
  c.sectionApplies "252" ∧ holderAndLicenceIdentity ∧ wellIdentity ∧ workScheduleAndEstimatedCosts

/-- Section 253. Engineer-authenticated program, $3,102 fee, annual fee and other required documents. -/
def brineApplicationAttachmentsMet (c : Context) (engineerSignedAndSealedProgram
    firstAnnualFeePaid otherRequestedDocumentsProvided : Prop) (applicationFeeDollars : Nat) :
    Prop :=
  c.sectionApplies "253" ∧ engineerSignedAndSealedProgram ∧ firstAnnualFeePaid ∧
    otherRequestedDocumentsProvided ∧ applicationFeeDollars = 3102

/-- Section 254. Identified professionals and verified prescribed program contents. -/
def brineProgramContentsMet (c : Context) (responsiblePersonsIdentified
    requiredProgramContentsVerified : Prop) : Prop :=
  c.sectionApplies "254" ∧ responsiblePersonsIdentified ∧ requiredProgramContentsVerified

/-- Section 255. Brine production starts within 24 months of authorization. -/
def brineProductionStartTimely (c : Context) (authorizationHolder : Prop) (monthsFromAuthorization
    : Nat) : Prop :=
  c.sectionApplies "255" ∧ authorizationHolder ∧ monthsFromAuthorization ≤ 24

/-- Section 256. Fourteen-day construction and 30-day production advance notices. -/
def brineInitialNoticesTimely (c : Context) (authorizationHolder writtenNoticesToMinister : Prop)
    (daysBeforeConstruction daysBeforeProduction : Nat) : Prop :=
  c.sectionApplies "256" ∧ authorizationHolder ∧ writtenNoticesToMinister ∧ 14 ≤
    daysBeforeConstruction ∧ 30 ≤ daysBeforeProduction

/-- Section 257. Program amendments with authenticated advance agreement or immediate justified urgent agreement. -/
def brineProgramModificationFormalitiesMet (c : Context) (engineerSignedAndSealed
    natureAndReasonsIncluded sentBeforeWork urgentForSafetyOrQuality
    sentImmediatelyWithUrgencyJustified : Prop) : Prop :=
  c.sectionApplies "257" ∧ engineerSignedAndSealed ∧ natureAndReasonsIncluded ∧ (sentBeforeWork ∨
    (urgentForSafetyOrQuality ∧ sentImmediatelyWithUrgencyJustified))

/-- Section 258. Checks before work in a temporarily closed well. -/
def temporarilyClosedBrineWellPrerequisitesMet (c : Context) (authorizationHolder
    temporarilyClosedWell statutoryPreWorkChecksVerified : Prop) : Prop :=
  c.sectionApplies "258" ∧ authorizationHolder ∧ temporarilyClosedWell ∧
    statutoryPreWorkChecksVerified

/-- Section 259. Brine-well designation added to the statutory sign at work start. -/
def brineWellSignRequirementMet (c : Context) (authorizationHolder
    requiredDesignationAddedAtWorkStart : Prop) : Prop :=
  c.sectionApplies "259" ∧ authorizationHolder ∧ requiredDesignationAddedAtWorkStart

/-- Section 260. Regular equipment inspection and register retention through closure. -/
def brineInspectionRegisterDutyMet (c : Context) (authorizationHolder regularInspections
    registerMaintainedThroughPermanentClosure : Prop) : Prop :=
  c.sectionApplies "260" ∧ authorizationHolder ∧ regularInspections ∧
    registerMaintainedThroughPermanentClosure

/-- Section 261. Annual fee of $896. -/
def annualBrineFeeCorrect (c : Context) (authorizationHolder : Prop) (annualFeeDollars : Nat) :
    Prop :=
  c.sectionApplies "261" ∧ authorizationHolder ∧ annualFeeDollars = 896

/-- Section 262. Renewal for five years with annual fee, prior compliance, at least 24 months production, optimal recovery and 60-day filing. -/
def brineRenewalConditionsMet (c : Context) (firstRenewalAnnualFeePaid priorTermCompliance
    optimalRecoveryVerified : Prop) (productionMonths daysBeforeExpiry : Nat) : Prop :=
  c.sectionApplies "262" ∧ firstRenewalAnnualFeePaid ∧ priorTermCompliance ∧
    optimalRecoveryVerified ∧ 24 ≤ productionMonths ∧ 60 ≤ daysBeforeExpiry

/-- Section 263. Authorization transfer depends on transfer of holder’s licence. -/
def brineAuthorizationTransferGate (c : Context) (holderLicenceTransferred : Prop) : Prop :=
  c.sectionApplies "263" ∧ holderLicenceTransferred

/-- Section 264. Concurrent written authorization transfer application and applicable supplemental agreement. -/
def brineTransferApplicationFormalitiesMet (c : Context) (writtenApplicationToMinister
    simultaneousLicenceTransferApplication supplementaryAgreementSuppliedIfApplicable : Prop) :
    Prop :=
  c.sectionApplies "264" ∧ writtenApplicationToMinister ∧ simultaneousLicenceTransferApplication ∧
    supplementaryAgreementSuppliedIfApplicable

/-- Section 265. Monthly report and onsite retention. -/
def monthlyBrineReportPrepared (c : Context) (authorizationHolder completeReport onsiteRetention :
    Prop) : Prop :=
  c.sectionApplies "265" ∧ authorizationHolder ∧ completeReport ∧ onsiteRetention

/-- Section 266. Monthly report and royalties due together in first 25 days of next month. -/
def monthlyBrineReportSentOnTime (c : Context) (authorizationInForce reportSentToMinister
    royaltyPaymentAccompanies : Prop) (dayOfFollowingMonth : Nat) : Prop :=
  c.sectionApplies "266" ∧ authorizationInForce ∧ reportSentToMinister ∧ royaltyPaymentAccompanies
    ∧ 1 ≤ dayOfFollowingMonth ∧ dayOfFollowingMonth ≤ 25

/-- Section 267. Three printed royalty bands and their rates on independently verified value slices. -/
def brineMonthlyRoyaltyMatches (c : Context) (authorizationHolder : Prop) (averageDailyProduction
    wellheadValue first300Value above300Value first1000Value above1000Value royalty : Rat) : Prop
    :=
  c.sectionApplies "267" ∧ authorizationHolder ∧ 0 ≤ averageDailyProduction ∧
    ((averageDailyProduction ≤ 300 ∧ royalty =
    wellheadValue * (5 / 100)) ∨ (300 < averageDailyProduction ∧ averageDailyProduction < 1000 ∧
    royalty = first300Value * (5 / 100) + above300Value * (10 / 100)) ∨ (1000 <
    averageDailyProduction ∧ royalty = first1000Value * (875 / 10000) + above1000Value * (125 /
    1000)))

/-- Section 268. Prescribed payment forms and Finance Minister payee. -/
def brineRoyaltyPaymentFormMet (c : Context) (cashOrChequeOrPostalMoneyOrder
    payableToFinanceMinisterAsApplicable : Prop) : Prop :=
  c.sectionApplies "268" ∧ cashOrChequeOrPostalMoneyOrder ∧ payableToFinanceMinisterAsApplicable

/-- Section 269. Temporary closure after 12 inactive months subject to exceptional extension. -/
def temporaryClosureDutyTriggered (c : Context) (licenceHolder validMinisterialExtension : Prop)
    (consecutiveInactiveMonths : Nat) : Prop :=
  c.sectionApplies "269" ∧ licenceHolder ∧ 12 ≤ consecutiveInactiveMonths ∧ ¬
    validMinisterialExtension

/-- Section 270. Ministerial exemption for current year for qualifying observation well. -/
def observationWellExemptionAvailable (c : Context) (licenceHolder observationWell requested
    annualReportAnalyzed integrityAndMonitoringJustificationVerified : Prop) : Prop :=
  c.sectionApplies "270" ∧ licenceHolder ∧ observationWell ∧ requested ∧ annualReportAnalyzed ∧
    integrityAndMonitoringJustificationVerified

/-- Section 271. Written application to Minister. -/
def temporaryClosureApplicationMade (c : Context) (licenceHolder requiredAuthorization
    writtenApplicationToMinister : Prop) : Prop :=
  c.sectionApplies "271" ∧ licenceHolder ∧ requiredAuthorization ∧ writtenApplicationToMinister

/-- Section 272. Applicant, licence, well, schedule and cost estimate. -/
def temporaryClosureApplicationContentsMet (c : Context) (holderAndLicenceIdentity wellName
    workScheduleAndCostEstimate : Prop) : Prop :=
  c.sectionApplies "272" ∧ holderAndLicenceIdentity ∧ wellName ∧ workScheduleAndCostEstimate

/-- Section 273. Authenticated program, $2,553 fee and requested documents. -/
def temporaryClosureAttachmentsMet (c : Context) (engineerSignedAndSealedProgram
    otherRequestedDocumentsProvided : Prop) (feeDollars : Nat) : Prop :=
  c.sectionApplies "273" ∧ engineerSignedAndSealedProgram ∧ otherRequestedDocumentsProvided ∧
    feeDollars = 2553

/-- Section 274. Required responsible-person details, prescribed classifications and program contents. -/
def temporaryClosureProgramContentsMet (c : Context) (responsiblePersonsIdentified
    classificationsAndRequiredContentsVerified : Prop) : Prop :=
  c.sectionApplies "274" ∧ responsiblePersonsIdentified ∧
    classificationsAndRequiredContentsVerified

/-- Section 275. Seven-day notice before first scheduled step. -/
def temporaryClosureWorkNoticeTimely (c : Context) (authorizationHolder ministerNotified : Prop)
    (daysBeforeFirstScheduledStep : Nat) : Prop :=
  c.sectionApplies "275" ∧ authorizationHolder ∧ ministerNotified ∧ 7 ≤
    daysBeforeFirstScheduledStep

/-- Section 276. Required program and statutory amendment formalities, including urgent justification. -/
def temporaryClosureProgramModificationFormalitiesMet (c : Context) (engineerSignedAndSealed
    natureAndReasonsIncluded sentBeforeWork urgentForSafetyOrQuality
    sentImmediatelyWithUrgencyJustified : Prop) : Prop :=
  c.sectionApplies "276" ∧ engineerSignedAndSealed ∧ natureAndReasonsIncluded ∧ (sentBeforeWork ∨
    (urgentForSafetyOrQuality ∧ sentImmediatelyWithUrgencyJustified))

/-- Section 277. Completion within six months after grant. -/
def temporaryClosureCompletedOnTime (c : Context) (authorizationHolder workCompleted : Prop)
    (monthsFromAuthorization : Nat) : Prop :=
  c.sectionApplies "277" ∧ authorizationHolder ∧ workCompleted ∧ monthsFromAuthorization ≤ 6

/-- Section 278. Verified pre-work testing or permitted assessment alternative when configuration prevents testing. -/
def temporaryClosurePreWorkAssessmentMet (c : Context) (authorizationHolder assessedBeforeWork
    testsStatutorilyVerified configurationPrecludesTests alternativeAssessmentVerified : Prop) :
    Prop :=
  c.sectionApplies "278" ∧ authorizationHolder ∧ assessedBeforeWork ∧ (testsStatutorilyVerified ∨
    (configurationPrecludesTests ∧ alternativeAssessmentVerified))

/-- Section 249. The cessation notice covers temporary and permanent cessation. -/
def enhancedRecoveryCessationNoticeTimely (c : Context)
    (productionLicenceHolder ministerNotifiedWithReasons : Prop) (daysBeforeCessation : Nat) :
    Prop :=
  c.sectionApplies "249" ∧ productionLicenceHolder ∧ ministerNotifiedWithReasons ∧
    daysBeforeCessation = 7

/-- Section 262. Qualifying renewals are for a five-year period. -/
def brineRenewalTerm (c : Context) (qualifyingRenewal : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "262" ∧ qualifyingRenewal ∧ termYears = 5

end QuebecLaw.PetroleumLandRegulation.Provisions225To280
