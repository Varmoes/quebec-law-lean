namespace QuebecLaw.HistoricalMiningAct.Provisions301To356

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- M-13, s. 296. Regulation-making power for recognition of work reported under Division IX. -/
def requiredWorkReportingRegulationAvailable (historical : HistoricalContext) (regulationPrescribesReportingConditionsForDivisionIXCredit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regulationPrescribesReportingConditionsForDivisionIXCredit)

/-- M-13, s. 297. Regulation has force after Gazette publication. -/
def regulationHasForceAfterGazettePublication (historical : HistoricalContext) (madeUnderAct publishedInGazette : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (madeUnderAct ∧ publishedInGazette)

/-- M-13, s. 298. Statutory area, term and rent limits for specified historic mineral exploration permits. -/
def newQuebecMineralExplorationPermitLimitsSatisfied (historical : HistoricalContext) (areaSqKm durationYears annualRentPerSqKm : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (65 ≤ areaSqKm ∧ areaSqKm ≤ 400 ∧ durationYears ≤ 10 ∧ 60 ≤ annualRentPerSqKm)

/-- M-13, s. 299. Ordinary applicant eligibility for partnerships and companies. -/
def ordinaryExplorationLicenceApplicantEligible (historical : HistoricalContext) (partnershipOrCompany authorizedToOperateInQuebec : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (partnershipOrCompany ∧ authorizedToOperateInQuebec)

/-- M-13, s. 300. Ordinary mining lease area up to one tenth of exploration permit area. -/
def ordinaryExplorationPermitLeaseAreaWithinCap (historical : HistoricalContext) (leasedArea permitArea : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (10 * leasedArea ≤ permitArea)

/-- M-13, s. 301. Advice required before specified Crown reservation in protected agricultural area. -/
def agriculturalCommissionAdviceRequired (historical : HistoricalContext) (crownReservationUnderParagraphB coveredAgriculturalArea : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (crownReservationUnderParagraphB ∧ coveredAgriculturalArea)

/-- M-13, s. 302. Section 301 orders take effect on Gazette publication. -/
def ministerialOrderCommencementDateMatches (historical : HistoricalContext) (publicationDate commencementDate : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (commencementDate = publicationDate)

/-- M-13, s. 303. Residual daily offence fine range and no-other-penalty gate. -/
def residualDailyOffenceFineWithinBounds (historical : HistoricalContext) (otherPenaltyProvided : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (¬ otherPenaltyProvided ∧ 125 ≤ dollars ∧ dollars ≤ 1150)

/-- M-13, s. 304. Part I of the former Summary Convictions Act applies. -/
def summaryConvictionsProcedureApplies (historical : HistoricalContext) (prosecutionForInfringementOfAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (prosecutionForInfringementOfAct)

/-- M-13, s. 305. Crown action by Attorney General or authorized person. -/
def crownRecoveryActionProsecutorAuthorized (historical : HistoricalContext) (attorneyGeneral personAuthorizedByAttorneyGeneral : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (attorneyGeneral ∨ personAuthorizedByAttorneyGeneral)

/-- M-13, s. 305.1. Exigible Crown claim bears rate set under former M-31 section 28. -/
def crownClaimInterestRateMatches (historical : HistoricalContext) (section28Rate appliedRate : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (appliedRate = section28Rate)

/-- M-13, s. 308. Exclusive Court of Québec jurisdiction over covered mining rights disputes. -/
def courtOfQuebecExclusiveMiningRightsJurisdiction (historical : HistoricalContext) (litigationRegardingRightPrivilegeOrTitleUnderActOrRegulation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (litigationRegardingRightPrivilegeOrTitleUnderActOrRegulation)

/-- M-13, s. 309. Appeal or ministerial-reference routes. -/
def courtOfQuebecMinisterialMatterJurisdiction (historical : HistoricalContext) (withinMinisterialCompetence validAppeal ministerialReference : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (withinMinisterialCompetence ∧ (validAppeal ∨ ministerialReference))

/-- M-13, s. 309.1. Chief judge designates one or more judges for qualifying matters. -/
def chiefJudgeDesignationDutyApplies (historical : HistoricalContext) (litigationUnder308Or309 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (litigationUnder308Or309)

/-- M-13, s. 310. Interim prohibition available in matter before judge. -/
def interimProhibitoryOrderAvailable (historical : HistoricalContext) (judgeSeizedOfMatter judgeDeemsActImproperBeforeFinalDecision : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judgeSeizedOfMatter ∧ judgeDeemsActImproperBeforeFinalDecision)

/-- M-13, s. 311. Judge may make fair claim area changes. -/
def claimAreaAdjustmentAuthorityAvailable (historical : HistoricalContext) (matterReferredToJudge adjustmentDeemedFair : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (matterReferredToJudge ∧ adjustmentDeemedFair)

/-- M-13, s. 312. Mining concession jurisdiction limited to cases without issued letters patent. -/
def miningConcessionWithinHistoricalJudicialScope (historical : HistoricalContext) (lettersPatentIssued : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (¬ lettersPatentIssued)

/-- M-13, s. 313. Petition content, standing and service prerequisites. -/
def petitionCommencementAndServiceGate (historical : HistoricalContext) (ministerOrInterestedPetitioner adequateGoodFaithFactsAndConclusions sentByRegisteredOrCertifiedMailToAllIncludingMinister : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerOrInterestedPetitioner ∧ adequateGoodFaithFactsAndConclusions ∧ sentByRegisteredOrCertifiedMailToAllIncludingMinister)

/-- M-13, s. 314. Send original petition with service receipts to chief judge. -/
def originalPetitionFilingSatisfied (historical : HistoricalContext) (originalSentToChiefJudgeByRegisteredOrCertifiedMail receiptsProveService : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (originalSentToChiefJudgeByRegisteredOrCertifiedMail ∧ receiptsProveService)

/-- M-13, s. 315. General procedural power includes necessary directives. -/
def judgeProcedureDirectiveAvailable (historical : HistoricalContext) (proceduralDirectiveDeemedNecessary : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (proceduralDirectiveDeemedNecessary)

/-- M-13, s. 316. Vexatious case or no residence or business in Québec can support security order. -/
def securityForCostsGroundExists (historical : HistoricalContext) (vexatious neitherResidesNorHasBusinessInQuebec : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (vexatious ∨ neitherResidesNorHasBusinessInQuebec)

/-- M-13, s. 317. Hearing details set by order and notified to interested parties. -/
def hearingOrderAndNoticeSatisfied (historical : HistoricalContext) (orderSetsPlaceDayAndHour interestedPartiesNotifiedByRegisteredOrCertifiedMail : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (orderSetsPlaceDayAndHour ∧ interestedPartiesNotifiedByRegisteredOrCertifiedMail)

/-- M-13, s. 318. Judge has statutory commissioner powers, immunities and privileges. -/
def publicInquiryCommissionerPowersExtend (historical : HistoricalContext) (judgeActingInCoveredProceeding : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judgeActingInCoveredProceeding)

/-- M-13, s. 319. Judge may receive appointed visitor’s report as evidence. -/
def courtMayReceiveAuthorizedSiteVisitReport (historical : HistoricalContext) (personAppointedByJudge visitedDisputedSite submittedReport : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (personAppointedByJudge ∧ visitedDisputedSite ∧ submittedReport)

/-- M-13, s. 320. Informality alone does not invalidate decision. -/
def mereInformalityInsufficientToInvalidate (historical : HistoricalContext) (challengeReliesOnlyOnInformality : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (challengeReliesOnlyOnInformality)

/-- M-13, s. 321. Hearing may be outside courthouse. -/
def nonCourthouseHearingAvailable (historical : HistoricalContext) (coveredHearing : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredHearing)

/-- M-13, s. 323. Judge-ordered recording expense forms part of case costs. -/
def recordedEvidenceCostsIncluded (historical : HistoricalContext) (judgeOrderedShorthandOrRecording : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judgeOrderedShorthandOrRecording)

/-- M-13, s. 324. Costs decided with final judgment. -/
def costsAwardedWithFinalJudgment (historical : HistoricalContext) (renderedFinalJudgment awardedCostsAtSameTime : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (renderedFinalJudgment ∧ awardedCostsAtSameTime)

/-- M-13, s. 325. Judgment must give reasons. -/
def judgmentReasonsRequired (historical : HistoricalContext) (judicialDecision : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judicialDecision)

/-- M-13, s. 326. Case documents delivered to Department for records. -/
def caseRecordDeliverySatisfied (historical : HistoricalContext) (ordersDecisionsAndDocumentsDeliveredToDepartment : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ordersDecisionsAndDocumentsDeliveredToDepartment)

/-- M-13, s. 328. Appeal lies to Court of Appeal absent contrary provision. -/
def ordinaryFinalDecisionAppealAvailable (historical : HistoricalContext) (coveredFinalCourtOfQuebecDecision contraryRule : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredFinalCourtOfQuebecDecision ∧ ¬ contraryRule)

/-- M-13, s. 329. Chief claims recorder performs clerk duties for covered appeal. -/
def chiefRecorderPerformsAppealClerkRole (historical : HistoricalContext) (coveredAppeal : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredAppeal)

/-- M-13, s. 330. Recorder acknowledges and registers claims in assigned territory. -/
def claimsRecorderTerritorialRegistrationDutyApplies (historical : HistoricalContext) (claimStakedInAssignedTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (claimStakedInAssignedTerritory)

/-- M-13, s. 331. Supervisory mandate over licence and title administration. -/
def chiefRecorderSupervisionScope (historical : HistoricalContext) (issuanceRecordingRenewalOrTransferUnderAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (issuanceRecordingRenewalOrTransferUnderAct)

/-- M-13, s. 332. Certificate of relevant register entries available on fee payment. -/
def registerCertificateRequestAvailable (historical : HistoricalContext) (recordOfCoveredTitle prescribedFeePaid : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recordOfCoveredTitle ∧ prescribedFeePaid)

/-- M-13, s. 333. Certified copy authentic with originals’ validity. -/
def chiefRecorderCertifiedCopyAuthentic (historical : HistoricalContext) (copyOfEligibleRecord certifiedByChiefRecorder : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (copyOfEligibleRecord ∧ certifiedByChiefRecorder)

/-- M-13, s. 334. Degree or equivalent and five years’ relevant practice. -/
def miningInspectorQualificationsSatisfied (historical : HistoricalContext) (recognizedUniversityMiningEngineeringDegreeOrEquivalent : Prop) (yearsOfMinePractice : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (recognizedUniversityMiningEngineeringDegreeOrEquivalent ∧ 5 ≤ yearsOfMinePractice)

/-- M-13, s. 335. Recognized specialized geological degree. -/
def geologistQualificationSatisfied (historical : HistoricalContext) (recognizedUniversityDegreeAfterSpecializedGeologicalCourse : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recognizedUniversityDegreeAfterSpecializedGeologicalCourse)

/-- M-13, s. 336. Named officials are ex officio justices of peace for administering oaths. -/
def miningOfficialMayAdministerOath (historical : HistoricalContext) (miningInspector claimsRecorder : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (miningInspector ∨ claimsRecorder)

/-- M-13, s. 337. General legal entry context for covered officials. -/
def ordinaryInspectionEntryContext (historical : HistoricalContext) (coveredMinisterOrOfficial reasonableTime coveredLandActivities : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredMinisterOrOfficial ∧ reasonableTime ∧ coveredLandActivities)

/-- M-13, s. 338. Covered officials cannot hold direct or indirect interest in Québec mine. -/
def departmentEmployeeMiningInterestBar (historical : HistoricalContext) (coveredEnergyOrMiningSectorOfficerOrEmployee directOrIndirectInterestInQuebecMine : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredEnergyOrMiningSectorOfficerOrEmployee ∧ directOrIndirectInterestInQuebecMine)

/-- M-13, s. 340. Minister may replace defective letters patent absent competing claim. -/
def correctedLettersPatentReplacementAvailable (historical : HistoricalContext) (listedPatentDefect contraryClaim : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (listedPatentDefect ∧ ¬ contraryClaim)

end QuebecLaw.HistoricalMiningAct.Provisions301To356
