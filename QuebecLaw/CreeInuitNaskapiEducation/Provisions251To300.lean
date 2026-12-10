import Std

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions251To300

/-- I-14, s. 210. -/
def evasiveEmploymentNoticeOrAgreement (verifiedApplicableVersion : Prop)
    (coveredNoticeOrAgreement purposeToEvadeSchoolLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredNoticeOrAgreement ∧ purposeToEvadeSchoolLaw)

/-- I-14, s. 211. -/
def pedagogicalNonrenewalNotice (verifiedApplicableVersion : Prop)
    (coveredEmployee doesNotIntendToContinue gaveWrittenNoticeToCommissioners : Prop) (daysBeforeExpiry : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmployee → doesNotIntendToContinue → gaveWrittenNoticeToCommissioners ∧ 60 ≤ daysBeforeExpiry)

/-- I-14, s. 212. -/
def pedagogicalTransfer (verifiedApplicableVersion : Prop)
    (coveredTransferDuringSchoolYear : Prop) (oldPay newPay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredTransferDuringSchoolYear ∧ oldPay ≤ newPay)

/-- I-14, s. 213. -/
def propertyOperationRequiringLoan (verifiedApplicableVersion : Prop)
    (coveredOperation requiresLoan priorMinisterialApproval : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOperation → requiresLoan → priorMinisterialApproval)

/-- I-14, s. 215. -/
def schoolCommunityAgreementScope (verifiedApplicableVersion : Prop)
    (byCommissioners servesSchoolOrCommunityPurpose compliesWithLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (byCommissioners ∧ servesSchoolOrCommunityPurpose ∧ compliesWithLaw)

/-- I-14, s. 216. -/
def schoolPropertyMinisterialApproval (verifiedApplicableVersion : Prop)
    (coveredDisposition isLease leaseExceedsOneYear ministerApproved : Prop) (marketValue annualRent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredDisposition → (1000 < marketValue ∨ (isLease ∧ (leaseExceedsOneYear ∨ 1200 < annualRent))) → ministerApproved)

/-- I-14, s. 217. -/
def schoolBoardLoanAuthority (verifiedApplicableVersion : Prop)
    (ministerAuthorized ministerialConditionsMet lawfulBorrowingMode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorized ∧ ministerialConditionsMet ∧ lawfulBorrowingMode)

/-- I-14, s. 220. -/
def legacySinkingFundBaseline (verifiedApplicableVersion : Prop)
    (issuedOrContractedOnOrBeforeJune30_1980 adequateInterestTax : Prop) (principal sinkingFundContribution : Nat) : Prop :=
  verifiedApplicableVersion ∧ (issuedOrContractedOnOrBeforeJune30_1980 ∧ adequateInterestTax ∧ principal ≤ 100 * sinkingFundContribution)

/-- I-14, s. 222. -/
def legacyBondDelivery (verifiedApplicableVersion : Prop)
    (loanContractedOnOrBeforeMarch7_1982 sealAffixed ministerialCertificateAffixed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (loanContractedOnOrBeforeMarch7_1982 ∧ sealAffixed ∧ ministerialCertificateAffixed)

/-- I-14, s. 224. -/
def regionalBoardMemberBondLiability (verifiedApplicableVersion : Prop)
    (regionalBoardIssue beforeJuly1_1980 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regionalBoardIssue ∧ beforeJuly1_1980)

/-- I-14, s. 225. -/
def schoolLoanSubsidyScope (verifiedApplicableVersion : Prop)
    (grantedByMinisterOnBehalfOfGovernment votedFunds coveredBoardLoan meetsTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (grantedByMinisterOnBehalfOfGovernment ∧ votedFunds ∧ coveredBoardLoan ∧ meetsTerms)

/-- I-14, s. 226. -/
def schoolAssessmentCharge (verifiedApplicableVersion : Prop)
    (unpaidAssessment payableByPropertyOwner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unpaidAssessment ∧ payableByPropertyOwner)

/-- I-14, s. 227. -/
def schoolTaxApportionmentScope (verifiedApplicableVersion : Prop)
    (qualifyingMunicipality ratepayer childOfOtherBeliefInAgeRange : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingMunicipality ∧ ratepayer ∧ childOfOtherBeliefInAgeRange)

/-- I-14, s. 231. -/
def distanceExemption (verifiedApplicableVersion : Prop)
    (ministerAuthorizedOrOrdered ratepayerDoesNotSendChildrenToSchool ownsUnoccupiedLot : Prop) (distanceMetres : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorizedOrOrdered ∧ ratepayerDoesNotSendChildrenToSchool ∧ ¬ ownsUnoccupiedLot ∧ 8000 < distanceMetres)

/-- I-14, s. 232. -/
def retirementPlanResolutionInForce (verifiedApplicableVersion : Prop)
    (coveredResolution ministerApproved registeredByRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredResolution ∧ ministerApproved ∧ registeredByRetraiteQuebec)

/-- I-14, s. 233. -/
def groupInsuranceResolutionInForce (verifiedApplicableVersion : Prop)
    (coveredResolution approvedByAMF approvedByMunicipalCommission approvedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredResolution ∧ approvedByAMF ∧ approvedByMunicipalCommission ∧ approvedByMinister)

/-- I-14, s. 234. -/
def feesProhibitedForChildren (verifiedApplicableVersion : Prop)
    (underJurisdiction requiredAdmissionUnder34 admittedUnderInterboardAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (underJurisdiction ∨ requiredAdmissionUnder34 ∨ admittedUnderInterboardAgreement)

/-- I-14, s. 235. -/
def schoolWorksAuthorization (verifiedApplicableVersion : Prop)
    (coveredBuildingRebuildingOrEnlargement plansPreviouslyApprovedOrFurnishedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredBuildingRebuildingOrEnlargement → plansPreviouslyApprovedOrFurnishedByMinister)

/-- I-14, s. 237. -/
def schoolBoardExpropriation (verifiedApplicableVersion : Prop)
    (necessaryImmovable ministerAuthorized schoolTaxExempt governmentAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (necessaryImmovable ∧ ministerAuthorized ∧ (schoolTaxExempt → governmentAuthorized))

/-- I-14, s. 238. -/
def schoolMunicipalityChangeOwnership (verifiedApplicableVersion : Prop)
    (territorialDivision municipalityWhereSchoolSituated religiousDissent majorityGroup : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((territorialDivision ∧ municipalityWhereSchoolSituated) ∨ (religiousDissent ∧ majorityGroup))

/-- I-14, s. 239. -/
def valuationThirdExpertReferral (verifiedApplicableVersion : Prop)
    (schoolAndSiteValueDisputed expertsDisagree jointlyChosenThirdExpert : Prop) : Prop :=
  verifiedApplicableVersion ∧ (schoolAndSiteValueDisputed → expertsDisagree → jointlyChosenThirdExpert)

/-- I-14, s. 240. -/
def judicialExpertAppointmentTrigger (verifiedApplicableVersion : Prop)
    (boardRequests districtMatchesSchool boardDefaultedFor30Days expertsFailToChooseThird : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardRequests ∧ districtMatchesSchool ∧ (boardDefaultedFor30Days ∨ expertsFailToChooseThird))

/-- I-14, s. 241. -/
def expertApplicationNotice (verifiedApplicableVersion : Prop)
    (allInterestedPartiesNotified timeAndPlaceGiven : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allInterestedPartiesNotified ∧ timeAndPlaceGiven)

/-- I-14, s. 242. -/
def expertRecusalGround (verifiedApplicableVersion : Prop)
    (groundUnderCCP202 groundUnderCCP237 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (groundUnderCCP202 ∨ groundUnderCCP237)

/-- I-14, s. 243. -/
def expertValuationDeclaration (verifiedApplicableVersion : Prop)
    (signedBeforeActing attachmentToReport compliesWithCCP235 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (signedBeforeActing ∧ attachmentToReport ∧ compliesWithCCP235)

/-- I-14, s. 244. -/
def replaceUnavailableExpert (verifiedApplicableVersion : Prop)
    (expertUnableUnwillingAbsentOrDisqualified sameAppointmentProcess : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expertUnableUnwillingAbsentOrDisqualified → sameAppointmentProcess)

/-- I-14, s. 245. -/
def noticeOfPropertyValuation (verifiedApplicableVersion : Prop)
    (partiesGivenTimeAndPlace : Prop) (daysOfNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (partiesGivenTimeAndPlace ∧ 8 ≤ daysOfNotice)

/-- I-14, s. 246. -/
def valuationAwardContents (verifiedApplicableVersion : Prop)
    (schoolAndLandValueFixed costsFixed partyLiableDesignated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (schoolAndLandValueFixed ∧ costsFixed ∧ partyLiableDesignated)

/-- I-14, s. 247. -/
def awardApportionmentAndCollection (verifiedApplicableVersion : Prop)
    (awardGiven promptlyApportioned promptlyCollected accountRendered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (awardGiven → promptlyApportioned ∧ promptlyCollected ∧ accountRendered)

/-- I-14, s. 248. -/
def separateSchoolAuthority (verifiedApplicableVersion : Prop)
    (byCommissioners withinMunicipality separateGirlsSchool : Prop) : Prop :=
  verifiedApplicableVersion ∧ (byCommissioners ∧ withinMunicipality ∧ separateGirlsSchool)

/-- I-14, s. 249. -/
def publicSchoolAdvantages (verifiedApplicableVersion : Prop)
    (religiousCommunitySchool placedUnderCommissionerManagement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (religiousCommunitySchool ∧ placedUnderCommissionerManagement)

/-- I-14, s. 250. -/
def schoolCensusInclusion (verifiedApplicableVersion : Prop)
    (requestedByMinister domiciledInRelevantArea : Prop) (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requestedByMinister ∧ domiciledInRelevantArea ∧ age ≤ 16)

/-- I-14, s. 252. -/
def censusDelegation (verifiedApplicableVersion : Prop)
    (commissionersEntrustPerson scopeIsRelevantMunicipalityOrPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionersEntrustPerson ∧ scopeIsRelevantMunicipalityOrPart)

/-- I-14, s. 253. -/
def schoolCensusTimeliness (verifiedApplicableVersion : Prop)
    (extensionAllowed : Prop) (daysUsed extendedLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((daysUsed ≤ 90) ∨ (extensionAllowed ∧ daysUsed ≤ extendedLimit))

/-- I-14, s. 254. -/
def schoolCensusFineRange (verifiedApplicableVersion : Prop)
    (coveredParentTutorOrGuardian refusedRequiredInformationOrDeclaredFalsely : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredParentTutorOrGuardian ∧ refusedRequiredInformationOrDeclaredFalsely ∧ 5 ≤ fineDollars ∧ fineDollars ≤ 25)

/-- I-14, s. 255. -/
def medicalExaminationAuthority (verifiedApplicableVersion : Prop)
    (commissionersProvideForPupilMedicalExamination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionersProvideForPupilMedicalExamination)

/-- I-14, s. 255.1. -/
def schoolBuildingInsuranceScope (verifiedApplicableVersion : Prop)
    (buildingOrOtherImmovable belongsToBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (buildingOrOtherImmovable ∧ belongsToBoard)

/-- I-14, s. 255.2. -/
def schoolChildcareAuthority (verifiedApplicableVersion : Prop)
    (schoolDay outsideTeachingPeriods childReceivesKindergartenOrElementaryServicesAtBoardSchool : Prop) : Prop :=
  verifiedApplicableVersion ∧ (schoolDay ∧ outsideTeachingPeriods ∧ childReceivesKindergartenOrElementaryServicesAtBoardSchool)

/-- I-14, s. 256. -/
def compulsoryAttendanceDay (verifiedApplicableVersion : Prop)
    (publicSchoolsOpen withinStatutorySchoolYearWindow : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicSchoolsOpen ∧ withinStatutorySchoolYearWindow)

/-- I-14, s. 257. -/
def schoolAttendanceRequirementSatisfied (verifiedApplicableVersion : Prop)
    (attendsBoardOrQuebecLawSchool receivesEffectiveHomeInstruction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (attendsBoardOrQuebecLawSchool ∨ receivesEffectiveHomeInstruction)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions251To300
