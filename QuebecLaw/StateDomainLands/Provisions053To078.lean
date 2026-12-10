namespace QuebecLaw.StateDomainLands.Provisions053To078

/-- Section 45. Calendar dates are ordered YYYYMMDD values for verified grant dates. -/
def shoreReserveWidthMillimetres (grantDate : Nat) (riverOrLakeShore nonNavigable : Bool) : Nat :=
  if !riverOrLakeShore || grantDate < 18840601 || 19871217 < grantDate then 0
  else if 19771222 ≤ grantDate then 60000
  else if 19700101 ≤ grantDate || nonNavigable then 60350
  else 0

/-- Section 46. Statutory reserve width on adjacent grants, with public works exception. -/
def borderReserveWidthMillimetres (grantDate : Nat)
    (adjacentCoveredBoundary publicWorksException : Bool) : Nat :=
  if !adjacentCoveredBoundary || publicWorksException || grantDate ≤ 19240215 then 0
  else if 19771222 < grantDate then 18000
  else 18288


/-- Section 40.0.1. Urban development transfer and prior municipal development plan. -/
def urbanTransferAuthorized
    (stateLandUnderMinister municipality urbanDevelopment gratuitousTransfer lettersPatentOrNotarialActInMinute planSubmittedBeforeTransfer specifiesProjectAndDemonstratesNeeds : Prop) : Prop :=
  stateLandUnderMinister ∧ municipality ∧ urbanDevelopment ∧ gratuitousTransfer ∧ lettersPatentOrNotarialActInMinute ∧ planSubmittedBeforeTransfer ∧ specifiesProjectAndDemonstratesNeeds

/-- Section 40.0.2. Restrictive clauses expire and urban transfer becomes irrevocable after 30 years. -/
def urbanTransferRestrictionsContinue
    (coveredUrbanTransfer restrictionsIncluded thirtyYearsExpired : Prop) : Prop :=
  coveredUrbanTransfer ∧ restrictionsIncluded ∧ ¬ thirtyYearsExpired

/-- Section 40.1. Renunciation during cadastral renovation, with transfer effected by opening a land file. -/
def cadastralRenunciationTransferEffective
    (cadastralRenovation stateLandUnderMinister ministerRenouncedInOccupantFavour registrarOpenedLandFile : Prop) : Prop :=
  cadastralRenovation ∧ stateLandUnderMinister ∧ ministerRenouncedInOccupantFavour ∧ registrarOpenedLandFile

/-- Section 40.2. Sections 28 and 29 of P-41.1 excluded for qualified renunciation. -/
def agriculturalRestrictionsExcluded
    (renunciationUnder40One : Prop) : Prop :=
  renunciationUnder40One

/-- Section 41. Ministerial signature gives equivalent legal force and Québec registrar registration duty is modeled. -/
def ministerialLettersPatentEquivalent
    (lettersPatentSignedByMinister : Prop) : Prop :=
  lettersPatentSignedByMinister

/-- Section 42. Cancellation with vested third-party protection and original date for rectified letters. -/
def cancellationOfLettersPatentAllowed
    (ineligibleRecipientOrListedError vestedThirdPartyObjects : Prop) : Prop :=
  ineligibleRecipientOrListedError ∧ ¬ vestedThirdPartyObjects

/-- Section 43. Correction without cancellation where feasible in Minister's opinion. -/
def nonCancellationCorrectionAvailable
    (ministerConsidersCorrectionPossibleWithoutCancelling : Prop) : Prop :=
  ministerConsidersCorrectionPossibleWithoutCancelling

/-- Section 43.1. Minister informs Registrar of amendments, rectifications or cancellations. -/
def registrarNotificationCompliant
    (amendedRectifiedOrCancelled ministerInformedRegistrar : Prop) : Prop :=
  amendedRectifiedOrCancelled → ministerInformedRegistrar

/-- Section 44. Permits letters patent using legal representatives or successors formula in absence of sufficient title proof. -/
def successorFormLettersPatentValid
    (applicantCannotSupplyTitleOrProof validSuccessorFormulaNamesOriginalPurchaser : Prop) : Prop :=
  applicantCannotSupplyTitleOrProof ∧ validSuccessorFormulaNamesOriginalPurchaser

/-- Section 45. Historical statutory shore reserve depth at each change date, ending for grants after 17 December 1987. -/
def coveredShoreReserveGrant
    (grantDate : Nat) (riverOrLakeShore nonNavigable : Bool) : Prop :=
  0 < shoreReserveWidthMillimetres grantDate riverOrLakeShore nonNavigable

/-- Section 45.1. Qualified reserve devolves gratuitously to deed holder or successor, subject to exceptions. -/
def shoreReserveDevolves
    (reserveFrom45 inStateDomainOn19871217 holderOrSuccessor statutoryExclusion : Prop) : Prop :=
  reserveFrom45 ∧ inStateDomainOn19871217 ∧ holderOrSuccessor ∧ ¬ statutoryExclusion

/-- Section 45.1.1. Three circumstances that do not prevent application of section 45.1. -/
def expressOrOmittedReserveMayStillDevolve
    (expresslyExcluded reserveDescriptionOmitted attestationBefore19911212 : Prop) : Prop :=
  expresslyExcluded ∨ reserveDescriptionOmitted ∨ attestationBefore19911212

/-- Section 45.2. Five retained reserve classes and lease renewal limit. -/
def reserveRemainsStateDomain
    (otherMinisterOrPublicBodyAuthority forestOrMiningRoad qualifyingHistoricalPublicRoad qualifyingCurrentThirdPartyLease qualifyingRetroactiveRenewedThirdPartyLease : Prop) : Prop :=
  otherMinisterOrPublicBodyAuthority ∨ forestOrMiningRoad ∨ qualifyingHistoricalPublicRoad ∨ qualifyingCurrentThirdPartyLease ∨ qualifyingRetroactiveRenewedThirdPartyLease

/-- Section 45.2.1. Schedule I retention depends on timely notice coverage and absence of published registry exemption. -/
def scheduleOneReserveRetained
    (scheduledAffectedLand timelyRegisteredRetentionNoticeCoversPart effectiveExemptionNotice : Prop) : Prop :=
  scheduledAffectedLand ∧ timelyRegisteredRetentionNoticeCoversPart ∧ ¬ effectiveExemptionNotice

/-- Section 45.2.2. Devolution excluded by earlier disposition or timely acceptance of qualified outstanding offer. -/
def earlierSaleOrOfferExcludesDevolution
    (ministerialSaleTransferOrWaiverBefore19911212 qualifyingThirdPartyOfferOn19911212 acceptedBeforeExpiry : Prop) : Prop :=
  ministerialSaleTransferOrWaiverBefore19911212 ∨ (qualifyingThirdPartyOfferOn19911212 ∧ acceptedBeforeExpiry)

/-- Section 45.3. Existing instrument-supported rights and qualifying public uses survive. -/
def existingUseSurvivesDevolution
    (authorizedUseOrOccupancy qualifyingContinuingPublicUseWithoutMinisterialInstrument : Prop) : Prop :=
  authorizedUseOrOccupancy ∨ qualifyingContinuingPublicUseWithoutMinisterialInstrument

/-- Section 45.4. Schedule II public bank access strip, specified purposes and exemption. -/
def scheduleTwoBankAccessRight
    (scheduledLandOrListedRiverPart affectedByReserveOn19871112 ministerialGazettedExemption onFootBankAccessOrFishingStop : Prop) (depthFromBankMillimetres : Nat) : Prop :=
  scheduledLandOrListedRiverPart ∧ affectedByReserveOn19871112 ∧ ¬ ministerialGazettedExemption ∧ onFootBankAccessOrFishingStop ∧ depthFromBankMillimetres ≤ 10000

/-- Section 45.5. Access severed by devolution and timely owner request, with default and agricultural deadline helper. -/
def devolutionRightOfWayGate
    (soleSeparationByReserve lostAccessBecauseOfDevolution ownerRequestedByApplicableDeadline : Prop) : Prop :=
  soleSeparationByReserve ∧ lostAccessBecauseOfDevolution ∧ ownerRequestedByApplicableDeadline

/-- Section 46. Border reserve widths by date and public works exception. -/
def coveredBorderReserveGrant
    (grantDate : Nat) (adjacentCoveredBoundary publicWorksException : Bool) : Prop :=
  0 < borderReserveWidthMillimetres grantDate adjacentCoveredBoundary publicWorksException

/-- Section 46.1. Access-road servitude conditioned on maintenance, with separate retained ownership classes. -/
def accessRoadServitudeContinues
    (alienationOfStateLand roadOutsideRetainedOwnershipClasses roadProvidesAccessToOtherLand usersMaintainIt : Prop) : Prop :=
  alienationOfStateLand ∧ roadOutsideRetainedOwnershipClasses ∧ roadProvidesAccessToOtherLand ∧ usersMaintainIt

/-- Section 47. State property leasing power subject to regulatory pricing and terms. -/
def stateLeaseWithinMinisterPower
    (landUnderMinister propertyInStateDomain conditionsAndPriceConformToRegulations : Prop) : Prop :=
  landUnderMinister ∧ propertyInStateDomain ∧ conditionsAndPriceConformToRegulations

/-- Section 48. Third-party surface lease subject to the specified mining holders' need. -/
def thirdPartySurfaceLeaseAllowed
    (miningRightGranted coveredMiningLeaseOrConcession requiredForHolderMining : Prop) : Prop :=
  miningRightGranted ∧ (coveredMiningLeaseOrConcession → ¬ requiredForHolderMining)

/-- Section 49. Lessee can sue unlawful occupant or trespasser. -/
def lesseeActionAvailable
    (landLessee illegalOccupancyOrTrespass : Prop) : Prop :=
  landLessee ∧ illegalOccupancyOrTrespass

/-- Section 50. Temporary occupation and visitor licence timing, limited authorized constructions and camping. -/
def temporaryOccupationLicenceAuthorized
    (landUnderMinister applicant requestedPeriodAndUseComplyWithRegulations : Prop) (months : Nat) : Prop :=
  landUnderMinister ∧ applicant ∧ requestedPeriodAndUseComplyWithRegulations ∧ months ≤ 12

/-- Section 51. Government may allot usufruct of designated lands for covered bands. -/
def bandUsufructWithinAuthority
    (governmentReservesAndAllots ministerDesignatedLand forBenefitOfCoveredQuebecBand : Prop) : Prop :=
  governmentReservesAndAllots ∧ ministerDesignatedLand ∧ forBenefitOfCoveredQuebecBand

/-- Section 40.0.2. Covered urban development conveyance becomes irrevocable after 30 years. -/
def urbanTransferIrrevocable (coveredUrbanTransfer thirtyYearsExpired : Prop) : Prop :=
  coveredUrbanTransfer ∧ thirtyYearsExpired

/-- Section 41. Minister of Justice registers in capacity as the Registrar of Québec. -/
def lettersPatentRegistrationDue (lettersPatentIssued : Prop) : Prop :=
  lettersPatentIssued

/-- Section 42. Replacement patent is dated as of the cancelled patent. -/
def replacementPatentDateMatches (cancelledPatentDate replacementDate : Nat) : Prop :=
  replacementDate = cancelledPatentDate

/-- Section 45.2. Qualifying tenant can renew once for the same term, at most ten years. -/
def retainedReserveLeaseRenewalAllowed (eligibleTenant renewedOnce : Prop)
    (originalTermMonths renewalTermMonths : Nat) : Prop :=
  eligibleTenant ∧ ¬ renewedOnce ∧ renewalTermMonths = originalTermMonths ∧ renewalTermMonths ≤ 120

/-- Section 45.5. Two years from issuance for the specified later agricultural patents,
otherwise the historical fixed deadline. Calendar comparisons are supplied. -/
def rightOfWayRequestTimely (qualifyingAgriculturalPatentAfter19871217
    withinTwoYearsOfIssuance requestNoLaterThan19891217 : Prop) : Prop :=
  (qualifyingAgriculturalPatentAfter19871217 ∧ withinTwoYearsOfIssuance) ∨
  (¬ qualifyingAgriculturalPatentAfter19871217 ∧ requestNoLaterThan19891217)

/-- Section 46.1. Covered public roads are retained irrespective of mention in the transfer. -/
def roadOwnershipRetained (alienationByMinister forestMiningOrPubliclyMaintainedRoad :
    Prop) : Prop :=
  alienationByMinister ∧ forestMiningOrPubliclyMaintainedRoad

/-- Section 50. The visitor licence authorizes camping for up to seven months in a given year. -/
def visitorLicenceCampingAuthorized (validVisitorLicence camping : Prop)
    (monthsInYear : Nat) : Prop :=
  validVisitorLicence ∧ camping ∧ monthsInYear ≤ 7

def temporaryLicenceConstructionAuthorized (validTemporaryLicence roughShelter : Prop) : Prop :=
  validTemporaryLicence ∧ roughShelter

end QuebecLaw.StateDomainLands.Provisions053To078
