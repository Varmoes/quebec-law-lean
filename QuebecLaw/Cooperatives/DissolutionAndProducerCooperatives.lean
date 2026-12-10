import Std

namespace QuebecLaw.Cooperatives.DissolutionAndProducerCooperatives

/-- Section 185.1.6. Use the registrar's deposit date for cessation of effect. -/
def priorWindingUpNoticeCeasesAt (noticeOfResolutionAndApprovalDeposited : Option Nat) :
    Option Nat :=
  noticeOfResolutionAndApprovalDeposited

/-- Section 185.1.7. -/
def priorDirectorsMayResume (windingUpDiscontinued mostRecentDirectorsConsent : Prop) : Prop :=
  windingUpDiscontinued ∧ mostRecentDirectorsConsent

def memberMayCallVacancyMeeting (belowBylawBoardSize liquidatorFailedToCall : Prop) : Prop :=
  belowBylawBoardSize ∧ liquidatorFailedToCall

def windingUpResumes (ninetyDayPeriodElapsed bylawBoardSizeWasAttainedWithinPeriod : Prop) : Prop :=
  ninetyDayPeriodElapsed ∧ ¬ bylawBoardSizeWasAttainedWithinPeriod

/-- Section 185.2. Amount in dollars. -/
def mayWindUpWithoutAppointedLiquidator (assets : Nat) : Prop := assets ≤ 50000

def simplifiedPlanSubmissionComplies (boardPreparedDisposalPlan specialMeetingCalledAndPlanPresented :
    Prop) : Prop :=
  boardPreparedDisposalPlan ∧ specialMeetingCalledAndPlanPresented

/-- Section 185.3. -/
def simplifiedWindingUpVotePasses (votesCast votesInFavour : Nat) : Prop :=
  0 < votesCast ∧ votesInFavour ≤ votesCast ∧ 3 * votesCast ≤ 4 * votesInFavour

def simplifiedWindingUpDirectorsComplied (assumedSections183_7To183_11Tasks
    sentNoticeAndDispositionReport directorDesignatedForRecords : Prop) : Prop :=
  assumedSections183_7To183_11Tasks ∧ sentNoticeAndDispositionReport ∧ directorDesignatedForRecords

/-- Section 185.4. -/
def simplifiedDissolutionEffectiveDate (registerEntryOfReportProduction : Option Nat) : Option Nat :=
  registerEntryOfReportProduction

/-- Section 185.4.1. -/
def designatedDirectorMustRetainBooksAndRegisters (withinFiveYearsAfterWindingUpClosed
    requiredAsEvidenceInProceeding : Prop) : Prop :=
  withinFiveYearsAfterWindingUpClosed ∨ requiredAsEvidenceInProceeding

/-- Section 185.5. -/
def ministerMayRequireComplianceProgramAndImplementationReport
    (foundLegalNonComplianceOnReviewOfInspectionOrAnnualReport : Prop) : Prop :=
  foundLegalNonComplianceOnReviewOfInspectionOrAnnualReport

/-- Section 186, excluding repealed subparagraph 5. -/
inductive DissolutionGround where
  | membershipBelowFounderMinimum | requestedMaterialNotSent | annualMeetingNotHeldInTime
  | annualReportNotSentInTime | complianceProgramDefaultUnderSection188
  | eligibleRequestNoOrganizationMeeting

def groundsForMinisterialDissolution (_ground : DissolutionGround)
    (factsEstablishStatutoryGround : Prop) : Prop :=
  factsEstablishStatutoryGround

/-- Section 187. Other routes are governed by their own conditions. -/
def ordinaryNoticeProcedureApplies : DissolutionGround → Bool
  | .complianceProgramDefaultUnderSection188 | .eligibleRequestNoOrganizationMeeting => false
  | _ => true

def ordinaryDefaultDissolutionPermitted (ground : DissolutionGround)
    (noticeOfDefaultAndPenaltyGiven failedToRemedyWithinSixtyDays : Prop) : Prop :=
  ordinaryNoticeProcedureApplies ground = true ∧ noticeOfDefaultAndPenaltyGiven ∧
    failedToRemedyWithinSixtyDays

/-- Section 188. -/
def complianceDefaultDissolutionPermitted (programMissingOrNotImplementedAsRequired
    noticeOfDefaultAndPenaltyGiven failedToRemedyWithinSixtyDays
    ministerRequestedContinuanceWithinSpecifiedTime : Prop) : Prop :=
  programMissingOrNotImplementedAsRequired ∧ noticeOfDefaultAndPenaltyGiven ∧
    failedToRemedyWithinSixtyDays ∧ ministerRequestedContinuanceWithinSpecifiedTime

def generalReservePaymentOwingAfterContinuance (generalReserveAtLastFiscalYearEnd : Nat) : Nat :=
  generalReserveAtLastFiscalYearEnd

/-- Section 189. -/
inductive DissolutionRegistryDocument where
  | requestUnderSection186Paragraph2 | noticeUnderSection187 | noticeUnderSection188

def registryTransmissionComplies (_document : DissolutionRegistryDocument)
    (ministerSentCopy registrarDeposited : Prop) : Prop :=
  ministerSentCopy ∧ registrarDeposited

/-- Section 189.1. -/
def remediedDefaultNoticeRequired (cooperativeProvesRemedyToMinister : Prop) : Prop :=
  cooperativeProvesRemedyToMinister

/-- Section 190. -/
def ministerialDissolutionEffectiveDate (registrarDepositDate : Option Nat) : Option Nat :=
  registrarDepositDate

def dissolvedCooperativeDeemedToContinue (purposeCompletingJudicialOrAdministrativeProceeding :
    Prop) : Prop :=
  purposeCompletingJudicialOrAdministrativeProceeding

/-- Section 191. -/
inductive LiquidatorRole where
  | ministerDesignated | revenueMinister
  deriving DecidableEq

def applicableLiquidatorRole (ministerDesignatedOne : Bool) : LiquidatorRole :=
  if ministerDesignatedOne then .ministerDesignated else .revenueMinister

def unclaimedPropertyActSection24Applies : Bool := false

/-- Section 191.0.1. Subject to this Act and necessary modifications. -/
def civilCodeWindingUpArticlesApplicable (article : Nat) : Prop := 359 ≤ article ∧ article ≤ 364

/-- Section 191.1. Monetary amounts share a common unit. The comparison in
paragraph 2(b) concerns only other offers with the required destination. -/
def housingOfferMeetsPriceAlternative (offer municipalAssessment appraisedMarketValue : Nat)
    (higherThanOtherQualifyingDestinationOffers : Prop) : Prop :=
  min municipalAssessment appraisedMarketValue ≤ offer ∨
    higherThanOtherQualifyingDestinationOffers

def mayAcceptLowerHousingOffer (housingCooperativeWindingUp qualifyingImmovable
    councilReceivedSummaryOfEveryOffer preservesOrConfersSocialOrCommunityDestination
    priceAlternativeMet councilAgreedOrDidNotObjectWithinFifteenDays : Prop) : Prop :=
  housingCooperativeWindingUp ∧ qualifyingImmovable ∧ councilReceivedSummaryOfEveryOffer ∧
    preservesOrConfersSocialOrCommunityDestination ∧ priceAlternativeMet ∧
    councilAgreedOrDidNotObjectWithinFifteenDays

/-- Section 192. -/
inductive AgriculturalRecipient where
  | anotherAgriculturalCooperative | governmentDesignatedAgriculturalFederation

inductive ResidualAssetsRecipient where
  | quebecCooperationAndMutualityCouncil
  | agriculturalRecipient (selection : AgriculturalRecipient)

def residualAssetsRecipient (isAgriculturalCooperative : Bool)
    (ministerAgriculturalSelection : Option AgriculturalRecipient) : Option ResidualAssetsRecipient :=
  if isAgriculturalCooperative then ministerAgriculturalSelection.map .agriculturalRecipient
  else some .quebecCooperationAndMutualityCouncil

/-- Section 193. -/
def dissolutionRevocationComplies (interestedPersonRequested ministerConditionsMet
    noticeSentAndDeposited impairsProtectedAcquiredRights : Prop) : Prop :=
  interestedPersonRequested ∧ ministerConditionsMet ∧ noticeSentAndDeposited ∧
    ¬ impairsProtectedAcquiredRights

/-- Section 193.0.1. -/
def titleIApplicableWithAdaptations (governedByCurrentTitle inconsistentWithCurrentTitle : Prop) :
    Prop :=
  governedByCurrentTitle ∧ ¬ inconsistentWithCurrentTitle

/-- Section 193.1. -/
def isProducersCooperative (membersAreSection193_2Producers
    principalObjectProvidesGoodsAndServicesNecessaryToMembersProfessionOrEnterprise : Prop) : Prop :=
  membersAreSection193_2Producers ∧
    principalObjectProvidesGoodsAndServicesNecessaryToMembersProfessionOrEnterprise

/-- Section 193.2. -/
def isStatutoryProducer (providesServicesOrProducesGoodsProfessionallyOrInBusiness
    aimsToEarnLivelihoodOrPrincipalProfessionalOrBusinessIncome : Prop) : Prop :=
  providesServicesOrProducesGoodsProfessionallyOrInBusiness ∧
    aimsToEarnLivelihoodOrPrincipalProfessionalOrBusinessIncome

/-- Section 193.2.1. -/
def sufficientProducerCooperativeFounders (founders : Nat) : Prop := 3 ≤ founders

/-- Section 193.3. -/
inductive SupplementaryMemberCondition where
  | admission | expulsion | suspension

def supplementaryMemberConditionMayApply (_kind : SupplementaryMemberCondition)
    (providedByBylaw : Prop) : Prop :=
  providedByBylaw

/-- Section 193.4. -/
def producerTrialPeriodComplies (months : Nat)
    (authorizedByBylaw producerTreatedAsAuxiliaryMember section52BylawAdopted : Prop) : Prop :=
  months ≤ 12 ∧ authorizedByBylaw ∧ producerTreatedAsAuxiliaryMember ∧ section52BylawAdopted

/-- Section 194. -/
def isAgriculturalCooperative (principalObjectConcernsAgricultureOrRelatedActivities
    principalObjectSuppliesGoodsOrServicesForSuchActivities
    principalObjectConcernsHandlingOrOtherCoveredOperationsForRelatedProduce : Prop) : Prop :=
  principalObjectConcernsAgricultureOrRelatedActivities ∨
    principalObjectSuppliesGoodsOrServicesForSuchActivities ∨
    principalObjectConcernsHandlingOrOtherCoveredOperationsForRelatedProduce

/-- Section 196. -/
def agriculturalFounderEligible (applicantIsAgriculturalProducer : Prop) : Prop :=
  applicantIsAgriculturalProducer

/-- Section 197. -/
def agriculturalDivisionElectionComplies (electionIndicatedInArticles : Prop) : Prop :=
  electionIndicatedInArticles

/-- Section 200. -/
def agriculturalMembershipComplies (agriculturalProducer founder appliedAndAdmittedByBoard
    subscribedAndPaidRequiredShares undertookToObserveBylaws marketingCooperative
    madeRequiredDeliveryOrSalesUndertaking : Prop) : Prop :=
  agriculturalProducer ∧ (founder ∨ appliedAndAdmittedByBoard) ∧
    subscribedAndPaidRequiredShares ∧ undertookToObserveBylaws ∧
    (marketingCooperative → madeRequiredDeliveryOrSalesUndertaking)

/-- Section 202. -/
def agriculturalCooperativeMayRepayCommonShares (memberOrAuxiliaryMember diedResignedOrExpelled :
    Prop) : Prop :=
  memberOrAuxiliaryMember ∧ diedResignedOrExpelled

/-- Section 203. -/
def agriculturalEntityRepresentativeQualifies (involvedInRepresentedEntitysAgriculturalOperations :
    Prop) : Prop :=
  involvedInRepresentedEntitysAgriculturalOperations

end QuebecLaw.Cooperatives.DissolutionAndProducerCooperatives
