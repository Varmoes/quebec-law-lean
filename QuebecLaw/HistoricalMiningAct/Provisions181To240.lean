namespace QuebecLaw.HistoricalMiningAct.Provisions181To240

/-- M-13, s. 181. -/
def royaltyOrReportDefaultCancellation (verifiedHistoricalApplicability : Prop)
    (royaltyOrReportingDefault writtenDefaultNotice ministerSatisfiedWithCureWithinThirtyDays : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (royaltyOrReportingDefault ∧ writtenDefaultNotice ∧ ¬ ministerSatisfiedWithCureWithinThirtyDays)

/-- M-13, s. 182. -/
def operatingLeaseRegulatoryVersions (verifiedHistoricalApplicability : Prop)
    (compliesWithSection296GAndIRegulationsAtLeaseDate compliesWithOtherRegulationsAtStartOfYear : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (compliesWithSection296GAndIRegulationsAtLeaseDate ∧ compliesWithOtherRegulationsAtStartOfYear)

/-- M-13, s. 183. -/
def ordinaryOperatingLeaseRenewal (verifiedHistoricalApplicability : Prop)
    (compliesWithLease writtenApplicationBeforeExpiry : Prop) (priorRenewals : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (compliesWithLease ∧ writtenApplicationBeforeExpiry ∧ priorRenewals < 3)

/-- M-13, s. 184. -/
def renewalUsesConditionsThenInForce (verifiedHistoricalApplicability : Prop)
    (renewalGranted compliesWithConditionsAtRenewal : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (renewalGranted → compliesWithConditionsAtRenewal)

/-- M-13, s. 185. -/
def fourthLeaseRenewalGate (verifiedHistoricalApplicability : Prop)
    (thirdRenewalExpired commerciallyProductiveInPetroleumOrNaturalGas : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (thirdRenewalExpired ∧ commerciallyProductiveInPetroleumOrNaturalGas)

/-- M-13, s. 186. -/
def operatingLeaseRenunciationGate (verifiedHistoricalApplicability : Prop)
    (writtenApplication residualAreaExists ministerApprovedSingleResidualPerimeter specialAuthorization : Prop) (residualHectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenApplication ∧ (residualAreaExists → ministerApprovedSingleResidualPerimeter ∧ (200 ≤ residualHectares ∨ specialAuthorization)))

/-- M-13, s. 187. -/
def publicTenderGate (verifiedHistoricalApplicability : Prop)
    (requestConcernsAbandonedExplorationLandOrDesignatedOperatingLease publicTenderUsed expiredTenderWithoutBids : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requestConcernsAbandonedExplorationLandOrDesignatedOperatingLease → publicTenderUsed ∨ expiredTenderWithoutBids)

/-- M-13, s. 188. -/
def ordinaryMiningLicenceOrLeaseCancellation (verifiedHistoricalApplicability : Prop)
    (coveredDefault excludedSpecialCase writtenDefaultNotice curedWithinNinetyDays : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDefault ∧ ¬ excludedSpecialCase ∧ writtenDefaultNotice ∧ ¬ curedWithinNinetyDays)

/-- M-13, s. 189. -/
def petroleumTitleAddressDuty (verifiedHistoricalApplicability : Prop)
    (coveredHolder filedQuebecPrincipalBusinessAddress : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHolder → filedQuebecPrincipalBusinessAddress)

/-- M-13, s. 190. -/
def domesticNaturalGasLicenceGate (verifiedHistoricalApplicability : Prop)
    (individualFoundGasOnOwnLandDuringWaterWellWork meetsRegulations : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (individualFoundGasOnOwnLandDuringWaterWellWork ∧ meetsRegulations)

/-- M-13, s. 191. -/
def nonCrownPetroleumWorkLicenceDuty (verifiedHistoricalApplicability : Prop)
    (coveredWellOrTestHole individualMinisterialLicence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredWellOrTestHole → individualMinisterialLicence)

/-- M-13, s. 192. -/
def crownReservoirExplorationLicenceDuty (verifiedHistoricalApplicability : Prop)
    (coveredCrownReservoirExplorationOrDevelopment holdsMinisterialLicence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredCrownReservoirExplorationOrDevelopment → holdsMinisterialLicence)

/-- M-13, s. 193. -/
def crownReservoirStorageOrDisposalTitleDuty (verifiedHistoricalApplicability : Prop)
    (coveredCrownReservoirStorageOrDisposal holdsApplicableLeaseOrLicence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredCrownReservoirStorageOrDisposal → holdsApplicableLeaseOrLicence)

/-- M-13, s. 194. -/
def reservoirTitleCompanyEligibility (verifiedHistoricalApplicability : Prop)
    (grantsCoveredReservoirTitle recipientCompanyOrFirmAuthorizedInQuebec : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (grantsCoveredReservoirTitle → recipientCompanyOrFirmAuthorizedInQuebec)

/-- M-13, s. 195. -/
def explorationLicenceScope (verifiedHistoricalApplicability : Prop)
    (withinLicensedTerritory explorationOrDevelopment storageOrPermanentDisposal : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinLicensedTerritory ∧ explorationOrDevelopment ∧ ¬ storageOrPermanentDisposal)

/-- M-13, s. 196. -/
def reservoirExplorationAnnualReporting (verifiedHistoricalApplicability : Prop)
    (coveredHolder reportedRequiredWorkToMinister : Prop) (elapsedDaysSinceYearEnd : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHolder → reportedRequiredWorkToMinister ∧ elapsedDaysSinceYearEnd ≤ 90)

/-- M-13, s. 197. -/
def reservoirExplorationRenewalGate (verifiedHistoricalApplicability : Prop)
    (ministerSatisfiedWithCompliance noDiscoveryOrUnableToDevelop writtenApplicationBeforeExpiry meetsRegulatoryConditions : Prop) (priorRenewals : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerSatisfiedWithCompliance ∧ noDiscoveryOrUnableToDevelop ∧ writtenApplicationBeforeExpiry ∧ meetsRegulatoryConditions ∧ priorRenewals < 5)

/-- M-13, s. 198. -/
def reservoirDiscoveryNotificationDuty (verifiedHistoricalApplicability : Prop)
    (coveredDiscoveryInLicensedTerritory notifiedMinisterWithoutDelay withNatureAndLocation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDiscoveryInLicensedTerritory → notifiedMinisterWithoutDelay ∧ withNatureAndLocation)

/-- M-13, s. 199. -/
def reservoirStorageOrDisposalEntitlement (verifiedHistoricalApplicability : Prop)
    (holdsExplorationLicence discoveredReservoirOrCompletedDevelopment writtenApplicationIdentifiesSubstances licenceConditionsMet conformsToLandRegulation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (holdsExplorationLicence ∧ discoveredReservoirOrCompletedDevelopment ∧ writtenApplicationIdentifiesSubstances ∧ licenceConditionsMet ∧ conformsToLandRegulation)

/-- M-13, s. 200. -/
def explorationTerritoryReduction (verifiedHistoricalApplicability : Prop)
    (coveredByStorageLeaseOrDisposalLicence removedFromExplorationTerritory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredByStorageLeaseOrDisposalLicence → removedFromExplorationTerritory)

/-- M-13, s. 201. -/
def storageOrDisposalExclusivity (verifiedHistoricalApplicability : Prop)
    (validStorageLeaseOrDisposalLicence withinCoveredLand forMentionedSubstancesAndUse : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (validStorageLeaseOrDisposalLicence ∧ withinCoveredLand ∧ forMentionedSubstancesAndUse)

/-- M-13, s. 202. -/
def surveyedReservoirLandBoundaryDuty (verifiedHistoricalApplicability : Prop)
    (coveredSurveyedLand lotAlignmentAcceptableToMinister : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredSurveyedLand → lotAlignmentAcceptableToMinister)

/-- M-13, s. 203. -/
def unsurveyedReservoirLandBoundaryDuty (verifiedHistoricalApplicability : Prop)
    (coveredUnsurveyedLand surveyed impracticableWaterBoundary marksInstalled : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredUnsurveyedLand → surveyed ∧ (¬ impracticableWaterBoundary → marksInstalled))

/-- M-13, s. 204. -/
def withinReservoirLandPerimeter (verifiedHistoricalApplicability : Prop)
    (roadIslandOrWaterBed withinCoveredPerimeter : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (roadIslandOrWaterBed ∧ withinCoveredPerimeter)

/-- M-13, s. 205. -/
def storageLeaseTerm (verifiedHistoricalApplicability : Prop)
    (years : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (years = 20)

/-- M-13, s. 206. -/
def storageOrDisposalRentalDuty (verifiedHistoricalApplicability : Prop)
    (coveredHolder paidRegulatoryRentalOnTimeAndInPrescribedManner : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHolder → paidRegulatoryRentalOnTimeAndInPrescribedManner)

/-- M-13, s. 207. -/
def ongoingReservoirOperationsReporting (verifiedHistoricalApplicability : Prop)
    (coveredOngoingOperations sentPreviousMonthNatureAndQuantityStatement : Prop) (dayOfMonth : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredOngoingOperations → sentPreviousMonthNatureAndQuantityStatement ∧ 1 ≤ dayOfMonth ∧ dayOfMonth ≤ 25)

/-- M-13, s. 208. -/
def rentalOrReportingDefaultCancellation (verifiedHistoricalApplicability : Prop)
    (rentalOrReportingDefault writtenDefaultNotice ministerSatisfiedWithCureWithinThirtyDays : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (rentalOrReportingDefault ∧ writtenDefaultNotice ∧ ¬ ministerSatisfiedWithCureWithinThirtyDays)

/-- M-13, s. 209. -/
def storageOrDisposalRegulatoryCompliance (verifiedHistoricalApplicability : Prop)
    (coveredHolder compliesWithRegulatoryConditions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHolder → compliesWithRegulatoryConditions)

/-- M-13, s. 210. -/
def reservoirTitleAddressDuty (verifiedHistoricalApplicability : Prop)
    (coveredHolder filedQuebecPrincipalBusinessAddress : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHolder → filedQuebecPrincipalBusinessAddress)

/-- M-13, s. 211. -/
def nonCrownReservoirLicenceDuty (verifiedHistoricalApplicability : Prop)
    (coveredWellOrTestHole individualMinisterialLicence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredWellOrTestHole → individualMinisterialLicence)

/-- M-13, s. 212. -/
def crownBrineTitleDuty (verifiedHistoricalApplicability : Prop)
    (coveredCrownBrineActivity holdsApplicableMinisterialLicenceOrLease : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredCrownBrineActivity → holdsApplicableMinisterialLicenceOrLease)

/-- M-13, s. 213. -/
def overlappingBrineLicenceRentalDiscount (verifiedHistoricalApplicability : Prop)
    (qualifyingBrineApplicantAlreadyHoldsPetroleumGasLicenceForSameTerritory : Prop) (ordinaryRental discountedRental : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingBrineApplicantAlreadyHoldsPetroleumGasLicenceForSameTerritory ∧ 3 * discountedRental = ordinaryRental)

/-- M-13, s. 214. -/
def commercialBrineOperatingLeaseEntitlement (verifiedHistoricalApplicability : Prop)
    (licenceHolderDiscoveredCommercialBrine appliedInWriting compliedWithLicence designatedLandConforms economicallyFeasible noHarmToPetroleumOrGasDevelopmentOrExploitation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (licenceHolderDiscoveredCommercialBrine ∧ appliedInWriting ∧ compliedWithLicence ∧ designatedLandConforms ∧ economicallyFeasible ∧ noHarmToPetroleumOrGasDevelopmentOrExploitation)

/-- M-13, s. 215. -/
def overlapBrineRefusalGate (verifiedHistoricalApplicability : Prop)
    (landAlreadyCoveredByPetroleumOrGasLicenceOrLease : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (landAlreadyCoveredByPetroleumOrGasLicenceOrLease)

/-- M-13, s. 216. -/
def brineTitleCancellationGate (verifiedHistoricalApplicability : Prop)
    (applicationByQualifiedPetroleumOrGasHolder brineActivityRisksHarmToDiscovery compliedWithApplicablePriorCourtOrder agreedOnIndemnity : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (applicationByQualifiedPetroleumOrGasHolder ∧ brineActivityRisksHarmToDiscovery ∧ (compliedWithApplicablePriorCourtOrder ∨ agreedOnIndemnity))

/-- M-13, s. 217. -/
def brineRevocationIndemnityDuty (verifiedHistoricalApplicability : Prop)
    (revocationApplicant compensatesHolder amountFixedByAgreement amountFixedByDesignatedJudgeAbsentAgreement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (revocationApplicant → compensatesHolder ∧ (amountFixedByAgreement ∨ amountFixedByDesignatedJudgeAbsentAgreement))

/-- M-13, s. 223. -/
def miningRightsTransferRegistrationDuty (verifiedHistoricalApplicability : Prop)
    (coveredSignedTransfer certifiedCopyOrDuplicateSent feePaid ministerRegistersInSpecialRegister : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredSignedTransfer → certifiedCopyOrDuplicateSent ∧ (feePaid → ministerRegistersInSpecialRegister))

/-- M-13, s. 224. -/
def otherMiningRightsDeedRegistrationGate (verifiedHistoricalApplicability : Prop)
    (otherDeedRelatesToCoveredRight satisfiesSameRegistrationConditions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (otherDeedRelatesToCoveredRight ∧ satisfiesSameRegistrationConditions)

/-- M-13, s. 225. -/
def unregisteredMiningDeedAgainstCrown (verifiedHistoricalApplicability : Prop)
    (deedUnregistered nullAgainstCrown : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (deedUnregistered → nullAgainstCrown)

/-- M-13, s. 226. -/
def timelyRegistrationRelationBack (verifiedHistoricalApplicability : Prop)
    (coveredDeed : Prop) (daysBetweenDeedAndRegistration : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDeed ∧ daysBetweenDeedAndRegistration ≤ 60)

/-- M-13, s. 227. -/
def miningConcessionPossessoryPrescription (verifiedHistoricalApplicability : Prop)
    (miningConcessionBought publicPeaceablePossession crownRightsPreserved : Prop) (possessionYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (miningConcessionBought ∧ publicPeaceablePossession ∧ crownRightsPreserved ∧ 10 ≤ possessionYears)

/-- M-13, s. 228. -/
def privateMiningRightsPossessoryPrescription (verifiedHistoricalApplicability : Prop)
    (titledPrivateMiningRights publicPeaceablePossessionIncludingPredecessors crownRightsPreserved : Prop) (possessionYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (titledPrivateMiningRights ∧ publicPeaceablePossessionIncludingPredecessors ∧ crownRightsPreserved ∧ 30 ≤ possessionYears)

/-- M-13, s. 229. -/
def civilCodePrescriptionPreserved (verifiedHistoricalApplicability : Prop)
    (otherCivilCodePrescriptionPreserved codeAppliesSubjectToSpecialMiningRules : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (otherCivilCodePrescriptionPreserved ∧ codeAppliesSubjectToSpecialMiningRules)

/-- M-13, s. 230. -/
def miningTaxDefaultRevocationGate (verifiedHistoricalApplicability : Prop)
    (taxUnderSection114Unpaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (taxUnderSection114Unpaid)

/-- M-13, s. 231. -/
def revocationNoticeMailingDuty (verifiedHistoricalApplicability : Prop)
    (coveredRevocationNotice sentToOwnerLastKnownAddressByRegisteredOrCertifiedMail : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredRevocationNotice → sentToOwnerLastKnownAddressByRegisteredOrCertifiedMail)

/-- M-13, s. 232. -/
def revocationNoticePublicationDuty (verifiedHistoricalApplicability : Prop)
    (coveredRevocationNotice publishedInGazette twiceInAllRequiredNewspapers : Prop) (daysBetweenNewspaperPublications : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredRevocationNotice → publishedInGazette ∧ twiceInAllRequiredNewspapers ∧ daysBetweenNewspaperPublications = 7)

/-- M-13, s. 233. -/
def ministerialTaxRevocationAfterNotice (verifiedHistoricalApplicability : Prop)
    (taxAndPublicationCostRemainNotFullyPaid : Prop) (daysSinceForwarding daysSinceLastPublication : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (taxAndPublicationCostRemainNotFullyPaid ∧ 90 ≤ daysSinceForwarding ∧ 90 ≤ daysSinceLastPublication)

/-- M-13, s. 234. -/
def municipalSurfaceRightsRevocationGate (verifiedHistoricalApplicability : Prop)
    (municipalApplication governmentDeemsNecessaryForPublicInterestDevelopment : Prop) (yearsNotOperated : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalApplication ∧ governmentDeemsNecessaryForPublicInterestDevelopment ∧ 10 ≤ yearsNotOperated)

/-- M-13, s. 235. -/
def governmentRevocationWaitingPeriod (verifiedHistoricalApplicability : Prop)
    (daysSinceForwarding daysSinceLastPublication : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (90 ≤ daysSinceForwarding ∧ 90 ≤ daysSinceLastPublication)

/-- M-13, s. 236. -/
def revocationEffectiveAtGazettePublication (verifiedHistoricalApplicability : Prop)
    (publicationDate effectiveDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (effectiveDate = publicationDate)

/-- M-13, s. 237. -/
def historicalCrownRevocationClass (verifiedHistoricalApplicability : Prop)
    (coveredHistoricalRightsClass section238Or239ExceptionApplies : Prop) (elapsedDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredHistoricalRightsClass ∧ ¬ section238Or239ExceptionApplies ∧ 19820915 ≤ elapsedDate)

/-- M-13, s. 238. -/
def exemptSubstanceFromRevocation (verifiedHistoricalApplicability : Prop)
    (substanceListedInSection238 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (substanceListedInSection238)

/-- M-13, s. 239. -/
def exemptRightsFromRevocation (verifiedHistoricalApplicability : Prop)
    (depositOperatedOnMay61982 qualifyingContinuityReserve rightsUnderOptionLeaseOrPromiseOnMay61982 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (depositOperatedOnMay61982 ∨ qualifyingContinuityReserve ∨ rightsUnderOptionLeaseOrPromiseOnMay61982)

end QuebecLaw.HistoricalMiningAct.Provisions181To240
