namespace QuebecLaw.MiningAct.Provisions349To435

/-- Applicability includes the governing edition, commencement and case-specific scope. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 251.1. Information requests require provable receipt and inspector-set time and conditions. -/
def inspectorMayRequireInformation (c : Context) (relatesToActAndRegulations receiptCanBeTimed
    termsSetByInspector : Prop) : Prop :=
  c.sectionApplies "251.1" ∧ relatesToActAndRegulations ∧ receiptCanBeTimed ∧ termsSetByInspector

/-- Section 251.2. Suspension grounds, reasoned notice, resumption and ten-day review. -/
def surfaceOperationSuspensionAuthorized (c : Context) (surfaceMineralOperation
    reasonableGroundsForContravention : Prop) : Prop :=
  c.sectionApplies "251.2" ∧ surfaceMineralOperation ∧ reasonableGroundsForContravention

/-- Section 253. Identification and signed credential on request. -/
def inspectorCredentialRequirementMet (c : Context) (requested identified
    signedMinisterialCertificateProduced : Prop) : Prop :=
  c.sectionApplies "253" ∧ (requested → identified ∧ signedMinisterialCertificateProduced)

/-- Section 255. Good-faith immunity for inspectors and accompanying persons. -/
def inspectorImmunityApplies (c : Context) (inspectorOrAccompanyingPerson goodFaith
    inCourseOfDuties : Prop) : Prop :=
  c.sectionApplies "255" ∧ inspectorOrAccompanyingPerson ∧ goodFaith ∧ inCourseOfDuties

/-- Section 256. Inquiry authority on facts within statutory scope. -/
def miningInquiryAuthorized (c : Context) (ministerOrDesignatedInvestigator withinActOrRegulations
    : Prop) : Prop :=
  c.sectionApplies "256" ∧ ministerOrDesignatedInvestigator ∧ withinActOrRegulations

/-- Section 257. Incorporated inquiry power excluding imprisonment. -/
def inquiryCommissionPowerAvailable (c : Context) (ministerOrInvestigator
    publicInquiryCommissionPower ordersImprisonment : Prop) : Prop :=
  c.sectionApplies "257" ∧ ministerOrInvestigator ∧ publicInquiryCommissionPower ∧ ¬
    ordersImprisonment

/-- Section 258. Investigator credentials and identification on request. -/
def investigatorCredentialRequirementMet (c : Context) (requested identified
    signedMinisterialCertificateProduced : Prop) : Prop :=
  c.sectionApplies "258" ∧ (requested → identified ∧ signedMinisterialCertificateProduced)

/-- Section 259. Concurrent copy to interested person when the report goes to the Minister. -/
def investigationReportDeliveryRequired (c : Context)
    (affectsExplorationApplicantOrMiningRightHolder reportSentToMinister : Prop) : Prop :=
  c.sectionApplies "259" ∧ affectsExplorationApplicantOrMiningRightHolder ∧ reportSentToMinister

/-- Section 260. General or special authorization of penal investigators. -/
def penalInvestigatorAuthorized (c : Context) (generalOrSpecialMinisterialAuthorization
    enforcementOfActAndRegulations : Prop) : Prop :=
  c.sectionApplies "260" ∧ generalOrSpecialMinisterialAuthorization ∧
    enforcementOfActAndRegulations

/-- Section 260.1. Good-faith immunity in course of duties. -/
def penalInvestigatorImmunityApplies (c : Context) (penalInvestigator goodFaith inCourseOfDuties :
    Prop) : Prop :=
  c.sectionApplies "260.1" ∧ penalInvestigator ∧ goodFaith ∧ inCourseOfDuties

/-- Section 261. Ten-year inactivity, recommendation and necessary-reserve exception. -/
def governmentMayRevokeForInactivity (c : Context) (coveredSection4Right ministerRecommended
    reserveNecessityProved : Prop) (inactiveYears : Nat) : Prop :=
  c.sectionApplies "261" ∧ coveredSection4Right ∧ ministerRecommended ∧ 10 ≤ inactiveYears ∧ ¬
    reserveNecessityProved

/-- Section 262. Ministerial notice of intention to grantee or owner. -/
def recommendationNoticeRequired (c : Context) (intendsSection261Recommendation : Prop) : Prop :=
  c.sectionApplies "262" ∧ intendsSection261Recommendation

/-- Section 263. Ninety-day minimum after statutory notice. -/
def revocationWaitingPeriodMet (c : Context) (section262NoticeEffective : Prop) (elapsedDays :
    Nat) : Prop :=
  c.sectionApplies "263" ∧ section262NoticeEffective ∧ 90 ≤ elapsedDays

/-- Section 264. Revocation takes effect on Gazette publication. -/
def governmentRevocationEffective (c : Context) (publishedInGazette : Prop) (publicationDate date
    : Nat) : Prop :=
  c.sectionApplies "264" ∧ publishedInGazette ∧ publicationDate ≤ date

/-- Section 265. Revocation excludes section 5 substances. -/
def section5SubstancesExcluded (c : Context) (section5Substances : Prop) : Prop :=
  c.sectionApplies "265" ∧ section5Substances

/-- Section 266. Other ownership rights transferred by statutory deed preserved. -/
def thirdPartyRightPreservedFromGovernmentRevocation (c : Context) (otherOwnershipRight
    transferredToThirdPartyBySection361Deed : Prop) : Prop :=
  c.sectionApplies "266" ∧ otherOwnershipRight ∧ transferredToThirdPartyBySection361Deed

/-- Section 267. Former owner excluded during first 30-day designation period. -/
def formerOwnerBarredDuringPriorityPeriod (c : Context) (section261Revocation formerGranteeOrOwner
    withinFirstThirtyDays : Prop) : Prop :=
  c.sectionApplies "267" ∧ section261Revocation ∧ formerGranteeOrOwner ∧ withinFirstThirtyDays

/-- Section 278. Two discretionary grounds for suspension or revocation. -/
def ministerMaySuspendOrRevoke (c : Context) (noncompliance unpaidDuesRoyaltiesOrRentalAtDueDate :
    Prop) : Prop :=
  c.sectionApplies "278" ∧ (noncompliance ∨ unpaidDuesRoyaltiesOrRentalAtDueDate)

/-- Section 281. Grounds and selected exceptions for revocation. -/
def ministerMayRevokeForDefectOrBreach (c : Context) (explorationWorkRefusedWithinThreeMonths
    excludedSection74Case mistake fraudOrMisrepresentation goodFaithBuyerRegisteredAtLeastOneYear
    leaseOrConcessionNoncompliance qualifyingConvictionInPrecedingFiveYears : Prop) : Prop :=
  c.sectionApplies "281" ∧ ((explorationWorkRefusedWithinThreeMonths ∧ ¬ excludedSection74Case) ∨
    mistake ∨ (fraudOrMisrepresentation ∧ ¬ goodFaithBuyerRegisteredAtLeastOneYear) ∨
    leaseOrConcessionNoncompliance ∨ qualifyingConvictionInPrecedingFiveYears)

/-- Section 282. Forward section 226 records at Minister's request. -/
def recordsMustBeForwarded (c : Context) (coveredRevokedRight ministerRequested : Prop) : Prop :=
  c.sectionApplies "282" ∧ coveredRevokedRight ∧ ministerRequested

/-- Section 284. Written notice, registrar copy and minimum observation period. -/
def preDecisionProcedureMet (c : Context) (statutoryWrittenNotice copySentToRegistrar : Prop)
    (observationDays : Nat) : Prop :=
  c.sectionApplies "284" ∧ statutoryWrittenNotice ∧ copySentToRegistrar ∧ 15 ≤ observationDays

/-- Section 286. Effective on enforceability. -/
def suspensionOrRevocationEffective (c : Context) (decisionEnforceable : Prop) : Prop :=
  c.sectionApplies "286" ∧ decisionEnforceable

/-- Section 287. Other ownership rights transferred by statutory deed preserved. -/
def thirdPartyRightPreservedFromMinisterialRevocation (c : Context) (otherOwnershipRight
    transferredToThirdPartyBySection361Deed : Prop) : Prop :=
  c.sectionApplies "287" ∧ otherOwnershipRight ∧ transferredToThirdPartyBySection361Deed

/-- Section 288. Waiting periods for land subject to covered revoked rights. -/
def revokedLandWaitingPeriodsMet (c : Context) (initialOpeningReached formerHolder
    additionalThirtyDaysElapsed : Prop) : Prop :=
  c.sectionApplies "288" ∧ (initialOpeningReached ∧ (formerHolder → additionalThirtyDaysElapsed))

/-- Section 290. Court of Québec referral for disputes about state-held rights. -/
def courtReferralRequired (c : Context) (disputeConcernsStateHeldRight : Prop) : Prop :=
  c.sectionApplies "290" ∧ disputeConcernsStateHeldRight

/-- Section 291. Written reasons and notification within 15 days. -/
def ministerialDecisionFormalitiesMet (c : Context) (coveredDecision written reasoned section424
    allAffectedHoldersNotified : Prop) (notificationDays : Nat) : Prop :=
  c.sectionApplies "291" ∧ (coveredDecision ∧ written ∧ reasoned ∧ notificationDays ≤ 15 ∧
    (section424 → allAffectedHoldersNotified))

/-- Section 292. Interested person receives case record on request before decision. -/
def recordCopyRequiredBeforeDecision (c : Context) (section291Decision interestedApplicant : Prop)
    : Prop :=
  c.sectionApplies "292" ∧ section291Decision ∧ interestedApplicant

/-- Section 293. Registered creditor notice for nonrenewal or revocation. -/
def creditorNoticeRequired (c : Context) (registeredSection13Paragraph3Creditor
    intentionNotToRenewOrToRevoke : Prop) : Prop :=
  c.sectionApplies "293" ∧ registeredSection13Paragraph3Creditor ∧ intentionNotToRenewOrToRevoke

/-- Section 294. Term suspended until enforceability. -/
def miningTermSuspended (c : Context) (refusalSuspensionOrRevocation decisionEnforceable : Prop) :
    Prop :=
  c.sectionApplies "294" ∧ refusalSuspensionOrRevocation ∧ ¬ decisionEnforceable

/-- Section 295. Eligible parties may contest before Court of Québec. -/
def personMayContest (c : Context) (partyToSection291Decision affectedHolderUnderSection424 :
    Prop) : Prop :=
  c.sectionApplies "295" ∧ (partyToSection291Decision ∨ affectedHolderUnderSection424)

/-- Section 296. Contestation suspends execution subject to court order. -/
def executionSuspendedByContestation (c : Context) (contestation courtDecidesOtherwise : Prop) :
    Prop :=
  c.sectionApplies "296" ∧ contestation ∧ ¬ courtDecidesOtherwise

/-- Section 297. Application served on Minister. -/
def contestationServiceMet (c : Context) (ministerServedWithApplication : Prop) : Prop :=
  c.sectionApplies "297" ∧ ministerServedWithApplication

/-- Section 298. Filing in one of the statutory districts within 30 days. -/
def contestationFilingMet (c : Context) (courtOfficeInQualifyingDistrict : Prop) (daysSinceReceipt
    : Nat) : Prop :=
  c.sectionApplies "298" ∧ courtOfficeInQualifyingDistrict ∧ daysSinceReceipt ≤ 30

/-- Section 299. Upon service Minister transmits decision record to court. -/
def recordMustBeForwardedToCourt (c : Context) (applicationServed : Prop) : Prop :=
  c.sectionApplies "299" ∧ applicationServed

/-- Section 300. Priority adjudication and evidentiary record. -/
def contestationHearingRequirementsMet (c : Context) (priorityHearingAndDecision
    basedOnRecordAndPartyEvidence : Prop) : Prop :=
  c.sectionApplies "300" ∧ priorityHearingAndDecision ∧ basedOnRecordAndPartyEvidence

/-- Section 301. Court rulemaking with Civil Procedure requirements. -/
def courtRulemakingAuthorized (c : Context) (necessaryForChapter civilProcedureArts63To65Followed
    : Prop) : Prop :=
  c.sectionApplies "301" ∧ necessaryForChapter ∧ civilProcedureArts63To65Followed

/-- Section 302. Designation by chief judge required. -/
def judgeHasSpecialJurisdiction (c : Context) (courtOfQuebecJudge chiefJudgeDesignated : Prop) :
    Prop :=
  c.sectionApplies "302" ∧ courtOfQuebecJudge ∧ chiefJudgeDesignated

/-- Section 303. Appeal with leave. -/
def appealPermitted (c : Context) (courtOfQuebecDecision leaveByCourtOfAppealJudge : Prop) : Prop
    :=
  c.sectionApplies "303" ∧ courtOfQuebecDecision ∧ leaveByCourtOfAppealJudge

/-- Section 304. Core ministerial reserve and withdrawal order authority. -/
def ministerMayReserveOrWithdraw (c : Context) (stateDomainMineral necessaryForPublicInterest
    ministerialOrder : Prop) : Prop :=
  c.sectionApplies "304" ∧ stateDomainMineral ∧ necessaryForPublicInterest ∧ ministerialOrder

/-- Section 304.0.1. Recognizes competent withdrawal or reserve under another Act. -/
def mineralReservedOrWithdrawnUnderOtherAct (c : Context) (stateDomainMineral
    competentDecisionUnderOtherAct statutoryMannerFollowed : Prop) : Prop :=
  c.sectionApplies "304.0.1" ∧ stateDomainMineral ∧ competentDecisionUnderOtherAct ∧
    statutoryMannerFollowed

/-- Section 304.1. Temporary suspension pending a qualifying decision. -/
def temporarySuspensionApplies (c : Context) (registeredBoundedNotice noticeDateReached
    coveredDecisionPending : Prop) : Prop :=
  c.sectionApplies "304.1" ∧ registeredBoundedNotice ∧ noticeDateReached ∧ coveredDecisionPending

/-- Section 304.1.1. Withdrawal in designated territory from registration. -/
def miningIncompatibleOrUrbanParcelWithdrawn (c : Context) (stateDomainMineral
    eligibleExplorationParcel planIdentifiesMiningIncompatibilityOrUrbanPerimeter noticeRegistered
    : Prop) : Prop :=
  c.sectionApplies "304.1.1" ∧ stateDomainMineral ∧ eligibleExplorationParcel ∧
    planIdentifiesMiningIncompatibilityOrUrbanPerimeter ∧ noticeRegistered

/-- Section 304.1.2. Municipal request for sand/gravel partial lifting. -/
def partialWithdrawalLiftAuthorized (c : Context) (localMunicipalRequest
    miningIncompatibleTerritory stateDomainMineral sandOrGravel : Prop) : Prop :=
  c.sectionApplies "304.1.2" ∧ localMunicipalRequest ∧ miningIncompatibleTerritory ∧
    stateDomainMineral ∧ sandOrGravel

/-- Section 304.1.3. Two paths for private-parcel withdrawal, including protected-right exceptions. -/
def privateParcelMineralWithdrawn (c : Context) (stateDomainMineral
    privateParcelOutsideUrbanPerimeter inForceRight timelyMapDesignation explorationRightEnded
    noQualifyingWorkSinceOctober1988 : Prop) : Prop :=
  c.sectionApplies "304.1.3" ∧ stateDomainMineral ∧ privateParcelOutsideUrbanPerimeter ∧ ((¬
    inForceRight ∧ ¬ timelyMapDesignation) ∨ (explorationRightEnded ∧
    noQualifyingWorkSinceOctober1988))

/-- Section 304.1.4. Requested withdrawal under prescribed conditions and registered notice. -/
def municipalityRequestedWithdrawalEffective (c : Context) (privateParcelStateMineral
    notAlreadyWithdrawn prescribedRequirements metRegionalRequest noticeRegistered : Prop) : Prop
    :=
  c.sectionApplies "304.1.4" ∧ privateParcelStateMineral ∧ notAlreadyWithdrawn ∧
    prescribedRequirements ∧ metRegionalRequest ∧ noticeRegistered

/-- Section 304.1.5. Municipal resolution and conditions for lifting or reinstatement. -/
def regionalMunicipalityMayRequestChange (c : Context) (eligibleWithdrawal resolution
    consultedLocalOrLocalRequested reinstatement : Prop) (moreThanTenYearsSinceLifting : Prop) :
    Prop :=
  c.sectionApplies "304.1.5" ∧ (eligibleWithdrawal ∧ resolution ∧ consultedLocalOrLocalRequested ∧
    (reinstatement → moreThanTenYearsSinceLifting))

/-- Section 304.1.6. Critical and strategic mineral designation by published order. -/
def mineralDesignationFormalitiesMet (c : Context) (criticalOrStrategicMineral ministerialOrder
    gazettePublished : Prop) : Prop :=
  c.sectionApplies "304.1.6" ∧ criticalOrStrategicMineral ∧ ministerialOrder ∧ gazettePublished

/-- Section 305. General or special delegation takes effect from publication or later specified date. -/
def delegationEffective (c : Context) (ministerialOrder gazettePublished : Prop) (publicationDate
    date : Nat) (laterDate : Option Nat) : Prop :=
  c.sectionApplies "305" ∧ ministerialOrder ∧ gazettePublished ∧ publicationDate ≤ date ∧
    laterDate.getD publicationDate ≤ date

/-- Section 305.1. Consultation, classification boundaries and Gazette notice. -/
def geologicalSiteClassificationFormalitiesMet (c : Context) (requiredConsultations
    boundariesEstablished gazetteNoticePublished : Prop) : Prop :=
  c.sectionApplies "305.1" ∧ requiredConsultations ∧ boundariesEstablished ∧
    gazetteNoticePublished

/-- Section 305.2. Extension or declassification after consultation. -/
def geologicalSiteBoundaryChangeAuthorized (c : Context) (environmentMinisterConsulted
    extendBoundaries groundsNoLongerExist : Prop) : Prop :=
  c.sectionApplies "305.2" ∧ environmentMinisterConsulted ∧ (extendBoundaries ∨
    groundsNoLongerExist)

/-- Section 305.3. Measures needed to develop or preserve classified sites. -/
def geologicalSiteMeasureAuthorized (c : Context) (classifiedSite
    necessaryForDevelopmentOrPreservation : Prop) : Prop :=
  c.sectionApplies "305.3" ∧ classifiedSite ∧ necessaryForDevelopmentOrPreservation

/-- Section 305.4. Prior agreement for protected-site actions on private property. -/
def privateSitePriorAgreementRequirementMet (c : Context) (privateSite coveredAction
    ownerAgreementBeforeAction : Prop) : Prop :=
  c.sectionApplies "305.4" ∧ privateSite ∧ coveredAction ∧ ownerAgreementBeforeAction

/-- Section 305.5. Registered agreement binds subsequent acquirers. -/
def geologicalSiteAgreementBindsAcquirer (c : Context) (section3054Agreement
    landRegisterRegistration subsequentAcquirer : Prop) : Prop :=
  c.sectionApplies "305.5" ∧ section3054Agreement ∧ landRegisterRegistration ∧ subsequentAcquirer

/-- Section 305.6. Serious-risk access order limited to one year per period. -/
def accessOrderAuthorized (c : Context) (coveredMiningRoadOrStateLand
    ministerDeterminesSeriousSafetyRisk : Prop) (periodYears : Nat) : Prop :=
  c.sectionApplies "305.6" ∧ coveredMiningRoadOrStateLand ∧ ministerDeterminesSeriousSafetyRisk ∧
    periodYears ≤ 1

/-- Section 305.7. Emergency statutory measures and territorial/community impacts. -/
def emergencyMeasureAuthorized (c : Context) (emergencyOrImpossibleCompliance measureNecessary
    territorialAndCommunityImpactsConsidered : Prop) (publicationMet : Prop) : Prop :=
  c.sectionApplies "305.7" ∧ emergencyOrImpossibleCompliance ∧ measureNecessary ∧
    territorialAndCommunityImpactsConsidered ∧ publicationMet

/-- Section 306. Regulation under a statutory head of power. -/
def miningRegulationAuthorized (c : Context) (governmentRegulation statutoryHeadOfPower : Prop) :
    Prop :=
  c.sectionApplies "306" ∧ governmentRegulation ∧ statutoryHeadOfPower

/-- Section 306.1. Maximum registration fee may be set per instrument. -/
def maxRegistrationFeePerInstrumentPermitted (c : Context) (feeUnderSection306Paragraph1 : Prop) :
    Prop :=
  c.sectionApplies "306.1" ∧ feeUnderSection306Paragraph1

/-- Section 306.2. Granting or holding conditions may vary by class of person. -/
def grantConditionsMayVaryByClass (c : Context) (conditionsUnderSection306Paragraph11 : Prop) :
    Prop :=
  c.sectionApplies "306.2" ∧ conditionsUnderSection306Paragraph11

/-- Section 307. Selected exploration fee variation grounds. -/
def exclusiveExplorationFeesMayVary (c : Context) (coveredExclusiveExplorationFee
    qualifyingAreaRegionOrTiming : Prop) : Prop :=
  c.sectionApplies "307" ∧ coveredExclusiveExplorationFee ∧ qualifyingAreaRegionOrTiming

/-- Section 308. Selected mining lease and concession charge variation grounds. -/
def miningLeaseFeesMayVary (c : Context) (coveredLeaseOrConcessionCharge
    qualifyingAreaTenureSurfaceOrSubstance : Prop) : Prop :=
  c.sectionApplies "308" ∧ coveredLeaseOrConcessionCharge ∧ qualifyingAreaTenureSurfaceOrSubstance

/-- Section 309. Selected variation grounds for surface-mineral leases. -/
def surfaceLeaseTermsMayVary (c : Context) (coveredSurfaceMineralLease
    qualifyingExclusivityOrRentalFactor : Prop) : Prop :=
  c.sectionApplies "309" ∧ coveredSurfaceMineralLease ∧ qualifyingExclusivityOrRentalFactor

/-- Section 251.2. Notice follows a suspension decision as soon as possible. -/
def surfaceSuspensionNoticeMeetsRequirements (c : Context)
    (notifiedAffectedPersonAsSoonAsPossible writtenReasons remedyMeasuresSpecified : Prop) : Prop :=
  c.sectionApplies "251.2" ∧ notifiedAffectedPersonAsSoonAsPossible ∧ writtenReasons ∧
    remedyMeasuresSpecified

def surfaceOperationResumptionRequired (c : Context)
    (inspectorDeterminesSituationRemedied : Prop) : Prop :=
  c.sectionApplies "251.2" ∧ inspectorDeterminesSituationRemedied

def surfaceSuspensionReviewTimely (c : Context) (affectedPerson : Prop)
    (notificationDays : Nat) : Prop :=
  c.sectionApplies "251.2" ∧ affectedPerson ∧ notificationDays ≤ 10

/-- Section 288. Day 31 opens at 09:00 local time, expressed in minutes past midnight. -/
def section288InitialOpening (c : Context) (elapsedDays localMinutes : Nat) : Prop :=
  c.sectionApplies "288" ∧ (31 < elapsedDays ∨ (elapsedDays = 31 ∧ 540 ≤ localMinutes))

end QuebecLaw.MiningAct.Provisions349To435
