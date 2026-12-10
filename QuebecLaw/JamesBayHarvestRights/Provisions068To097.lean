import QuebecLaw.JamesBayHarvestRights.Renewal2025

namespace QuebecLaw.JamesBayHarvestRights.Provisions068To097

-- Sections 46–50. Dates use the numeric encoding YYYYMMDD.
def historicCampOperationTermEnd : Nat := 19851110

def historicCampTransferDue (coveredTerm mistassiniCorporationRequested : Prop) : Prop :=
  coveredTerm ∧ mistassiniCorporationRequested

def incumbentOutfitterCancellationGate (qualifyingOutfitterAt1975Cutoff
    applicableOperatingOffence committeeRecommendsUnsuitable : Prop) : Prop :=
  qualifyingOutfitterAt1975Cutoff ∧ (applicableOperatingOffence ∨ committeeRecommendsUnsuitable)

/-- The five-year renewal noted in both archived editions (O.C. 1446-2025).
    This models the latest archived interval, from November 10, 2024 up to
    the fifth anniversary. -/
def latestEstablishmentFirstRefusalWindow (date : Nat) : Prop :=
  Renewal2025.withinRenewedPeriod date

def establishmentFirstRefusalApplies (date : Nat)
    (categoryIII coveredEstablishmentAndOperation entitledIndigenousParty : Prop) : Prop :=
  latestEstablishmentFirstRefusalWindow date ∧ categoryIII ∧ coveredEstablishmentAndOperation ∧
    entitledIndigenousParty

def tenApplicationGroupCompliance (nonIndigenousApplicationsLeftUnexercised : Nat) : Prop :=
  3 ≤ nonIndigenousApplicationsLeftUnexercised ∧ nonIndigenousApplicationsLeftUnexercised ≤ 10

def capeJonesExclusiveRightBars (withinDesignatedArea outfittingOrFacilityOwnership isCree : Prop) :
    Prop :=
  withinDesignatedArea ∧ outfittingOrFacilityOwnership ∧ ¬ isCree

-- Sections 50.1–51.7
def transferFirstRefusalClassified (termYears includingCompellableRenewalsYears : Nat)
    (directOrIndirectOwnershipTransfer effectiveControlChange equivalentManagementOrLease
      section502Exception : Prop) : Prop :=
  ¬ section502Exception ∧ (directOrIndirectOwnershipTransfer ∨ effectiveControlChange ∨
    (equivalentManagementOrLease ∧ 4 < termYears + includingCompellableRenewalsYears))

inductive ExemptTransferClass
  | succession | qualifyingRelative | securityOnly | whollyOwnedIncorporation
  | whollyOwnedUnincorporation | qualifyingMerger | directParentOrSubsidiaryOrLowerSubsidiary
  | transferorIndirectSubsidiaryOfTransferee | sharedParentGroup | qualifyingNonprofit
  deriving DecidableEq

def transferExemptionParagraph : ExemptTransferClass → Nat
  | .succession => 1
  | .qualifyingRelative => 2
  | .securityOnly => 3
  | .whollyOwnedIncorporation => 4
  | .whollyOwnedUnincorporation => 5
  | .qualifyingMerger => 6
  | .directParentOrSubsidiaryOrLowerSubsidiary => 7
  | .transferorIndirectSubsidiaryOfTransferee => 8
  | .sharedParentGroup => 9
  | .qualifyingNonprofit => 10

def ordinaryTransferApplicationRequired (subjectToFirstRefusal courtOrInsolvencySale
    creditorRealizingSecurity : Prop) : Prop :=
  subjectToFirstRefusal ∧ ¬ (courtOrInsolvencySale ∨ creditorRealizingSecurity)

def applicationRoutingComplies (submittedToMinister copyForwardedToCommittee
    committeeReviewedAndRecommended : Prop) : Prop :=
  submittedToMinister ∧ copyForwardedToCommittee ∧ committeeReviewedAndRecommended

def acceptanceNoticeRequired (ministerAcceptsCommitteeRecommendation renewalApplication : Prop) :
    Prop :=
  ministerAcceptsCommitteeRecommendation ∧ ¬ renewalApplication

def applicationFirstRefusalLapses (responsePeriodExpired timelyReply declaresNoIntent : Prop) :
    Prop :=
  (responsePeriodExpired ∧ ¬ timelyReply) ∨ declaresNoIntent

def selectedOperatorIssuanceRequired (writtenIntentWithinFourMonths justCauseToWithhold : Prop) :
    Prop :=
  writtenIntentWithinFourMonths ∧ ¬ justCauseToWithhold

def mixedOperationAssetsOnly (coveredTransfer encompassesNonOutfittingAssets : Prop) : Prop :=
  coveredTransfer ∧ encompassesNonOutfittingAssets

def allInterestsMustTransfer (coveredPartialEquityTransfer rightExercised : Prop) : Prop :=
  coveredPartialEquityTransfer ∧ rightExercised

def saleTransferApplicationComplies (daysAfterSale : Nat) (acquirerFiledUnderSection51 : Prop) :
    Prop :=
  daysAfterSale ≤ 60 ∧ acquirerFiledUnderSection51

def judicialSaleAmountNumerator (salePrice costs : Nat) : Nat := 110 * (salePrice + costs)

def judicialSaleAmountDenominator : Nat := 100

def creditorTransferApplicationComplies (daysAfterTransfer : Nat) (creditorFiledUnderSection51 :
    Prop) : Prop :=
  daysAfterTransfer ≤ 60 ∧ creditorFiledUnderSection51

def transferValuationProcessApplies (caseUnderSections511To514 : Prop) : Prop :=
  caseUnderSections511To514

def cashPaymentComplies (daysAfterCommitteeInformed : Nat)
    (coveredPayment termsAgreed paidCash : Prop) : Prop :=
  coveredPayment → ¬ termsAgreed → daysAfterCommitteeInformed ≤ 30 ∧ paidCash

def ministerMustAppointEvaluator (requestMade specifiedValuationDispute : Prop) : Prop :=
  requestMade ∧ specifiedValuationDispute

-- Sections 51.8–51.18
def noncompliantTransferNoticeRequired (ministerBelievesViolationOrFalseDeclaration : Prop) : Prop :=
  ministerBelievesViolationOrFalseDeclaration

def cancellationAfterNoticePermitted (noncomplianceWithinNoticePeriod licenceHolderHeardOrOffered :
    Prop) : Prop :=
  noncomplianceWithinNoticePeriod ∧ licenceHolderHeardOrOffered

def cancellationDecisionComplies (written reasons registeredMail : Prop) : Prop :=
  written ∧ reasons ∧ registeredMail

def cancellationContestTimely (daysAfterReceipt : Nat) : Prop := daysAfterReceipt ≤ 30

def cancellationExecutionSuspended (contested courtOrdersProvisionalExecution : Prop) : Prop :=
  contested ∧ ¬ courtOrdersProvisionalExecution

def cancellationContestFilingComplies (filedInProperCourtOfQuebecDistrict servedMinister
    servedInterestedIndigenousParty : Prop) : Prop :=
  filedInProperCourtOfQuebecDistrict ∧ servedMinister ∧ servedInterestedIndigenousParty

def ministerMustTransmitCancellationRecord (applicationReceived : Prop) : Prop :=
  applicationReceived

def alternateCancellationHearingVenueAvailable (partyConsent chiefPlaceQuebecOrMontreal : Prop) :
    Prop :=
  partyConsent ∧ chiefPlaceQuebecOrMontreal

def cancellationContestProcedureComplies (heardByPreference decisionFinalWithoutAppeal : Prop) :
    Prop :=
  heardByPreference ∧ decisionFinalWithoutAppeal

def cancellationEvidenceBasisComplies (ministerialRecordUsed additionalEvidenceOffered
    consideredAdditionalEvidence : Prop) : Prop :=
  ministerialRecordUsed ∧ (additionalEvidenceOffered → consideredAdditionalEvidence)

def cancellationProcedureRulemakingAvailable (t16ProcessFollowed implementsSections5111To5116 :
    Prop) : Prop :=
  t16ProcessFollowed ∧ implementsSections5111To5116

def newLicenceSameSiteAssetTransferRequired (cancelled newLicenceThirdPartySameSite
    assetsAtSiteUsedForOperation : Prop) : Prop :=
  cancelled ∧ newLicenceThirdPartySameSite ∧ assetsAtSiteUsedForOperation

-- Sections 52–53.1
def unreasonableApplicationRefusalProhibited (committeeRecommendsAcceptance coveredCategory
    section40Consent refusalUnreasonable : Prop) : Prop :=
  committeeRecommendsAcceptance ∧ coveredCategory ∧ section40Consent ∧ refusalUnreasonable

def ministerMustSetRequiredProcedure (necessaryToGiveEffectToSections51And52 : Prop) : Prop :=
  necessaryToGiveEffectToSections51And52

def historicSchedule7LicenceExemption (renewalOrTransfer existingAt19780131 inSchedule7Region :
    Prop) : Prop :=
  renewalOrTransfer ∧ existingAt19780131 ∧ inSchedule7Region

end QuebecLaw.JamesBayHarvestRights.Provisions068To097
