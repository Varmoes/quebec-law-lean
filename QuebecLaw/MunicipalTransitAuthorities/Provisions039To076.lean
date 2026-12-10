namespace QuebecLaw.MunicipalTransitAuthorities.Provisions039To076

/-- The repealed Act is modeled only on verified historical facts before December 31, 2001. -/
def historicallyApplicable (dateKey : Nat) (historicalVersionVerified : Prop) : Prop :=
  dateKey < 20011231 ∧ historicalVersionVerified

/-- S-30.1, s. 37. Models study authority without a territorial restriction. -/
def transitAuthorityMayStudyTerritory (dateKey : Nat) (historicalVersionVerified : Prop) (studyUsefulForExerciseOfPowers : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (studyUsefulForExerciseOfPowers)

/-- S-30.1, s. 38. Models paragraph d capital-work approval. -/
def serviceImprovementWorkAuthorized (dateKey : Nat) (historicalVersionVerified : Prop) (workNeededForBetterServices ministerApproved : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (workNeededForBetterServices ∧ ministerApproved)

/-- S-30.1, s. 38.1. Models contracting power for shared transportation by taxi. -/
def sharedTaxiContractAuthorized (dateKey : Nat) (historicalVersionVerified : Prop) (contractUsefulForSharedTaxi organizationUnderTaxiAct : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (contractUsefulForSharedTaxi ∧ organizationUnderTaxiAct)

/-- S-30.1, s. 39. Models both acquisition routes for needed immovable rights. -/
def transitPropertyAcquisitionGate (dateKey : Nat) (historicalVersionVerified : Prop) (requiredImmovableOrRealRight acquisitionByAgreement ministerAuthorized acquisitionByExpropriation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requiredImmovableOrRealRight ∧ ((acquisitionByAgreement ∧ ministerAuthorized) ∨ acquisitionByExpropriation))

/-- S-30.1, s. 40. Models the ordinary $25,000 public-tender threshold. -/
def historicalTransitPublicTenderRequired (dateKey : Nat) (historicalVersionVerified : Prop) (coveredContract noApplicableException : Prop) (costDollars : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (coveredContract ∧ noApplicableException ∧ 25000 ≤ costDollars)

/-- S-30.1, s. 41. Models thresholds and two-business invitation minimum. -/
def historicalInvitedTenderSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (coveredContract : Prop) (costDollars quebecBusinessesInvited : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (coveredContract ∧ 5000 < costDollars ∧ costDollars < 25000 ∧ 2 ≤ quebecBusinessesInvited)

/-- S-30.1, s. 41.0.1. Models disclosure and award conditions under weighted evaluation. -/
def weightedTenderAwardGate (dateKey : Nat) (historicalVersionVerified : Prop) (usesWeightedSystem criteriaWeightsMethodsDisclosed receivedOnTime highestScore : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (usesWeightedSystem ∧ criteriaWeightsMethodsDisclosed ∧ receivedOnTime ∧ highestScore)

/-- S-30.1, s. 41.0.2. Models origin nondiscrimination for qualification. -/
def qualificationProcessNondiscriminationSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (qualificationProcessUsed discriminationByOrigin : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualificationProcessUsed → ¬ discriminationByOrigin)

/-- S-30.1, s. 41.0.3. Models prequalification authority. -/
def prequalificationMayBeRequired (dateKey : Nat) (historicalVersionVerified : Prop) (qualifyingCertificationOrQualificationProcess requirementInCallForTenders : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualifyingCertificationOrQualificationProcess ∧ requirementInCallForTenders)

/-- S-30.1, s. 41.0.4. Models ordinary nondiscrimination scope. -/
def publicTenderOriginDiscriminationProhibited (dateKey : Nat) (historicalVersionVerified : Prop) (coveredTenderOrReferencedDocument section40Exception : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (coveredTenderOrReferencedDocument ∧ ¬ section40Exception)

/-- S-30.1, s. 41.1. Models both ordinary exceptions. -/
def tariffOrPublicProviderContractWithoutTenderAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (approvedTariffSupply supplyingContractWithOtherPublicTransitBody : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (approvedTariffSupply ∨ supplyingContractWithOtherPublicTransitBody)

/-- S-30.1, s. 41.2. Models displacement of ss. 40 and 41 on the government purchase route. -/
def centralPurchasingTenderExceptionAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (procurementAgreementComplied designatedGeneralPurchasingRoute applicableRegulationsMet : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (procurementAgreementComplied ∧ designatedGeneralPurchasingRoute ∧ applicableRegulationsMet)

/-- S-30.1, s. 42. Models ministerial permission and rolling-stock conditions. -/
def transitRollingStockLeaseGate (dateKey : Nat) (historicalVersionVerified : Prop) (equipmentNecessary ministerPermitted lessorPermitRequired lessorHoldsPermit contractInWriting copySentToMinister : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (equipmentNecessary ∧ ministerPermitted ∧ (lessorPermitRequired → lessorHoldsPermit) ∧ contractInWriting ∧ copySentToMinister)

/-- S-30.1, s. 43. Models outward leasing permission. -/
def transitAuthorityCanLeaseItsVehiclesWithoutPermit (dateKey : Nat) (historicalVersionVerified : Prop) (authorityVehicle requestedByPersonOrBody : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (authorityVehicle ∧ requestedByPersonOrBody)

/-- S-30.1, s. 44. Models notice and forwarding duties for qualifying disposals. -/
def negotiatedPropertyAlienationNoticesSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (outsideAuctionAndPublicTender monthlyNoticePublished copyForwardedToMinister : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (outsideAuctionAndPublicTender → monthlyNoticePublished ∧ copyForwardedToMinister)

/-- S-30.1, s. 44.1. Models ministerial approval at the value threshold. -/
def grantFundedAssetAlienationNeedsPriorApproval (dateKey : Nat) (historicalVersionVerified : Prop) (assetSpecificallyGrantFunded : Prop) (assetValueDollars : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (assetSpecificallyGrantFunded ∧ 25000 ≤ assetValueDollars)

/-- S-30.1, s. 45. Models the ordinary found-property sale gate. -/
def ordinaryLostPropertyAuctionGate (dateKey : Nat) (historicalVersionVerified : Prop) (smallValueItemFoundOnVehicleOrProperty unclaimedTwoMonths dailyPaperNotice : Prop) (daysAfterPublication : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (smallValueItemFoundOnVehicleOrProperty ∧ unclaimedTwoMonths ∧ dailyPaperNotice ∧ 10 ≤ daysAfterPublication)

/-- S-30.1, s. 46. Models preparation deadline and content. -/
def transitSystemPlansTimely (dateKey : Nat) (historicalVersionVerified : Prop) (completedWithinOneYearOfConstitution plansDescribeIntendedServices : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (completedWithinOneYearOfConstitution ∧ plansDescribeIntendedServices)

/-- S-30.1, s. 47. Models the consultation notice requirement. -/
def transitPlansHearingNoticeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (newspaperNoticeOfSpecialMeeting opportunityForInterestedRepresentations : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (newspaperNoticeOfSpecialMeeting ∧ opportunityForInterestedRepresentations)

/-- S-30.1, s. 48. Models two-thirds of representatives present and ministerial approval. -/
def transitPlansApprovalSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (ministerApproved transmittedWithoutDelay : Prop) (votesFor membersPresent : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (ministerApproved ∧ transmittedWithoutDelay ∧ 0 < membersPresent ∧ votesFor ≤ membersPresent ∧ 2 * membersPresent ≤ 3 * votesFor)

/-- S-30.1, s. 49. Models exception to direct operation through authorized contract. -/
def transitSystemMayBeOperatedByContractor (dateKey : Nat) (historicalVersionVerified : Prop) (governmentAuthorized qualifiedOperator compliesWithStatutoryTerms : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (governmentAuthorized ∧ qualifiedOperator ∧ compliesWithStatutoryTerms)

/-- S-30.1, s. 49.1. Models authority for support of an external passenger system. -/
def transitAuthorityMaySupportExternalPassengerSystem (dateKey : Nat) (historicalVersionVerified : Prop) (systemNotOperatedOrOrganizedByAuthority measurePromotesOrSupportsSystem : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (systemNotOperatedOrOrganizedByAuthority ∧ measurePromotesOrSupportsSystem)

/-- S-30.1, s. 50. Models acquisition requirement before startup or delegation. -/
def priorAcquisitionRequiredForTransitStartup (dateKey : Nat) (historicalVersionVerified : Prop) (aboutToOperateOrDelegate eligiblePermitHolderMostlyWithinTerritory : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (aboutToOperateOrDelegate ∧ eligiblePermitHolderMostlyWithinTerritory)

/-- S-30.1, s. 51. Models voiding and nonrenewal of the acquired permit. -/
def acquiredUndertakingPermitBecomesVoid (dateKey : Nat) (historicalVersionVerified : Prop) (acquisitionCompletedUnder50 : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (acquisitionCompletedUnder50)

/-- S-30.1, s. 52. Models ordinary incorporation after statutory and regulatory exceptions. -/
def transportActRuleAppliesToHistoricTransitAuthority (dateKey : Nat) (historicalVersionVerified : Prop) (otherwiseApplicableRule withinStatutoryExclusion regulationExemptsAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (otherwiseApplicableRule ∧ ¬ withinStatutoryExclusion ∧ ¬ regulationExemptsAuthority)

/-- S-30.1, s. 53. Models permitted charter origin including outside destinations. -/
def charterTransportAuthorityAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (startsInAuthorityTerritory : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (startsInAuthorityTerritory)

/-- S-30.1, s. 54. Models the two acquisition routes. -/
def partialTerritoryTransitUndertakingAcquisitionGate (dateKey : Nat) (historicalVersionVerified : Prop) (undertakingOperatesPartlyOrWhollyInTerritory agreementWithMinisterApproval expropriation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (undertakingOperatesPartlyOrWhollyInTerritory ∧ (agreementWithMinisterApproval ∨ expropriation))

/-- S-30.1, s. 54.1. Models the approved renunciation arrangement. -/
def compensatedServiceRenunciationAgreementGate (dateKey : Nat) (historicalVersionVerified : Prop) (undertakingOperatesWithinTerritory indemnityConditionalOnEndingLocalService ministerApproved : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (undertakingOperatesWithinTerritory ∧ indemnityConditionalOnEndingLocalService ∧ ministerApproved)

/-- S-30.1, s. 55. Models application of former E-24. -/
def transitExpropriationSubjectToExpropriationAct (dateKey : Nat) (historicalVersionVerified : Prop) (acquisitionByExpropriationByAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (acquisitionByExpropriationByAuthority)

/-- S-30.1, s. 56. Models director replacement upon full acquisition. -/
def allSharesAcquisitionReplacesUndertakingDirectors (dateKey : Nat) (historicalVersionVerified : Prop) (allCapitalStockAcquired : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (allCapitalStockAcquired)

/-- S-30.1, s. 57. Models invalidity after the qualifying resolution. -/
def undertakingSecuritiesIssueAfterResolutionWithoutEffect (dateKey : Nat) (historicalVersionVerified : Prop) (issueOfSharesOrBonds afterCapitalStockExpropriationResolution : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (issueOfSharesOrBonds ∧ afterCapitalStockExpropriationResolution)

/-- S-30.1, s. 58. Models no acceleration of assumed debt on a statutory act alone. -/
def transitAuthorityActDoesNotAccelerateAssumedDebt (dateKey : Nat) (historicalVersionVerified : Prop) (claimedEffectBasedSolelyOnActOrExerciseOfPower debtAssumedByTransitAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (claimedEffectBasedSolelyOnActOrExerciseOfPower ∧ debtAssumedByTransitAuthority)

/-- S-30.1, s. 59. Models extinguishment of related hypothecs. -/
def assumedObligationExtinguishesRelatedHypothec (dateKey : Nat) (historicalVersionVerified : Prop) (transitAuthorityAssumedObligation encumberingHypothecRelatesToObligation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (transitAuthorityAssumedObligation ∧ encumberingHypothecRelatesToObligation)

/-- S-30.1, s. 60. Models authority to cancel charter after acquisition and full payment. -/
def transitUndertakingCharterCancellationGate (dateKey : Nat) (historicalVersionVerified : Prop) (stockAcquiredByAgreementOrExpropriation fullSharePricePaidOrLawfullyDeposited governmentOrdersCancellation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (stockAcquiredByAgreementOrExpropriation ∧ fullSharePricePaidOrLawfullyDeposited ∧ governmentOrdersCancellation)

/-- S-30.1, s. 61. Models effectiveness after expiry of the eight-day notice interval. -/
def establishedOrChangedTransitLineEffective (dateKey : Nat) (historicalVersionVerified : Prop) (resolutionEstablishesOrChangesLine municipalityNoticePeriodExpired : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (resolutionEstablishesOrChangesLine ∧ municipalityNoticePeriodExpired)

/-- S-30.1, s. 62. Models the 30-day waiting period after both notice modes. -/
def transitFareCommencementGate (dateKey : Nat) (historicalVersionVerified : Prop) (validFareResolution requiredPostingAndPublication thirtyDayPeriodExpiredAfterBoth : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (validFareResolution ∧ requiredPostingAndPublication ∧ thirtyDayPeriodExpiredAfterBoth)

/-- S-30.1, s. 63. Models advance submission of sightseeing fares. -/
def sightseeingFareSubmittedBeforeCommencement (dateKey : Nat) (historicalVersionVerified : Prop) (sightseeingFare commissionReceivedBeforeInForce : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (sightseeingFare → commissionReceivedBeforeInForce)

end QuebecLaw.MunicipalTransitAuthorities.Provisions039To076
