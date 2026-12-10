import Std.Internal.Rat

namespace QuebecLaw.HistoricalMiningAct.Provisions241To300

open Std.Internal (Rat)

/-- The applicable historical edition and any saving are verified for the case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 240. Revocation where applicable declaration or instrument was not filed within 180 days from September 15, 1982. -/
def rightsRevokedForFailureToFile (c : Context) (coveredSection239Right
    completeApplicableFilingWithin180Days : Prop) : Prop :=
  c.sectionApplies "240" ∧ coveredSection239Right ∧ ¬ completeApplicableFilingWithin180Days

/-- Section 240.1. Three-percent wellhead-value and five-percent annual-profit compensation branches. -/
def royaltyCompensation (c : Context) (revokedUnderSection237Or240 coveredSubstance : Prop)
    (petroleumGasOrAssociated : Bool) (verifiedBase royalty : Rat) : Prop :=
  c.sectionApplies "240.1" ∧ revokedUnderSection237Or240 ∧ coveredSubstance ∧ royalty =
    verifiedBase * (if petroleumGasOrAssociated then 3 / 100 else 5 / 100)

/-- Section 240.2. Nearest profits first over four years with no deduction for residual loss. -/
def royaltyLossCarryforwardEligible (c : Context) (lossUnderMiningDutiesAct
    earlierProfitsOffsetFirst : Prop) (yearsAfterLoss : Nat) : Prop :=
  c.sectionApplies "240.2" ∧ lossUnderMiningDutiesAct ∧ earlierProfitsOffsetFirst ∧ 1 ≤
    yearsAfterLoss ∧ yearsAfterLoss ≤ 4

/-- Section 240.3. Two royalty remittance deadlines. -/
def royaltyRemittanceTimely (c : Context) (operatorPaidMinister petroleumGasOrAssociated : Prop)
    (dayOfMonth : Nat) (section46DateMet : Prop) : Prop :=
  c.sectionApplies "240.3" ∧ operatorPaidMinister ∧ (petroleumGasOrAssociated → 1 ≤ dayOfMonth ∧
    dayOfMonth ≤ 25) ∧ (¬ petroleumGasOrAssociated → section46DateMet)

/-- Section 240.4. Publication notice and two-year claim window. -/
def royaltyClaimTimely (c : Context) (royaltyPayableAndNoticePublished revokedRightClaimant
    filedWithinTwoYearsOfLastPublication : Prop) : Prop :=
  c.sectionApplies "240.4" ∧ royaltyPayableAndNoticePublished ∧ revokedRightClaimant ∧
    filedWithinTwoYearsOfLastPublication

/-- Section 240.5. Judicial deposit with Finance Minister pending decision in a royalty dispute. -/
def disputedRoyaltyDepositRequired (c : Context) (rightOrRateDisputed : Prop) : Prop :=
  c.sectionApplies "240.5" ∧ rightOrRateDisputed

/-- Section 240.6. Special exploration licence required in the covered lands and substance categories. -/
def specialLicenceRequired (c : Context) (coveredExplorationOrDevelopment coveredLand
    notExcludedSubstance : Prop) : Prop :=
  c.sectionApplies "240.6" ∧ coveredExplorationOrDevelopment ∧ coveredLand ∧ notExcludedSubstance

/-- Section 240.7. Regulated application, issue and renewal requirements. -/
def specialLicenceRequirementsSetByRegulation (c : Context)
    (applicationFormOrContentsOrIssueOrRenewal requirementSetByRegulation : Prop) : Prop :=
  c.sectionApplies "240.7" ∧ applicationFormOrContentsOrIssueOrRenewal ∧
    requirementSetByRegulation

/-- Section 240.8. Exclusive licence entitlement within 180 days, based on qualifying preceding work or agreement. -/
def exclusiveLicenceEntitlement (c : Context) (formerRightHolder coveredExtent
    qualifyingWorkOrAgreementInTenYearPeriod : Prop) (daysFromSeptember1982 : Nat) : Prop :=
  c.sectionApplies "240.8" ∧ formerRightHolder ∧ coveredExtent ∧
    qualifyingWorkOrAgreementInTenYearPeriod ∧ daysFromSeptember1982 ≤ 180

/-- Section 240.9. Application information and evidentiary alternatives. -/
def specialLicenceApplicationComplete (c : Context) (identityAndAddress titleAndLandDesignation
    qualifyingReportOrWorkAgreementEvidence : Prop) : Prop :=
  c.sectionApplies "240.9" ∧ identityAndAddress ∧ titleAndLandDesignation ∧
    qualifyingReportOrWorkAgreementEvidence

/-- Section 240.10. Deemed incorporation into existing title with special exploration licence exception. -/
def revokedRightDeemedPartOfExistingTitle (c : Context) (revokedUnder237Or240
    withinClaimLicenceOrLease coveredBySpecialExplorationLicence : Prop) : Prop :=
  c.sectionApplies "240.10" ∧ revokedUnder237Or240 ∧ withinClaimLicenceOrLease ∧ ¬
    coveredBySpecialExplorationLicence

/-- Section 240.11. Recorder notice within 60 days and statutory right of contestation. -/
def revocationDeclarationNoticeTimely (c : Context) (section240Declaration
    gazetteNoticeAndContestationNotice : Prop) (daysFromReceipt : Nat) : Prop :=
  c.sectionApplies "240.11" ∧ section240Declaration ∧ gazetteNoticeAndContestationNotice ∧
    daysFromReceipt ≤ 60

/-- Section 240.12. Preserves covered special licences arising before September 15, 1982 for their original term. -/
def formerSpecialLicencePreserved (c : Context) (licenceFollowingPreSeptember15_1982Revocation
    withinOriginalTerm : Prop) : Prop :=
  c.sectionApplies "240.12" ∧ licenceFollowingPreSeptember15_1982Revocation ∧ withinOriginalTerm

/-- Section 241. Third-party surface ownership saved, including pre-March 24, 1937 grants. -/
def thirdPartySurfaceOwnershipPreserved (c : Context) (concessionRevoked
    thirdPartySurfaceOwnership : Prop) (grantDate : Nat) (statutoryAuthorization : Prop) : Prop :=
  c.sectionApplies "241" ∧ concessionRevoked ∧ thirdPartySurfaceOwnership ∧ (grantDate < 19370324
    ∨ statutoryAuthorization)

/-- Section 242. Professional survey qualification and departmental instructions for unsurveyed territory. -/
def officialSurveyQualificationMet (c : Context) (landSurveyor unsurveyedTerritory
    followedDepartmentInstructions : Prop) : Prop :=
  c.sectionApplies "242" ∧ landSurveyor ∧ (unsurveyedTerritory → followedDepartmentInstructions)

/-- Section 243. Requires compliance with statutory survey method. -/
def claimSurveyRequirementsMet (c : Context) (statutoryMethodComplianceVerified : Prop) : Prop :=
  c.sectionApplies "243" ∧ statutoryMethodComplianceVerified

/-- Section 244. Older boundary priority for contiguous claims. -/
def olderContiguousBoundaryControls (c : Context) (contiguousClaims olderClaimBoundary : Prop) :
    Prop :=
  c.sectionApplies "244" ∧ contiguousClaims ∧ olderClaimBoundary

/-- Section 245. Prior review of required staking documents. -/
def priorSurveyReviewMet (c : Context) (stakingNoticeReviewed accompanyingSketchOrPlanReviewed :
    Prop) : Prop :=
  c.sectionApplies "245" ∧ stakingNoticeReviewed ∧ accompanyingSketchOrPlanReviewed

/-- Section 246. Record, describe and certify discovered irregularities. -/
def surveyIrregularityDisclosureMet (c : Context) (potentialDisputeDiscovered
    recordedDescribedAndIncludedInCertificate : Prop) : Prop :=
  c.sectionApplies "246" ∧ (potentialDisputeDiscovered →
    recordedDescribedAndIncludedInCertificate)

/-- Section 247. Required survey certificate form. -/
def surveyCertificateFormMet (c : Context) (prescribedCertificationAndRemarks : Prop) : Prop :=
  c.sectionApplies "247" ∧ prescribedCertificationAndRemarks

/-- Section 248. Accepted survey remains authoritative until lapse or cancellation. -/
def surveyDescriptionStillControls (c : Context) (surveyUnderAct acceptedByMinister claimLapsed
    surveyCancelled : Prop) : Prop :=
  c.sectionApplies "248" ∧ surveyUnderAct ∧ acceptedByMinister ∧ ¬ claimLapsed ∧ ¬ surveyCancelled

/-- Section 249. Private land work requires consent or expropriation. -/
def privateLandWorkPermissionMet (c : Context) (coveredHolder workOnPrivateLand ownerConsent
    expropriation : Prop) : Prop :=
  c.sectionApplies "249" ∧ coveredHolder ∧ workOnPrivateLand ∧ (ownerConsent ∨ expropriation)

/-- Section 250. Necessary servitudes or property under distinct statutory purposes. -/
def privateLandExpropriationCategoryMet (c : Context) (exercisingPrivateMiningRights
    necessaryServitude landOrBuildingsNecessaryForExploitation : Prop) : Prop :=
  c.sectionApplies "250" ∧ exercisingPrivateMiningRights ∧ (necessaryServitude ∨
    landOrBuildingsNecessaryForExploitation)

/-- Section 251. Rights of way and necessary land use under listed mining purposes. -/
def operatorExpropriationPurposeMet (c : Context) (mineOperator
    coveredRightOfWayOrNecessaryLandUse : Prop) : Prop :=
  c.sectionApplies "251" ∧ mineOperator ∧ coveredRightOfWayOrNecessaryLandUse

/-- Section 252. Surveyor plan and engineering documents submitted before expropriation. -/
def expropriationSubmissionMet (c : Context) (surveyPlanSubmitted engineerPlansAndReportsSubmitted
    : Prop) : Prop :=
  c.sectionApplies "252" ∧ surveyPlanSubmitted ∧ engineerPlansAndReportsSubmitted

/-- Section 253. Government grant on petition after owner notice. -/
def governmentGrantFormalitiesMet (c : Context) (governmentGrant petition noticeToOwner : Prop) :
    Prop :=
  c.sectionApplies "253" ∧ governmentGrant ∧ petition ∧ noticeToOwner

/-- Section 254. Ministerial authorization and necessity for navigation works. -/
def navigationWorksAuthorityMet (c : Context) (mineOperator ministerAuthorized
    compliesWithOtherLaws necessaryTransportRoute : Prop) : Prop :=
  c.sectionApplies "254" ∧ mineOperator ∧ ministerAuthorized ∧ compliesWithOtherLaws ∧
    necessaryTransportRoute

/-- Section 255. Necessary water use subject to regulations and other users’ rights. -/
def miningWaterUsePermissionMet (c : Context) (mineOperator waterNeeded compliesWithRegulations
    preservesOtherRights : Prop) : Prop :=
  c.sectionApplies "255" ∧ mineOperator ∧ waterNeeded ∧ compliesWithRegulations ∧
    preservesOtherRights

/-- Section 256. Separate the petition for a grant from the procedure for setting its terms. -/
def diversionGrantEligible (c : Context) (petition coveredPlacerPurpose : Prop) : Prop :=
  c.sectionApplies "256" ∧ petition ∧ coveredPlacerPurpose

def diversionTermsMayBeSet (c : Context) (coveredGrant statutoryHearingAndInquiry : Prop) :
    Prop :=
  c.sectionApplies "256" ∧ coveredGrant ∧ statutoryHearingAndInquiry

/-- Section 257. Government-authorized drainage power to access minerals. -/
def ministerDrainageAuthorityMet (c : Context) (governmentAuthorized mineralAccessPurpose : Prop)
    : Prop :=
  c.sectionApplies "257" ∧ governmentAuthorized ∧ mineralAccessPurpose

/-- Section 258. Government permission and conditions for covered land beneath water. -/
def underwaterLandAuthorizationMet (c : Context) (governmentAuthorized
    holderUnderLakeOrWatercourse satisfiesConditions : Prop) : Prop :=
  c.sectionApplies "258" ∧ governmentAuthorized ∧ holderUnderLakeOrWatercourse ∧
    satisfiesConditions

/-- Section 259. Deposit and required public notice for underwater land works. -/
def waterworksNoticeRequirementsMet (c : Context) (certifiedPlansDeposited statutoryPublicPosting
    otherRequiredNotice : Prop) : Prop :=
  c.sectionApplies "259" ∧ certifiedPlansDeposited ∧ statutoryPublicPosting ∧ otherRequiredNotice

/-- Section 260. Plans and specifications submitted with application. -/
def waterworksApplicationSubmissionMet (c : Context) (plansAndSpecificationsSubmittedForApproval :
    Prop) : Prop :=
  c.sectionApplies "260" ∧ plansAndSpecificationsSubmittedForApproval

/-- Section 261. Thirty-day waiting period after deposit and notice. -/
def waterworksConsiderationAllowed (c : Context) (prescribedDepositAndNotice : Prop) (elapsedDays
    : Nat) : Prop :=
  c.sectionApplies "261" ∧ prescribedDepositAndNotice ∧ 30 ≤ elapsedDays

/-- Section 262. Injunction restriction for approved conforming works. -/
def waterworksInjunctionExcluded (c : Context) (authorizedUnder258
    conformsToApprovedPlansAndSpecifications : Prop) : Prop :=
  c.sectionApplies "262" ∧ authorizedUnder258 ∧ conformsToApprovedPlansAndSpecifications

/-- Section 263. Necessary property or rights with section 252 compliance. -/
def underwaterWorksExpropriationAvailable (c : Context) (authorizedUnder258
    necessaryPropertyOrRights section252RequirementsMet : Prop) : Prop :=
  c.sectionApplies "263" ∧ authorizedUnder258 ∧ necessaryPropertyOrRights ∧
    section252RequirementsMet

/-- Section 264. Approval and land tenure gates for public works. -/
def miningPublicWorksAuthorityMet (c : Context) (governmentApproved
    necessaryForMineExplorationOrOperation inPublicDomain otherLandPreviouslyAcquired : Prop) :
    Prop :=
  c.sectionApplies "264" ∧ governmentApproved ∧ necessaryForMineExplorationOrOperation ∧
    (inPublicDomain ∨ otherLandPreviouslyAcquired)

/-- Section 265. Plan transmission for reservation and applicable timber-holder notice. -/
def roadReservationNoticeMet (c : Context) (planSentToResourcesMinister timberHolderExists
    timberHolderNotified : Prop) : Prop :=
  c.sectionApplies "265" ∧ planSentToResourcesMinister ∧ (timberHolderExists →
    timberHolderNotified)

/-- Section 266. Mining-road designation for covered roads. -/
def miningRoadDesignationApplies (c : Context) (roadUnderDivision : Prop) : Prop :=
  c.sectionApplies "266" ∧ roadUnderDivision

/-- Section 267. Acquisition for listed road works, material lands or temporary passage. -/
def transportMinisterAcquisitionPurposeMet (c : Context) (section264Purpose
    coveredLandMaterialsOrTemporaryRight : Prop) : Prop :=
  c.sectionApplies "267" ∧ section264Purpose ∧ coveredLandMaterialsOrTemporaryRight

/-- Section 268. Land acquisition and additional authorization conditions for material and clearing powers. -/
def miningRoadMaterialAuthorityMet (c : Context) (coveredStatutoryMaterialOrClearing otherLand
    priorAcquisition publicTimberLicenceOutsideSiteAndRequiredClearing resourcesMinisterAuthorized
    : Prop) : Prop :=
  c.sectionApplies "268" ∧ coveredStatutoryMaterialOrClearing ∧ (otherLand → priorAcquisition) ∧
    (publicTimberLicenceOutsideSiteAndRequiredClearing → resourcesMinisterAuthorized)

/-- Section 269. Transport Minister permission for municipal closure. -/
def municipalClosureAllowed (c : Context) (coveredMunicipalRoadOrWork
    transportMinisterPermitsClosure : Prop) : Prop :=
  c.sectionApplies "269" ∧ coveredMunicipalRoadOrWork ∧ transportMinisterPermitsClosure

/-- Section 270. Resources Minister powers and Transport Minister approval for secondary roads. -/
def secondaryRoadPowersAssigned (c : Context) (governmentDesignatedSecondaryRoad
    transportMinisterApprovedPlansAndStandards : Prop) : Prop :=
  c.sectionApplies "270" ∧ governmentDesignatedSecondaryRoad ∧
    transportMinisterApprovedPlansAndStandards

/-- Section 271. Prohibition on specified harm absent authorization. -/
def wrongToOtherMiningOccupantProhibited (c : Context) (coveredHolderOrOperator
    harmByCoveredConduct divisionXXVAuthorized : Prop) : Prop :=
  c.sectionApplies "271" ∧ coveredHolderOrOperator ∧ harmByCoveredConduct ∧ ¬
    divisionXXVAuthorized

/-- Section 272. Prior approval of rejected materials system. -/
def rejectedMaterialsApprovalBeforeOperations (c : Context) (coveredOperator
    ministerApprovedSystemBeforeStart : Prop) : Prop :=
  c.sectionApplies "272" ∧ coveredOperator ∧ ministerApprovedSystemBeforeStart

/-- Section 273. Prescribed documents and plans for approval. -/
def rejectedMaterialsDocumentsProvided (c : Context)
    (prescribedDocumentsAndPlansProvidedToMinister : Prop) : Prop :=
  c.sectionApplies "273" ∧ prescribedDocumentsAndPlansProvidedToMinister

/-- Section 274. Written notice to prevent potential damage even after prior approval. -/
def damagePreventionNoticeAuthorized (c : Context) (ministerFindsPotentialDamage writtenNotice
    requiredPreventionWork : Prop) : Prop :=
  c.sectionApplies "274" ∧ ministerFindsPotentialDamage ∧ writtenNotice ∧ requiredPreventionWork

/-- Section 275. Written prevention notice for preapproval deposits. -/
def earlierDepositsNoticeAuthorized (c : Context) (depositsBeforeApproval
    ministerDeterminesNecessaryPrevention writtenNotice : Prop) : Prop :=
  c.sectionApplies "275" ∧ depositsBeforeApproval ∧ ministerDeterminesNecessaryPrevention ∧
    writtenNotice

/-- Section 276. Cessation and corrective work at operator expense after 90-day noncompliance. -/
def ministerMayOrderCessationForNoncompliance (c : Context) (writtenNotice noncomplianceContinues
    : Prop) (elapsedDays : Nat) : Prop :=
  c.sectionApplies "276" ∧ writtenNotice ∧ noncomplianceContinues ∧ 90 ≤ elapsedDays

/-- Section 277. Indemnity from party responsible for mining work. -/
def miningWorkIndemnityEntitlement (c : Context) (propertyDamagedOrRightsPrejudiced
    causedByMiningWork respondentResponsible : Prop) : Prop :=
  c.sectionApplies "277" ∧ propertyDamagedOrRightsPrejudiced ∧ causedByMiningWork ∧
    respondentResponsible

/-- Section 278. Written operational notice within ten days of commencement or covered resumption. -/
def operationsNoticeTimely (c : Context) (operationsBegun resumedAfterAtLeastSixMonths
    requiredWrittenContentsSent : Prop) (elapsedDays : Nat) : Prop :=
  c.sectionApplies "278" ∧ (operationsBegun ∨ resumedAfterAtLeastSixMonths) ∧
    requiredWrittenContentsSent ∧ elapsedDays ≤ 10

/-- Section 279. Immediate notice of listed changes or suspension. -/
def specifiedChangeNoticeRequired (c : Context)
    (coveredNoticeRecipientOperatorManagerChangeOrSuspension : Prop) : Prop :=
  c.sectionApplies "279" ∧ coveredNoticeRecipientOperatorManagerChangeOrSuspension

/-- Section 280. Annual report within first 25 days of January. -/
def annualOperationsDeclarationTimely (c : Context) (coveredOperatorOrContractor
    declarationForPriorCalendarYear : Prop) (filingMonth filingDay : Nat) : Prop :=
  c.sectionApplies "280" ∧ coveredOperatorOrContractor ∧ declarationForPriorCalendarYear ∧
    filingMonth = 1 ∧ 1 ≤ filingDay ∧ filingDay ≤ 25

/-- Section 281. Required current underground records and approved-scale plans. -/
def undergroundRecordsMustBeCurrent (c : Context) (coveredOperatorOrUndergroundExplorationHolder
    requiredApprovedScalePlansCurrent : Prop) : Prop :=
  c.sectionApplies "281" ∧ coveredOperatorOrUndergroundExplorationHolder ∧
    requiredApprovedScalePlansCurrent

/-- Section 282. February 1 deadline for plans of workings as of prior December 31. -/
def annualUndergroundPlansDelivered (c : Context) (mineHasUndergroundWorkings
    completePlansOrCertifiedCopies : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "282" ∧ mineHasUndergroundWorkings ∧ completePlansOrCertifiedCopies ∧ monthDay
    ≤ 201

/-- Section 283. Required certified plans within two months after qualifying suspension. -/
def suspensionPlansDelivered (c : Context) (workSuspendedAtLeastOneMonth
    certifiedCurrentPlansForwardedWithinTwoMonths : Prop) : Prop :=
  c.sectionApplies "283" ∧ workSuspendedAtLeastOneMonth ∧
    certifiedCurrentPlansForwardedWithinTwoMonths

/-- Section 284. Confidentiality and ministerial exception. -/
def furnishedPlansConfidential (c : Context) (coveredPlansAndSurveys ministerDecidesOtherwise :
    Prop) : Prop :=
  c.sectionApplies "284" ∧ coveredPlansAndSurveys ∧ ¬ ministerDecidesOtherwise

end QuebecLaw.HistoricalMiningAct.Provisions241To300
