namespace QuebecLaw.PetroleumLandRegulation.Provisions281To336

/-- Verify the applicable version and any transitional or external legal limits. -/
structure Context where
  applicableEditionVerified : Prop

inductive Risk where
  | low | moderate | high
  deriving DecidableEq

inductive GuaranteeForm where
  | cheque | bonds | certificate | letterOfCredit | securityContract | trust | other
  deriving DecidableEq

private def ifHoliday (holiday tuesday nextWorkingDay : Prop) : Prop :=
  (holiday ∧ nextWorkingDay) ∨ (¬ holiday ∧ tuesday)

/-- Section 279. Measurement duty conditional on safety for well integrity. -/
def temporaryPressureMeasurementRequired (c : Context) (holder measurementsSafe : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holder ∧ measurementsSafe)

/-- Section 280. Equipment compatibility with closure plan. -/
def temporaryClosureEquipmentComplies (c : Context) (compatibleWithClosurePlan otherEquipmentRequirementsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (compatibleWithClosurePlan ∧ otherEquipmentRequirementsMet)

/-- Section 281. Baseline control duty while the classified risk exists, outside the wellhead exception. -/
def baselineTemporaryClosureControlRequired (c : Context)
    (coveredWork regulatedRisk wellheadException : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredWork ∧ regulatedRisk ∧ ¬ wellheadException)

/-- Section 282. Design compliance against the technical program. -/
def temporaryClosureEquipmentMeetsDesignRequirement (c : Context) (technicalProgramDesignCriteriaMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (technicalProgramDesignCriteriaMet)

/-- Section 283. Work suspension until defective component repaired. -/
def temporaryClosureWorkSuspensionRequired (c : Context) (holder systemComponentDefective : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holder ∧ systemComponentDefective)

/-- Section 284. Periodic inspection and retention until permanent closure work ends. -/
def temporaryClosureInspectionRegisterComplies (c : Context) (regularInspections documented retainedThroughPermanentClosure : Prop) : Prop :=
  c.applicableEditionVerified ∧ (regularInspections ∧ documented ∧ retainedThroughPermanentClosure)

/-- Section 285. Additional measurement duty following qualifying observation. -/
def additionalFlowMeasurementRequired (c : Context) (holder statutoryFlowObservation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holder ∧ statutoryFlowObservation)

/-- Section 286. Classified low-risk exception to a conditional duty. -/
def additionalTemporaryClosureMeasureRequired (c : Context) (holder lowRisk regulatedConnection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holder ∧ ¬ lowRisk ∧ regulatedConnection)

/-- Section 287. Compliance with prescribed measures for Schedule 3 moderate risk. -/
def moderateRiskClosureMeasuresComply (c : Context) (moderateRisk prescribedMeasuresMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (moderateRisk ∧ prescribedMeasuresMet)

/-- Section 288. Recognized best-practice duty for Schedule 3 high risk. -/
def highRiskClosureMeasuresComply (c : Context) (highRisk generallyRecognizedPracticesMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (highRisk ∧ generallyRecognizedPracticesMet)

/-- Section 289. Post-work site protection duty. -/
def postWorkProtectionComplies (c : Context) (workEnded requiredSiteProtectionMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (workEnded ∧ requiredSiteProtectionMet)

/-- Section 290. Daily temporary closure reporting and site custody. -/
def temporaryClosureDailyReportComplies (c : Context) (dailyReport preparedForApplicableWork keptOnSite requiredApplicableContent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (dailyReport ∧ preparedForApplicableWork ∧ keptOnSite ∧ requiredApplicableContent)

/-- Section 291. Engineer-signed temporary closure final report to Minister. -/
def temporaryClosureFinalReportComplies (c : Context) (sentToMinister signedByEngineer withinSection100Deadline : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sentToMinister ∧ signedByEngineer ∧ withinSection100Deadline)

/-- Section 292. Annual inspection and worksheet to Minister by December 31. -/
def annualAfterClosureReportingComplies (c : Context) (annualInspection worksheetCompleted sentByDecember31 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (annualInspection ∧ worksheetCompleted ∧ sentByDecember31)

/-- Section 293. Permanent closure after the classified 20- or 10-year period unless extended. -/
def permanentClosureTimeReached (c : Context) (risk : Risk) (yearsClosed : Nat) (ministerialExtensionApplies : Prop) : Prop :=
  c.applicableEditionVerified ∧ (¬ ministerialExtensionApplies ∧ (match risk with | .low => yearsClosed ≥ 20 | .moderate => yearsClosed ≥ 10 | .high => yearsClosed ≥ 10))

/-- Section 294. Written application by licence holder to Minister. -/
def permanentClosureApplicationComplies (c : Context) (licenceHolder written appliedToMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (licenceHolder ∧ written ∧ appliedToMinister)

/-- Section 295. Application content, including conditional worksheet. -/
def permanentClosureApplicationContentComplies (c : Context) (identityAndLicence wellName previouslyTemporarilyClosed worksheet additionalRequiredMaterial : Prop) : Prop :=
  c.applicableEditionVerified ∧ (identityAndLicence ∧ wellName ∧ (previouslyTemporarilyClosed → worksheet) ∧ additionalRequiredMaterial)

/-- Section 296. Minister's discretion to require a test before ruling. -/
def ministerMayRequirePreDecisionTest (c : Context) (beforeRuling deemedNecessary : Prop) : Prop :=
  c.applicableEditionVerified ∧ (beforeRuling ∧ deemedNecessary)

/-- Section 297. Initial seven-day notice to Minister. -/
def initialStartNoticeTimely (c : Context) (reportedToMinister : Prop) (daysInAdvance : Nat) : Prop :=
  c.applicableEditionVerified ∧ (reportedToMinister ∧ 7 ≤ daysInAdvance)

/-- Section 298. Obligation to follow closure and restoration plan. -/
def closurePlanCompliance (c : Context) (authorizationHolder planFollowed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (authorizationHolder ∧ planFollowed)

/-- Section 299. Required legal outcomes of permanent closure. -/
def permanentClosureOutcomesComply (c : Context) (authorizationHolder requiredClosureOutcomesVerified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (authorizationHolder ∧ requiredClosureOutcomesVerified)

/-- Section 300. Pre-closure test obligation. -/
def preClosureTestDuty (c : Context) (authorizationHolder beforePermanentClosure : Prop) : Prop :=
  c.applicableEditionVerified ∧ (authorizationHolder ∧ beforePermanentClosure)

/-- Section 301. Requirement to use compliant protection during permanent closure. -/
def permanentClosureProtectionComplies (c : Context) (coveredActivity statutoryProtectionMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredActivity ∧ statutoryProtectionMet)

/-- Section 302. Equipment design compliance against closure plan. -/
def permanentClosureEquipmentMeetsPlan (c : Context) (planDesignCriteriaMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (planDesignCriteriaMet)

/-- Section 303. Work suspension until defective component repaired. -/
def permanentClosureWorkSuspensionRequired (c : Context) (holder componentDefective : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holder ∧ componentDefective)

/-- Section 304. Regular inspections and retention through end of work. -/
def permanentClosureInspectionRegisterComplies (c : Context) (regularInspections recorded retainedThroughEndOfWork : Prop) : Prop :=
  c.applicableEditionVerified ∧ (regularInspections ∧ recorded ∧ retainedThroughEndOfWork)

/-- Section 305. Obligation to comply with incorporated industry standard. -/
def closureWorkStandardComplies (c : Context) (coveredWork applicableStandardMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredWork ∧ applicableStandardMet)

/-- Section 306. Statutory material performance requirements. -/
def closureMaterialStandardComplies (c : Context) (strengthRequirementsMet otherMaterialRequirementsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (strengthRequirementsMet ∧ otherMaterialRequirementsMet)

/-- Section 307. Prohibition on integrity-compromising work within classified statutory interval. -/
def closureWorkRestrictionApplies (c : Context) (withinStatutoryInterval workCouldCompromiseIntegrity : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinStatutoryInterval ∧ workCouldCompromiseIntegrity)

/-- Section 308. Mandatory verification of each regulated position. -/
def closurePositionVerificationComplies (c : Context) (allPrescribedChecksCompleted : Prop) : Prop :=
  c.applicableEditionVerified ∧ (allPrescribedChecksCompleted)

/-- Section 309. Agricultural variance requires justification and Minister's authorization. -/
def agriculturalVarianceApplies (c : Context) (agriculturallyJustified ministerAuthorized : Prop) : Prop :=
  c.applicableEditionVerified ∧ (agriculturallyJustified ∧ ministerAuthorized)

/-- Section 310. Duty to provide statutory cover. -/
def closureCoverRequirementComplies (c : Context) (statutoryCoverRequirementMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (statutoryCoverRequirementMet)

/-- Section 311. Marking at completion of closure work. -/
def closureMarkingComplies (c : Context) (closureWorkEnded requiredMarkingInPlace : Prop) : Prop :=
  c.applicableEditionVerified ∧ (closureWorkEnded ∧ requiredMarkingInPlace)

/-- Section 312. Daily permanent closure report retained onsite. -/
def permanentClosureDailyReportComplies (c : Context) (dailyReport keptOnSite applicableContentComplete : Prop) : Prop :=
  c.applicableEditionVerified ∧ (dailyReport ∧ keptOnSite ∧ applicableContentComplete)

/-- Section 313. Submission Tuesday or first working day after a holiday Tuesday. -/
def weeklyClosureReportsTimely (c : Context) (untilEndOfWork priorWeekReportsSentToMinister tuesdayIsHoliday sentTuesday sentNextWorkingDay : Prop) : Prop :=
  c.applicableEditionVerified ∧ (untilEndOfWork ∧ priorWeekReportsSentToMinister ∧ (ifHoliday tuesdayIsHoliday sentTuesday sentNextWorkingDay))

/-- Section 314. Engineer-signed final report to Minister within statutory period. -/
def permanentClosureFinalReportComplies (c : Context) (sentToMinister signedByEngineer withinSection100Deadline : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sentToMinister ∧ signedByEngineer ∧ withinSection100Deadline)

/-- Section 315. Engineer signature and seal on closure and restoration plan. -/
def closurePlanFormComplies (c : Context) (signedByEngineer sealedByEngineer : Prop) : Prop :=
  c.applicableEditionVerified ∧ (signedByEngineer ∧ sealedByEngineer)

/-- Section 316. Revised plan uses authorized number and name. -/
def revisedPlanWellIdentificationComplies (c : Context) (numberMatchesDrillingAuthorization nameMatchesDrillingAuthorization : Prop) : Prop :=
  c.applicableEditionVerified ∧ (numberMatchesDrillingAuthorization ∧ nameMatchesDrillingAuthorization)

/-- Section 317. Enumerated guarantee forms furnished to Minister. -/
def guaranteeFormComplies (c : Context) (form : GuaranteeForm) (providedToMinister prescribedConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (providedToMinister ∧ prescribedConditionsMet ∧ form ∈ [GuaranteeForm.cheque, .bonds, .certificate, .letterOfCredit, .securityContract, .trust])

/-- Section 318. Contract terms required for certificate or trust guarantees. -/
def certainGuaranteeContractsComply (c : Context) (form : GuaranteeForm) (requiredContractTermsPresent : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((form = .certificate ∨ form = .trust) ∧ requiredContractTermsPresent)

/-- Section 319. Retained trust interest cannot pay guarantee. -/
def trustInterestPaymentProhibited (c : Context) (trustForm interestRetainedInPatrimony : Prop) : Prop :=
  c.applicableEditionVerified ∧ (trustForm ∧ interestRetainedInPatrimony)

/-- Section 320. Cost-payment guarantee purpose for two specified forms. -/
def creditOrSecurityCostPurposeApplies (c : Context) (form : GuaranteeForm) : Prop :=
  c.applicableEditionVerified ∧ (form = .letterOfCredit ∨ form = .securityContract)

/-- Section 321. Compliant replacement permitted at any time. -/
def guaranteeReplacementPermitted (c : Context) (replacementComplies : Prop) : Prop :=
  c.applicableEditionVerified ∧ (replacementComplies)

/-- Section 322. Archived assessment fees for new and revised plans. -/
def closurePlanAssessmentFee (c : Context) (revision : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (dollars = (if revision then 811 else 1626))

/-- Section 323. Archived assessment plus per-inspection release fees where both apply. -/
def releaseAssessmentAndInspectionFees (c : Context) (inspectionCount dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (dollars = 729 + 1236 * inspectionCount)

/-- Section 324. Archived fee on inspector's written notice. -/
def noticeOfNonComplianceFee (c : Context) (writtenNoticeDeliveredByInspector : Prop) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (writtenNoticeDeliveredByInspector ∧ dollars = 621)

/-- Section 325. Annual indexation gate and alternative adjustment exception. -/
def annualAdjustmentApplies (c : Context) (aprilFirst fixedOrIncreasedOtherwiseInPreviousYear : Prop) : Prop :=
  c.applicableEditionVerified ∧ (aprilFirst ∧ ¬ fixedOrIncreasedOtherwiseInPreviousYear)

/-- Section 326. Interest accrual on qualifying outstanding amounts from thirtieth day. -/
def lateInterestAccrues (c : Context) (daysFollowingDueDate : Nat) (qualifyingOutstandingAmount : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingOutstandingAmount ∧ 30 ≤ daysFollowingDueDate)

/-- Section 327. Discretionary penalty under Act section 187. -/
def section187AdministrativePenaltyMayApply (c : Context) (contravenedSection327EnumeratedProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contravenedSection327EnumeratedProvision)

/-- Section 328. Discretionary penalty under Act section 188. -/
def section188AdministrativePenaltyMayApply (c : Context) (contravenedSection328EnumeratedProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contravenedSection328EnumeratedProvision)

/-- Section 329. Discretionary penalty under Act section 189. -/
def section189AdministrativePenaltyMayApply (c : Context) (contravenedSection329EnumeratedProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contravenedSection329EnumeratedProvision)

/-- Section 330. Contravention offence with referenced Act fine. -/
def regulatoryOffence (c : Context) (contravenedRegulatoryProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contravenedRegulatoryProvision)

/-- Section 331. Deemed issuance per qualifying well at 20 September 2018 transition. -/
def legacyBrineAuthorizationApplies (c : Context) (legacyAuthorization startedProducingAtWellOnTransition : Prop) : Prop :=
  c.applicableEditionVerified ∧ (legacyAuthorization ∧ startedProducingAtWellOnTransition)

/-- Section 332. Deemed authorization at 20 September 2018. -/
def legacyPermanentClosureAuthorizationRecognized (c : Context) (issuedUnderMiningAct inForceOnTransition : Prop) : Prop :=
  c.applicableEditionVerified ∧ (issuedUnderMiningAct ∧ inForceOnTransition)

/-- Section 333. Retention until Minister receives replacement plan and guarantee. -/
def ministerRetainsOldGuarantee (c : Context) (submittedUnderLegacySection16 replacementPlanReceived replacementGuaranteeReceived : Prop) : Prop :=
  c.applicableEditionVerified ∧ (submittedUnderLegacySection16 ∧ ¬ (replacementPlanReceived ∧ replacementGuaranteeReceived))

end QuebecLaw.PetroleumLandRegulation.Provisions281To336
