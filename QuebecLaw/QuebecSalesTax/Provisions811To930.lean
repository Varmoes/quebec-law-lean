namespace QuebecLaw.QuebecSalesTax.Provisions811To930

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 312. Captures deeming as neither trustee of estate nor part. -/
def receiverNotEstateTrustee (c : Context)
    (receiverOfPerson : Prop)
    : Prop :=
  c.sectionApplies "312" ∧
    (receiverOfPerson)

/-- Section 312.1. Captures separate-person treatment of scoped assets. -/
def receiverAssetsDeemedSeparate (c : Context)
    (assetsOnlyPart receiverActing : Prop)
    : Prop :=
  c.sectionApplies "312.1" ∧
    (assetsOnlyPart ∧ receiverActing)

/-- Section 313. Captures scope gate. -/
def receiverSolidaryLiabilityScope (c : Context)
    (payableBeforeOrDuringReceivership reasonablyRelatedToRelevantAssets : Prop)
    : Prop :=
  c.sectionApplies "313" ∧
    (payableBeforeOrDuringReceivership ∧ reasonablyRelatedToRelevantAssets)

/-- Section 314. Captures reporting-period default despite vesting. -/
def ordinaryReportingDatesContinue (c : Context)
    (vestingOccurred section314_1Or315Exception : Prop)
    : Prop :=
  c.sectionApplies "314" ∧
    (vestingOccurred ∧ ¬ section314_1Or315Exception)

/-- Section 314.1. Captures split for relevant assets on verified statutory day, using serial calendar days. -/
def receivershipEntryPeriodSplit (c : Context)
    (periodEnd firstNewDay particularDay : Nat)
    : Prop :=
  c.sectionApplies "314.1" ∧
    (periodEnd = particularDay ∧ firstNewDay = particularDay + 1)

/-- Section 315. Captures closing period date. -/
def receivershipExitPeriodEnds (c : Context)
    (receivershipEndsInRelevantAssetsPeriod : Prop)
    (cessationDay periodEnd : Nat)
    : Prop :=
  c.sectionApplies "315" ∧
    (receivershipEndsInRelevantAssetsPeriod ∧ periodEnd = cessationDay)

/-- Section 316. Captures filing categories on the basis of relevant assets only. -/
def receiverReturnRequired (c : Context)
    (relevantAssetsPeriodEndsWhileActing relatedImmovableSupplyInSuchPeriod filingRequiredOfPerson : Prop)
    : Prop :=
  c.sectionApplies "316" ∧
    (filingRequiredOfPerson ∧ (relevantAssetsPeriodEndsWhileActing ∨ relatedImmovableSupplyInSuchPeriod))

/-- Section 317.1. Captures earlier filing duty and written waiver. -/
def priorUnfiledRelevantAssetReturnRequired (c : Context)
    (requiredReturnNotFiledByParticularDay periodEndsByParticularDay currentOrPreviousFiscalYear relatedToRelevantAssets writtenMinisterialWaiver : Prop)
    : Prop :=
  c.sectionApplies "317.1" ∧
    (requiredReturnNotFiledByParticularDay ∧ periodEndsByParticularDay ∧ currentOrPreviousFiscalYear ∧ relatedToRelevantAssets ∧ ¬ writtenMinisterialWaiver)

/-- Section 317.2. Captures earlier immovable supply return and waiver. -/
def priorUnfiledImmovableSupplyReturnRequired (c : Context)
    (requiredReturnNotFiledByParticularDay relatedImmovableSuppliedToPerson periodEndsByParticularDay currentOrPreviousFiscalYear writtenMinisterialWaiver : Prop)
    : Prop :=
  c.sectionApplies "317.2" ∧
    (requiredReturnNotFiledByParticularDay ∧ relatedImmovableSuppliedToPerson ∧ periodEndsByParticularDay ∧ currentOrPreviousFiscalYear ∧ ¬ writtenMinisterialWaiver)

/-- Section 318. Captures exact paragraph 1 fraction before rounding. -/
def breachPaymentDeemedConsideration (c : Context)
    (qualifyingAgreementEventAndAmount : Prop)
    (eventAmount consideration : Nat)
    : Prop :=
  c.sectionApplies "318" ∧
    (qualifyingAgreementEventAndAmount ∧ 109975 * consideration = 100000 * eventAmount)

/-- Section 318.0.1. Captures exception limited to §318(2). -/
def historicalAgreementDeemedTaxExcluded (c : Context)
    (writingBeforeJuly1_1992 eventAmountAfter1992 taxNotContemplatedInAgreement : Prop)
    : Prop :=
  c.sectionApplies "318.0.1" ∧
    (writingBeforeJuly1_1992 ∧ eventAmountAfter1992 ∧ taxNotContemplatedInAgreement)

/-- Section 318.0.2. Captures exclusion of Title VI Chapters I–V. -/
def titleVIChaptersExcludedFor318 (c : Context)
    (matterUnderSection318 : Prop)
    : Prop :=
  c.sectionApplies "318.0.2" ∧
    (matterUnderSection318)

/-- Section 318.1. Captures three excluded amount categories. -/
def breachAmountPortionExcluded (c : Context)
    (section57LatePaymentAmount railwayRollingStockPenalty demurrage : Prop)
    : Prop :=
  c.sectionApplies "318.1" ∧
    (section57LatePaymentAmount ∨ railwayRollingStockPenalty ∨ demurrage)

/-- Section 320. Captures deemed sale gate. -/
def creditorSeizureDeemedSale (c : Context)
    (afterJuly1_1992 creditorSeizedOrRepossessedUnderRight toSatisfyDebtOrObligation arisesFromLeaseLicenceOrSimilarArrangement : Prop)
    : Prop :=
  c.sectionApplies "320" ∧
    (afterJuly1_1992 ∧ creditorSeizedOrRepossessedUnderRight ∧ toSatisfyDebtOrObligation ∧ ¬ arisesFromLeaseLicenceOrSimilarArrangement)

/-- Section 321. Captures commercial classification of resupply and limits. -/
def creditorResupplyDeemedCommercial (c : Context)
    (section320Property nonExemptSupply priorUseUnder323_1To3 courtSection323Supply : Prop)
    : Prop :=
  c.sectionApplies "321" ∧
    (section320Property ∧ nonExemptSupply ∧ ¬ priorUseUnder323_1To3 ∧ ¬ courtSection323Supply)

/-- Section 323. Captures court sale tax characterization only. -/
def courtResupplyDeemedNonCommercial (c : Context)
    (courtOrderedSeizureToSatisfyJudgment courtSubsequentlySuppliedProperty : Prop)
    : Prop :=
  c.sectionApplies "323" ∧
    (courtOrderedSeizureToSatisfyJudgment ∧ courtSubsequentlySuppliedProperty)

/-- Section 323.1. Captures tax on contemporaneous value before rounding. -/
def creditorImmovableUseDeemedTax (c : Context)
    (qualifiedRepossession beginsUseOtherwiseThanMakingSupply nonExemptDeemedSupply : Prop)
    (fmv deemedTax : Nat)
    : Prop :=
  c.sectionApplies "323.1" ∧
    (qualifiedRepossession ∧ beginsUseOtherwiseThanMakingSupply ∧ nonExemptDeemedSupply ∧ 109975 * deemedTax = 9975 * fmv)

/-- Section 323.2. Captures deemed purchase immediately following use change. -/
def pre1994MovableAlternateUseDeemedPurchase (c : Context)
    (qualifiedSeizureBefore1994 beginsUseOtherwiseThanSupply : Prop)
    : Prop :=
  c.sectionApplies "323.2" ∧
    (qualifiedSeizureBefore1994 ∧ beginsUseOtherwiseThanSupply)

/-- Section 323.3. Captures deemed purchase immediately following use change. -/
def post1993MovableAlternateUseDeemedPurchase (c : Context)
    (qualifiedSeizureAfter1993 beginsUseOtherwiseThanSupply : Prop)
    : Prop :=
  c.sectionApplies "323.3" ∧
    (qualifiedSeizureAfter1993 ∧ beginsUseOtherwiseThanSupply)

/-- Section 324. Captures gate for special tax treatment. -/
def creditorActualSaleRuleApplies (c : Context)
    (actualTaxableSale section320Movable noEarlierDeemedAcquisition notRoadVehicleOrRegistrationExempt noTaxOnHypotheticalPurchase section324_1Exception : Prop)
    : Prop :=
  c.sectionApplies "324" ∧
    (actualTaxableSale ∧ section320Movable ∧ noEarlierDeemedAcquisition ∧ notRoadVehicleOrRegistrationExempt ∧ noTaxOnHypotheticalPurchase ∧ ¬ section324_1Exception)

/-- Section 324.1. Captures exception to §324. -/
def outsideOrZeroRatedCreditorSaleExcluded (c : Context)
    (saleOutsideQuebecOrZeroRated seizedBefore1994 specifiedPropertyAbovePrescribedValue : Prop)
    : Prop :=
  c.sectionApplies "324.1" ∧
    (saleOutsideQuebecOrZeroRated ∧ (seizedBefore1994 ∨ specifiedPropertyAbovePrescribedValue))

/-- Section 324.2. Captures qualifying lease/licence gateway. -/
def creditorFirstLeaseIntervalRuleApplies (c : Context)
    (taxableFirstIntervalSupply section320Movable noEarlierDeemedAcquisition notRoadVehicleOrRegistrationExempt noTaxOnHypotheticalPurchase section324_3Exception : Prop)
    : Prop :=
  c.sectionApplies "324.2" ∧
    (taxableFirstIntervalSupply ∧ section320Movable ∧ noEarlierDeemedAcquisition ∧ notRoadVehicleOrRegistrationExempt ∧ noTaxOnHypotheticalPurchase ∧ ¬ section324_3Exception)

/-- Section 324.3. Captures §324.2 exclusion counterparts. -/
def outsideOrZeroRatedCreditorLeaseExcluded (c : Context)
    (supplyOutsideQuebecOrZeroRated seizedBefore1994 specifiedPropertyAbovePrescribedValue : Prop)
    : Prop :=
  c.sectionApplies "324.3" ∧
    (supplyOutsideQuebecOrZeroRated ∧ (seizedBefore1994 ∨ specifiedPropertyAbovePrescribedValue))

/-- Section 324.4. Captures deeming for §§320–324.3, 324.5 and 324.6. -/
def voluntaryTransferDeemedSeizure (c : Context)
    (voluntaryTransfer satisfiesDebtOrObligationInDefault : Prop)
    : Prop :=
  c.sectionApplies "324.4" ∧
    (voluntaryTransfer ∧ satisfiesDebtOrObligationInDefault)

/-- Section 324.5. Captures deemed seizure immediately before supply and creditor as supplier. -/
def creditorDeemedSupplierAfterExerciseOfRight (c : Context)
    (qualifyingRightExercisedToSatisfyDebt courtSection323 receiverAuthorized : Prop)
    : Prop :=
  c.sectionApplies "324.5" ∧
    (qualifyingRightExercisedToSatisfyDebt ∧ ¬ courtSection323 ∧ ¬ receiverAuthorized)

/-- Section 324.5.1. Captures statutory redemption trigger. -/
def redemptionAfterTaxedFirstSupplyGate (c : Context)
    (qualifyingCreditorCausedFirstSupply taxAmountPaidByRecipient debtorExercisedRedemptionUnderLawOrAgreement : Prop)
    : Prop :=
  c.sectionApplies "324.5.1" ∧
    (qualifyingCreditorCausedFirstSupply ∧ taxAmountPaidByRecipient ∧ debtorExercisedRedemptionUnderLawOrAgreement)

/-- Section 324.6. Captures Division VI priority and specified displaced provisions. -/
def receivershipDivisionDisplacesCreditorRules (c : Context)
    (creditorIsReceiverOrAppointedReceiverMandatary exercisesSeizureOrRepossessionForDebt : Prop)
    : Prop :=
  c.sectionApplies "324.6" ∧
    (creditorIsReceiverOrAppointedReceiverMandatary ∧ exercisesSeizureOrRepossessionForDebt)

/-- Section 324.7. Captures statutory period split using serial days. -/
def deathReportingPeriods (c : Context)
    (deathDay finalPersonalPeriodEnd successionPeriodStart originalPeriodEnd successionPeriodEnd : Nat)
    : Prop :=
  c.sectionApplies "324.7" ∧
    (finalPersonalPeriodEnd = deathDay ∧ successionPeriodStart = deathDay + 1 ∧ successionPeriodEnd = originalPeriodEnd)

/-- Section 324.8. Captures trustee inclusion and receiver exclusion for §§324.9–326. -/
def successionRepresentativeWithinTrusteeDefinition (c : Context)
    (personalRepresentativeOfDeceased section310Receiver : Prop)
    : Prop :=
  c.sectionApplies "324.8" ∧
    (personalRepresentativeOfDeceased ∧ ¬ section310Receiver)

/-- Section 324.9. Captures trustee obligation scope subject to §324.10. -/
def trusteeObligationSatisfactionRequired (c : Context)
    (obligationImposedOnTrustBeforeOrDuringTrusteeship section324_10Allows : Prop)
    : Prop :=
  c.sectionApplies "324.9" ∧
    (obligationImposedOnTrustBeforeOrDuringTrusteeship ∧ section324_10Allows)

/-- Section 324.10. Captures pre-tenure cap. -/
def trusteePriorAmountLiabilityWithinCap (c : Context)
    (priorTrustAmountPayableOrRemittable : Prop)
    (liability trustPropertyAndMoneyUnderControl : Nat)
    : Prop :=
  c.sectionApplies "324.10" ∧
    (priorTrustAmountPayableOrRemittable ∧ liability ≤ trustPropertyAndMoneyUnderControl)

/-- Section 324.11. Captures ministerial waiver gateway. -/
def personalRepresentativeReturnWaivable (c : Context)
    (representativeOfDeceased filingPeriodEndsNoLaterThanDeath : Prop)
    : Prop :=
  c.sectionApplies "324.11" ∧
    (representativeOfDeceased ∧ filingPeriodEndsNoLaterThanDeath)

/-- Section 324.12. Captures attribution. -/
def trusteeActsAttributedToTrust (c : Context)
    (actedInCapacityOfTrustee : Prop)
    : Prop :=
  c.sectionApplies "324.12" ∧
    (actedInCapacityOfTrustee)

/-- Section 325. Captures deemed sale amount. -/
def interVivosSettlementDeemedConsideration (c : Context)
    (settledPropertyOnInterVivosTrust : Prop)
    (taxationActProceeds consideration : Nat)
    : Prop :=
  c.sectionApplies "325" ∧
    (settledPropertyOnInterVivosTrust ∧ consideration = taxationActProceeds)

/-- Section 326. Captures deemed supplier, place and amount of consideration. -/
def trustDistributionDeemedSupply (c : Context)
    (trusteeDistributedTrustProperty : Prop)
    (deliveryPlace supplyPlace : String)
    (taxationActProceeds consideration : Nat)
    : Prop :=
  c.sectionApplies "326" ∧
    (trusteeDistributedTrustProperty ∧ supplyPlace = deliveryPlace ∧ consideration = taxationActProceeds)

/-- Section 327. Captures definition used in the division. -/
def dropShipmentNonresidentPerson (c : Context)
    (nonresidentOfQuebec unregisteredUnderChapterVIIIDivisionI : Prop)
    : Prop :=
  c.sectionApplies "327" ∧
    (nonresidentOfQuebec ∧ unregisteredUnderChapterVIIIDivisionI)

/-- Section 327.1. Captures statutory gateway. -/
def dropShipmentDeemingGate (c : Context)
    (registrantQualifyingTransaction transferOfPossessionInQuebec statutoryRecipientAndUseConditions exceptionApplies : Prop)
    : Prop :=
  c.sectionApplies "327.1" ∧
    (registrantQualifyingTransaction ∧ transferOfPossessionInQuebec ∧ statutoryRecipientAndUseConditions ∧ ¬ exceptionApplies)

/-- Section 327.2. Captures registered consignee route. -/
def registeredConsigneeCertificateException (c : Context)
    (firstThreeRequirements327_1Met registeredConsignee qualifyingPurpose requiredConsigneeCertificateRetained : Prop)
    : Prop :=
  c.sectionApplies "327.2" ∧
    (firstThreeRequirements327_1Met ∧ registeredConsignee ∧ qualifyingPurpose ∧ requiredConsigneeCertificateRetained)

/-- Section 327.2.1. Captures owner certificate route. -/
def thirdPartyOwnerCertificateException (c : Context)
    (firstThreeRequirements327_1Met consigneeNotEntitledToIssue327_2Certificate registeredOwnerNeitherRegistrantNorConsignee ownerCertificateContainsRequiredStatements : Prop)
    : Prop :=
  c.sectionApplies "327.2.1" ∧
    (firstThreeRequirements327_1Met ∧ consigneeNotEntitledToIssue327_2Certificate ∧ registeredOwnerNeitherRegistrantNorConsignee ∧ ownerCertificateContainsRequiredStatements)

/-- Section 327.2.2. Captures platform exception with certificate. -/
def distributionPlatformSaleDeemedOutsideQuebec (c : Context)
    (firstThreeRequirements327_1Met taxableSaleToConsigneeDeemedBy477_18_4 otherwiseNonresidentSale platformRegistered certificateRetained : Prop)
    : Prop :=
  c.sectionApplies "327.2.2" ∧
    (firstThreeRequirements327_1Met ∧ taxableSaleToConsigneeDeemedBy477_18_4 ∧ otherwiseNonresidentSale ∧ platformRegistered ∧ certificateRetained)

/-- Section 327.3. Captures direct shipment route. -/
def registrantOutOfQuebecShipmentException (c : Context)
    (firstAndThirdRequirements327_1Met qualifyingRegistrantTransferCarrierOrDispatchOutsideQuebec : Prop)
    : Prop :=
  c.sectionApplies "327.3" ∧
    (firstAndThirdRequirements327_1Met ∧ qualifyingRegistrantTransferCarrierOrDispatchOutsideQuebec)

/-- Section 327.4. Captures retained-possession gateway. -/
def retainedPossessionAfterNonresidentSaleGate (c : Context)
    (quebecTaxableSaleByRegistrant nonresidentNonconsumer registrantHasAndRetainsPossession : Prop)
    : Prop :=
  c.sectionApplies "327.4" ∧
    (quebecTaxableSaleByRegistrant ∧ nonresidentNonconsumer ∧ registrantHasAndRetainsPossession)

/-- Section 327.5. Captures scope. -/
def noCertificateDepositaryTransferGate (c : Context)
    (registrantTransfersToDepositarySolelyForStorageOrShipment timelySection327_2CertificateDelivered : Prop)
    : Prop :=
  c.sectionApplies "327.5" ∧
    (registrantTransfersToDepositarySolelyForStorageOrShipment ∧ ¬ timelySection327_2CertificateDelivered)

/-- Section 327.6. Captures deemed absence of depositary possession. -/
def nonresidentDepositaryNoPossessionDeeming (c : Context)
    (nonresidentTransferToRegistrantSolelyForStorageOrShipment carrierPossessionSolelyForShipment claimsInputTaxRefund : Prop)
    : Prop :=
  c.sectionApplies "327.6" ∧
    (nonresidentTransferToRegistrantSolelyForStorageOrShipment ∧ (carrierPossessionSolelyForShipment ∨ ¬ claimsInputTaxRefund))

/-- Section 327.6.1. Captures lease transition gateway. -/
def newLesseeTransitionGate (c : Context)
    (registeredLesseeTaxableLeaseFromNonresident priorDeemingUnder327_6_2 qualifiesUnderPriorLesseeOrThirdPossessorBranch commercialServiceRetentionException : Prop)
    : Prop :=
  c.sectionApplies "327.6.1" ∧
    (registeredLesseeTaxableLeaseFromNonresident ∧ ¬ priorDeemingUnder327_6_2 ∧ qualifiesUnderPriorLesseeOrThirdPossessorBranch ∧ ¬ commercialServiceRetentionException)

/-- Section 327.6.2. Captures sale/leaseback route. -/
def saleAndLeasebackDeemedOutsideQuebec (c : Context)
    (quebecTaxableSaleByRegistrantToNonresidentNonconsumer sameRegistrantActualOrIntendedLesseeAtDelivery : Prop)
    : Prop :=
  c.sectionApplies "327.6.2" ∧
    (quebecTaxableSaleByRegistrantToNonresidentNonconsumer ∧ sameRegistrantActualOrIntendedLesseeAtDelivery)

/-- Section 327.6.3. Captures interval up to earliest specified event, using a common orderable time scale. -/
def lesseeRetainsDeemedPossessionUntilEarliestEvent (c : Context)
    (qualifyingLesseePossessionStart conditionOfSecondParagraphMet : Prop)
    (startDay earliestApplicableEnd observationDay : Nat)
    : Prop :=
  c.sectionApplies "327.6.3" ∧
    (qualifyingLesseePossessionStart ∧ conditionOfSecondParagraphMet ∧ startDay ≤ observationDay ∧ observationDay < earliestApplicableEnd)

/-- Section 327.6.4. Captures first transfer route. -/
def lesseeDeemedToTransferFromThirdPerson (c : Context)
    (qualifyingNonresidentLease otherRegistrantPossessesForSpecifiedServiceAndRetainsDuringLease thirdPersonCausesTransferDuringLease thirdPersonAlsoQualifyingServiceRegistrant : Prop)
    : Prop :=
  c.sectionApplies "327.6.4" ∧
    (qualifyingNonresidentLease ∧ otherRegistrantPossessesForSpecifiedServiceAndRetainsDuringLease ∧ thirdPersonCausesTransferDuringLease ∧ ¬ thirdPersonAlsoQualifyingServiceRegistrant)

/-- Section 327.6.5. Captures end-of-lease conditions and transfer deemed by lessee. -/
def endOfLeasePossessionTransferDeemed (c : Context)
    (qualifyingNonresidentLease otherPersonPossessesImmediatelyAfterEnd barredServiceRegistrant lesseeRetainsUnderAnotherLease anotherRegisteredLesseePossessesAtEnd : Prop)
    : Prop :=
  c.sectionApplies "327.6.5" ∧
    (qualifyingNonresidentLease ∧ otherPersonPossessesImmediatelyAfterEnd ∧ ¬ barredServiceRegistrant ∧ ¬ lesseeRetainsUnderAnotherLease ∧ ¬ anotherRegisteredLesseePossessesAtEnd)

/-- Section 327.6.6. Captures one substitute-property route. -/
def manufacturingSubstitutePropertyDeeming (c : Context)
    (registrantAcquiredOriginalForManufacturingService substituteIncorporatedOrDirectlyUsed additionalStatutoryConditions : Prop)
    : Prop :=
  c.sectionApplies "327.6.6" ∧
    (registrantAcquiredOriginalForManufacturingService ∧ substituteIncorporatedOrDirectlyUsed ∧ additionalStatutoryConditions)

/-- Section 327.7. Captures attribution gateway. -/
def taxPaymentAttributedForRefundOrRebate (c : Context)
    (qualifyingNonresidentSupplyOrPossessionTransfer nonresidentPaidEligibleTax evidenceSatisfactoryToMinister requiredTimingOrTransferConditions : Prop)
    : Prop :=
  c.sectionApplies "327.7" ∧
    (qualifyingNonresidentSupplyOrPossessionTransfer ∧ nonresidentPaidEligibleTax ∧ evidenceSatisfactoryToMinister ∧ requiredTimingOrTransferConditions)

/-- Section 327.7.1. Captures §449 exclusion and nonresident duplicative recovery bar. -/
def nonresidentDuplicateRecoveryBar (c : Context)
    (particularPersonDeemedToPayUnder327_7FirstParagraph1 : Prop)
    : Prop :=
  c.sectionApplies "327.7.1" ∧
    (particularPersonDeemedToPayUnder327_7FirstParagraph1)

/-- Section 327.8. Captures flight or voyage definition. -/
def outsideFlightOrVoyageDefined (c : Context)
    (aircraftOrVesselOperatedInPassengerTransportBusiness originatingAndTerminatingInQuebec : Prop)
    : Prop :=
  c.sectionApplies "327.8" ∧
    (aircraftOrVesselOperatedInPassengerTransportBusiness ∧ ¬ originatingAndTerminatingInQuebec)

/-- Section 327.9. Captures deemed place of non-transport onboard supply. -/
def onboardSupplyDeemedOutsideQuebec (c : Context)
    (supplyToIndividualOnOutsideFlightOrVoyage corporealMovableDeliveredAboard nonPassengerTransportServiceWhollyPerformedAboard : Prop)
    : Prop :=
  c.sectionApplies "327.9" ∧
    (supplyToIndividualOnOutsideFlightOrVoyage ∧ (corporealMovableDeliveredAboard ∨ nonPassengerTransportServiceWhollyPerformedAboard))

/-- Section 327.10. Captures definition cross-reference. -/
def distributionUsesTaxationActDefinition (c : Context)
    (distributionUnderTaxationAct308_0_1 : Prop)
    : Prop :=
  c.sectionApplies "327.10" ∧
    (distributionUnderTaxationAct308_0_1)

/-- Section 328. Captures dual 90% threshold for issued outstanding fully voting shares. -/
def qualifyingSubsidiaryThreshold (c : Context)
    (holdsQualifyingVotingControl : Prop)
    (ownedValue totalValue ownedNumber totalNumber : Nat)
    : Prop :=
  c.sectionApplies "328" ∧
    (holdsQualifyingVotingControl ∧ 9 * totalValue ≤ 10 * ownedValue ∧ 9 * totalNumber ≤ 10 * ownedNumber)

/-- Section 329. Captures three extended classes. -/
def extendedQualifyingSubsidiary (c : Context)
    (subsidiaryOfQualifyingSubsidiary bothCreditUnions sameMutualInsuranceGroup : Prop)
    : Prop :=
  c.sectionApplies "329" ∧
    (subsidiaryOfQualifyingSubsidiary ∨ bothCreditUnions ∨ sameMutualInsuranceGroup)

/-- Section 329.1. Captures group routes and applicable relationship tests. -/
def qualifyingGroupDefined (c : Context)
    (allCorporationsAndPairwiseRelatedUnder332_333 specifiedPartnershipOrMixedGroupAndPairwiseRelatedUnder331_2_3 : Prop)
    : Prop :=
  c.sectionApplies "329.1" ∧
    (allCorporationsAndPairwiseRelatedUnder332_333 ∨ specifiedPartnershipOrMixedGroupAndPairwiseRelatedUnder331_2_3)

/-- Section 330. Captures group test. -/
def closelyRelatedGroupDefined (c : Context)
    (corporations pairwiseCloselyRelated eachRegisteredAndCanadianResidentAfterDeemings : Prop)
    : Prop :=
  c.sectionApplies "330" ∧
    (corporations ∧ pairwiseCloselyRelated ∧ eachRegisteredAndCanadianResidentAfterDeemings)

/-- Section 330.1. Captures membership and additional commercial status condition. -/
def qualifyingGroupMemberBaseGate (c : Context)
    (registrant quebecResidentCorporationOrSpecifiedPartnershipAllMembersResident qualifyingGroupMember election297_0_2_1InEffect assetOrSupplyTestMet : Prop)
    : Prop :=
  c.sectionApplies "330.1" ∧
    (registrant ∧ quebecResidentCorporationOrSpecifiedPartnershipAllMembersResident ∧ qualifyingGroupMember ∧ ¬ election297_0_2_1InEffect ∧ assetOrSupplyTestMet)

/-- Section 331. Captures two categories. -/
def specifiedGroupMemberDefined (c : Context)
    (qualifyingMember temporaryMemberDuringQualifyingReorganization : Prop)
    : Prop :=
  c.sectionApplies "331" ∧
    (qualifyingMember ∨ temporaryMemberDuringQualifyingReorganization)

/-- Section 331.0.1. Captures base gate; verify reorganization transfer and other statutory requirements. -/
def temporaryGroupMemberBaseGate (c : Context)
    (registeredQuebecCorporation memberOfGroup qualifiesNormally incompatibleElectionInEffect receivesQualifyingReorganizationSupply : Prop)
    : Prop :=
  c.sectionApplies "331.0.1" ∧
    (registeredQuebecCorporation ∧ memberOfGroup ∧ ¬ qualifiesNormally ∧ ¬ incompatibleElectionInEffect ∧ receivesQualifyingReorganizationSupply)

/-- Section 331.1. Captures eligible membership types. -/
def specifiedPartnershipDefined (c : Context)
    (isPartnership allMembersCorporationsOrPartnerships : Prop)
    : Prop :=
  c.sectionApplies "331.1" ∧
    (isPartnership ∧ allMembersCorporationsOrPartnerships)

/-- Section 331.2. Captures one ownership route. -/
def specifiedPartnershipRelatedByOwnershipOfOtherPartnership (c : Context)
    (specifiedPartnership otherSpecifiedPartnership ownsSubstantiallyAllOtherInterestsAloneOrWithGroup : Prop)
    : Prop :=
  c.sectionApplies "331.2" ∧
    (specifiedPartnership ∧ otherSpecifiedPartnership ∧ ownsSubstantiallyAllOtherInterestsAloneOrWithGroup)

/-- Section 331.3. Captures common-entity deeming. -/
def specifiedPartnershipCommonConnectionRelated (c : Context)
    (bothCloselyRelatedUnder331_2ToSameCorporationOrSpecifiedPartnership : Prop)
    : Prop :=
  c.sectionApplies "331.3" ∧
    (bothCloselyRelatedUnder331_2ToSameCorporationOrSpecifiedPartnership)

/-- Section 331.4. Captures membership, income and winding-up entitlements, and direction of business. -/
def partnershipSubstantiallyAllInterestBaseGate (c : Context)
    (eachHolderIsMember receivesRequiredIncomeShare receivesRequiredResidualShare ableToDirectBusinessOrWouldWithoutSecurityInterests : Prop)
    : Prop :=
  c.sectionApplies "331.4" ∧
    (eachHolderIsMember ∧ receivesRequiredIncomeShare ∧ receivesRequiredResidualShare ∧ ableToDirectBusinessOrWouldWithoutSecurityInterests)

/-- Section 332. Captures 90% branch; verify eligible owner classes and other deeming. -/
def corporationsRelatedByQualifyingOwner (c : Context)
    (qualifyingLinkedOwner holdsQualifyingVotingControl : Prop)
    (ownedValue totalValue ownedNumber totalNumber : Nat)
    : Prop :=
  c.sectionApplies "332" ∧
    (qualifyingLinkedOwner ∧ holdsQualifyingVotingControl ∧ 9 * totalValue ≤ 10 * ownedValue ∧ 9 * totalNumber ≤ 10 * ownedNumber)

/-- Section 332.1. Captures 90% component for each included matter. -/
def qualifyingVotingThresholdPerMatter (c : Context)
    (includedMatter : Prop)
    (heldVotes totalVotes : Nat)
    : Prop :=
  c.sectionApplies "332.1" ∧
    (includedMatter ∧ 9 * totalVotes ≤ 10 * heldVotes)

/-- Section 333. Captures mutual close relatedness. -/
def corporationsRelatedThroughCommonCorporation (c : Context)
    (bothRelatedUnder332ToSameCorporation : Prop)
    : Prop :=
  c.sectionApplies "333" ∧
    (bothRelatedUnder332ToSameCorporation)

/-- Section 333.1. Captures corporate deeming for the two specified provisions. -/
def mutualInsuranceFundDeemedCorporation (c : Context)
    (investmentFundMemberOfMutualInsuranceGroup for332Or333 : Prop)
    : Prop :=
  c.sectionApplies "333.1" ∧
    (investmentFundMemberOfMutualInsuranceGroup ∧ for332Or333)

/-- Section 333.2. Captures disqualifying third-party rights for §332.1. -/
def votingShareDeemedNotOwned (c : Context)
    (thirdPartyCanControlVotes excludedDeathBankruptcyOrDisabilityContingency thirdPartyCloselyRelated : Prop)
    : Prop :=
  c.sectionApplies "333.2" ∧
    (thirdPartyCanControlVotes ∧ ¬ excludedDeathBankruptcyOrDisabilityContingency ∧ ¬ thirdPartyCloselyRelated)

/-- Section 334. Captures no-consideration deeming and named exceptions. -/
def groupElectionTreatsSupplyAsNoConsideration (c : Context)
    (post2014JointElectionFiledBySpecifiedMembers inEffectAtTaxableSupply immovableSold exclusiveCommercialUse otherException : Prop)
    : Prop :=
  c.sectionApplies "334" ∧
    (post2014JointElectionFiledBySpecifiedMembers ∧ inEffectAtTaxableSupply ∧ ¬ immovableSold ∧ exclusiveCommercialUse ∧ ¬ otherException)

/-- Section 334.1. Captures statutory filing deeming. -/
def pre2015GroupElectionDeemedUnfiled (c : Context)
    (section334ElectionFiledBefore2015 : Prop)
    : Prop :=
  c.sectionApplies "334.1" ∧
    (section334ElectionFiledBefore2015)

/-- Section 335. Captures earliest of both status changes and joint revocation if all dates exist. -/
def groupElectionEndsAtEarliest (c : Context)
    (firstMemberStatusEndsDay secondMemberStatusEndsDay jointRevocationDay electionEnd : Nat)
    : Prop :=
  c.sectionApplies "335" ∧
    (electionEnd = min firstMemberStatusEndsDay (min secondMemberStatusEndsDay jointRevocationDay))

/-- Section 335.1. Captures election/revocation form. -/
def groupElectionFormComplies (c : Context)
    (prescribedForm prescribedInformation effectiveDaySpecified : Prop)
    : Prop :=
  c.sectionApplies "335.1" ∧
    (prescribedForm ∧ prescribedInformation ∧ effectiveDaySpecified)

/-- Section 335.2. Captures solidary liability in election context. -/
def groupElectionFailureSolidaryLiability (c : Context)
    (failureToAccountOrPayAsRequired taxAttributableToSupplyBetweenParties validElectionInEffect earlierExpiredOrPurportedElection actingAsInEffect : Prop)
    : Prop :=
  c.sectionApplies "335.2" ∧
    (failureToAccountOrPayAsRequired ∧ taxAttributableToSupplyBetweenParties ∧ (validElectionInEffect ∨ (earlierExpiredOrPurportedElection ∧ actingAsInEffect)))

/-- Section 337.2. Captures designation and hypothetical entity test. -/
def smallSupplierDivisionDefined (c : Context)
    (eligibleDesignation separatedUnassociatedSmallSupplierTestMet : Prop)
    : Prop :=
  c.sectionApplies "337.2" ∧
    (eligibleDesignation ∧ separatedUnassociatedSmallSupplierTestMet)

/-- Section 338. Captures application gateway. -/
def eligibleDivisionApplicationPermitted (c : Context)
    (publicServiceBody activitiesInSeparateDivisions prescribedFormAndInformation : Prop)
    : Prop :=
  c.sectionApplies "338" ∧
    (publicServiceBody ∧ activitiesInSeparateDivisions ∧ prescribedFormAndInformation)

/-- Section 339. Captures separate records and identity, and the 365-day requested-revocation limit. -/
def eligibleDivisionDesignationPermitted (c : Context)
    (applicationUnder338 separatelyIdentifiable separateRecordsAndAccounting noRequestBasedRevocationEffectiveWithin365Days : Prop)
    : Prop :=
  c.sectionApplies "339" ∧
    (applicationUnder338 ∧ separatelyIdentifiable ∧ separateRecordsAndAccounting ∧ noRequestBasedRevocationEffectiveWithin365Days)

/-- Section 340. Captures discretionary grounds. -/
def eligibleDivisionDesignationRevocable (c : Context)
    (noLongerSeparatelyIdentifiable noSeparateAccounting writtenRequestOfBody : Prop)
    : Prop :=
  c.sectionApplies "340" ∧
    (noLongerSeparatelyIdentifiable ∨ noSeparateAccounting ∨ writtenRequestOfBody)

/-- Section 341. Captures notice of §340 revocation. -/
def divisionRevocationNoticeComplies (c : Context)
    (writtenNoticeSentToBody specifiesEffectiveDate : Prop)
    : Prop :=
  c.sectionApplies "341" ∧
    (writtenNoticeSentToBody ∧ specifiesEffectiveDate)

/-- Section 341.0.1. Captures absence of parallel application. -/
def federalDivisionApplicationDispensesWithProvincialApplication (c : Context)
    (federalApplicationUnderExcise129_2 : Prop)
    : Prop :=
  c.sectionApplies "341.0.1" ∧
    (federalApplicationUnderExcise129_2)

/-- Section 341.1. Captures deemed supply immediately before transition. -/
def newSmallSupplierDivisionDeemedSupplyGate (c : Context)
    (bodyRemainsRegistrant becomesSmallSupplierDivision qualifyingNoncapitalPropertyPreviouslyCommercial thenHeldPrimarilyForDivision : Prop)
    : Prop :=
  c.sectionApplies "341.1" ∧
    (bodyRemainsRegistrant ∧ becomesSmallSupplierDivision ∧ qualifyingNoncapitalPropertyPreviouslyCommercial ∧ thenHeldPrimarilyForDivision)

/-- Section 341.2. Routes covered tax to §341.3 for input refund and net tax. -/
def advanceRentOrServiceTaxRuleGate (c : Context)
    (becomesSmallSupplierDivision bodyRemainsRegistered taxPaidOrPayableInOrBeforePeriod qualifyingConsideration : Prop)
    : Prop :=
  c.sectionApplies "341.2" ∧
    (becomesSmallSupplierDivision ∧ bodyRemainsRegistered ∧ taxPaidOrPayableInOrBeforePeriod ∧ qualifyingConsideration)

/-- Section 341.3. Captures A × B with whole-percent examples before rounding. -/
def excludedRefundAmount (c : Context)
    (taxUnder341_2 : Prop)
    (taxAmount usePercentage excludedAmount : Nat)
    : Prop :=
  c.sectionApplies "341.3" ∧
    (taxUnder341_2 ∧ usePercentage ≤ 100 ∧ 100 * excludedAmount = taxAmount * usePercentage)

/-- Section 341.4. Captures exclusion and deemed nonregistrant supply. -/
def smallSupplierDivisionConsiderationExcluded (c : Context)
    (taxableSupplyThroughDivision considerationDueOrPaidEarlyDuringSmallSupplierStatus statutoryException : Prop)
    : Prop :=
  c.sectionApplies "341.4" ∧
    (taxableSupplyThroughDivision ∧ considerationDueOrPaidEarlyDuringSmallSupplierStatus ∧ ¬ statutoryException)

/-- Section 341.5. Captures first input refund exclusion. -/
def smallSupplierNoncapitalTaxExcludedFromRefund (c : Context)
    (taxPaidOrPayableByBody acquisitionOrBringingIntoQuebec noncapitalNonImprovement propertyForSmallSupplierDivisionActivities : Prop)
    : Prop :=
  c.sectionApplies "341.5" ∧
    (taxPaidOrPayableByBody ∧ acquisitionOrBringingIntoQuebec ∧ noncapitalNonImprovement ∧ propertyForSmallSupplierDivisionActivities)

/-- Section 341.6. Captures exclusion extent tied to intended use at interval start. -/
def smallSupplierLeaseIntervalTaxExcluded (c : Context)
    (periodicPaymentForCoveredLeaseInterval intendedForSmallSupplierActivitiesAtIntervalStart : Prop)
    : Prop :=
  c.sectionApplies "341.6" ∧
    (periodicPaymentForCoveredLeaseInterval ∧ intendedForSmallSupplierActivitiesAtIntervalStart)

/-- Section 341.7. Captures deemed-supply gateway. -/
def conversionToSmallSupplierUseGate (c : Context)
    (registeredBody noncapitalProperty primarilySmallSupplierUseAfter previouslyCommercialNotPrimarilySmallSupplier exception341_1Or209 : Prop)
    : Prop :=
  c.sectionApplies "341.7" ∧
    (registeredBody ∧ noncapitalProperty ∧ primarilySmallSupplierUseAfter ∧ previouslyCommercialNotPrimarilySmallSupplier ∧ ¬ exception341_1Or209)

/-- Section 341.8. Captures lesser-of formula. -/
def conversionFromSmallSupplierDeemedTax (c : Context)
    (qualifyingUseChange section207Applies : Prop)
    (netEarlierTax fmvTax deemedTax : Nat)
    : Prop :=
  c.sectionApplies "341.8" ∧
    (qualifyingUseChange ∧ ¬ section207Applies ∧ deemedTax = min netEarlierTax fmvTax)

/-- Section 341.9. Captures purpose-limited reclassification. -/
def smallSupplierActivityDeemedNonCommercialForCapital (c : Context)
    (activityThroughSmallSupplierDivision relevantCapitalRefundOrSubdivision5Purpose : Prop)
    : Prop :=
  c.sectionApplies "341.9" ∧
    (activityThroughSmallSupplierDivision ∧ relevantCapitalRefundOrSubdivision5Purpose)

/-- Section 342. Captures branch deeming application gateway. -/
def unincorporatedOrganizationsJointBranchApplication (c : Context)
    (bothUnincorporated memberOfOther jointPrescribedApplication : Prop)
    : Prop :=
  c.sectionApplies "342" ∧
    (bothUnincorporated ∧ memberOfOther ∧ jointPrescribedApplication)

/-- Section 343. Captures effect and remaining live exception. -/
def approvedOrganizationDeemedBranch (c : Context)
    (applicationApprovedInWriting separatePersonPurposeUnder339 : Prop)
    : Prop :=
  c.sectionApplies "343" ∧
    (applicationApprovedInWriting ∧ ¬ separatePersonPurposeUnder339)

/-- Section 344. Captures discretionary revocation and resulting separate-person status. -/
def organizationBranchApprovalRevocable (c : Context)
    (writtenRequestFromEitherOrganization : Prop)
    : Prop :=
  c.sectionApplies "344" ∧
    (writtenRequestFromEitherOrganization)

/-- Section 345. Captures revocation notice requirements. -/
def organizationRevocationNoticeComplies (c : Context)
    (writtenNoticeSentToAffectedOrganizations effectiveDaySpecified : Prop)
    : Prop :=
  c.sectionApplies "345" ∧
    (writtenNoticeSentToAffectedOrganizations ∧ effectiveDaySpecified)

/-- Section 345.1. Captures member-capacity attribution; verify exceptions. -/
def partnershipMemberActsAttributedToPartnership (c : Context)
    (actedAsPartnershipMember : Prop)
    : Prop :=
  c.sectionApplies "345.1" ∧
    (actedAsPartnershipMember)

/-- Section 345.2. Captures paragraph 1. -/
def offAccountAcquisitionNotAttributedToPartnership (c : Context)
    (memberAcquiredOrBroughtIntoQuebecForPartnershipActivities notOnPartnershipAccount section212Exception : Prop)
    : Prop :=
  c.sectionApplies "345.2" ∧
    (memberAcquiredOrBroughtIntoQuebecForPartnershipActivities ∧ notOnPartnershipAccount ∧ ¬ section212Exception)

/-- Section 345.3. Captures consideration timing in paragraph 1. -/
def paymentDeemedConsiderationForMemberSupply (c : Context)
    (memberOrProspectiveMember suppliedOutsidePartnershipActivities acquiredExclusivelyForPartnershipCommercialActivities amountPaidOrCredited : Prop)
    : Prop :=
  c.sectionApplies "345.3" ∧
    (memberOrProspectiveMember ∧ suppliedOutsidePartnershipActivities ∧ acquiredExclusivelyForPartnershipCommercialActivities ∧ amountPaidOrCredited)

/-- Section 345.4. Captures full fair market value, including recipient’s interest. -/
def partnershipPropertyDispositionDeemedConsideration (c : Context)
    (qualifyingMemberOrFormerMemberDisposition : Prop)
    (fmvBeforeDisposition deemedConsideration : Nat)
    : Prop :=
  c.sectionApplies "345.4" ∧
    (qualifyingMemberOrFormerMemberDisposition ∧ deemedConsideration = fmvBeforeDisposition)

/-- Section 345.5. Captures scope gateway. -/
def partnerSolidaryLiabilityGate (c : Context)
    (currentOrFormerMember onlyLimitedPartner qualifyingPartnershipObligation : Prop)
    : Prop :=
  c.sectionApplies "345.5" ∧
    (currentOrFormerMember ∧ ¬ onlyLimitedPartner ∧ qualifyingPartnershipObligation)

/-- Section 345.6. Captures registered continuity. -/
def partnershipContinuesUntilRegistrationCancelled (c : Context)
    (wouldOtherwiseCease registrationCancelled : Prop)
    : Prop :=
  c.sectionApplies "345.6" ∧
    (wouldOtherwiseCease ∧ ¬ registrationCancelled)

/-- Section 345.7. Captures continuity and registration exception. -/
def replacementPartnershipDeemedContinuation (c : Context)
    (predecessorWouldCease predecessorMemberMajorityHeldOverHalfCapital compriseNewMemberMajority transferredSubstantiallyAllDistributedProperty newPartnershipRegisteredOrApplied : Prop)
    : Prop :=
  c.sectionApplies "345.7" ∧
    (predecessorWouldCease ∧ predecessorMemberMajorityHeldOverHalfCapital ∧ compriseNewMemberMajority ∧ transferredSubstantiallyAllDistributedProperty ∧ ¬ newPartnershipRegisteredOrApplied)

/-- Section 345.8. Captures capacity and outside-activities deeming. -/
def generalPartnerManagementServiceOutsidePartnershipActivities (c : Context)
    (generalPartnerOfInvestmentLimitedPartnership rendersManagementOrAdministrativeServiceToIt : Prop)
    : Prop :=
  c.sectionApplies "345.8" ∧
    (generalPartnerOfInvestmentLimitedPartnership ∧ rendersManagementOrAdministrativeServiceToIt)

/-- Section 346. Captures election eligibility. -/
def jointVentureElectionGate (c : Context)
    (operatorRegistrant nonPartnershipJointVenture writtenAgreement qualifyingActivity jointElectionByOperatorAndCoventurer : Prop)
    : Prop :=
  c.sectionApplies "346" ∧
    (operatorRegistrant ∧ nonPartnershipJointVenture ∧ writtenAgreement ∧ qualifyingActivity ∧ jointElectionByOperatorAndCoventurer)

/-- Section 346.1. Captures exception to §346(1). -/
def jointVentureAcquisitionAttributionExcluded (c : Context)
    (operatorAcquiresOrBringsInForCoventurer noncommercialPurpose qualifyingOperatorCategory : Prop)
    : Prop :=
  c.sectionApplies "346.1" ∧
    (operatorAcquiresOrBringsInForCoventurer ∧ noncommercialPurpose ∧ qualifyingOperatorCategory)

/-- Section 346.2. Captures joint revocation authority. -/
def jointVentureElectionRevocableJointly (c : Context)
    (jointElectionAlreadyMade jointRevocation : Prop)
    : Prop :=
  c.sectionApplies "346.2" ∧
    (jointElectionAlreadyMade ∧ jointRevocation)

/-- Section 346.3. Captures election and revocation form requirements. -/
def jointVentureInstrumentFormComplies (c : Context)
    (prescribedForm prescribedInformation effectiveDateSpecified : Prop)
    : Prop :=
  c.sectionApplies "346.3" ∧
    (prescribedForm ∧ prescribedInformation ∧ effectiveDateSpecified)

/-- Section 346.4. Captures solidary liability for covered activities. -/
def jointVentureElectionSolidaryLiability (c : Context)
    (actualOrPurported346Election obligationFromCoveredActivitiesByOrAttributableToOperatorForCoventurer : Prop)
    : Prop :=
  c.sectionApplies "346.4" ∧
    (actualOrPurported346Election ∧ obligationFromCoveredActivitiesByOrAttributableToOperatorForCoventurer)

/-- Section 347. Captures historical election deeming. -/
def historicalJointVentureElectionDeemed (c : Context)
    (qualifyingAgreementBeforeJuly1_1992 operatorFiledFirstPeriodBeginningAfterJune30_1992 treatedAllCoveredTransactionsAsOperators timelyWrittenNotice noTimelyWrittenObjection : Prop)
    : Prop :=
  c.sectionApplies "347" ∧
    (qualifyingAgreementBeforeJuly1_1992 ∧ operatorFiledFirstPeriodBeginningAfterJune30_1992 ∧ treatedAllCoveredTransactionsAsOperators ∧ timelyWrittenNotice ∧ noTimelyWrittenObjection)

/-- Section 348. Captures election with operator at acquisition. -/
def acquirerDeemedJointVenturerElection (c : Context)
    (transferorElectionInEffect transfereeJoinsByAcquiringInterestFromTransferor : Prop)
    : Prop :=
  c.sectionApplies "348" ∧
    (transferorElectionInEffect ∧ transfereeJoinsByAcquiringInterestFromTransferor)

/-- Section 349. Captures designation throughout new taxation year. -/
def amalgamatedCorporationDeemedFinancialInstitution (c : Context)
    (corporationsMergedOrAmalgamated businessSameOrSimilarToImmediatelyPriorFinancialInstitution : Prop)
    : Prop :=
  c.sectionApplies "349" ∧
    (corporationsMergedOrAmalgamated ∧ businessSameOrSimilarToImmediatelyPriorFinancialInstitution)

/-- Section 350. Captures status for remainder of acquisition year. -/
def goingConcernAcquirerDeemedFinancialInstitution (c : Context)
    (acquiredGoingConcern sellerWasFinancialInstitutionImmediatelyBefore acquiredBusinessIsPrincipalImmediatelyAfter : Prop)
    : Prop :=
  c.sectionApplies "350" ∧
    (acquiredGoingConcern ∧ sellerWasFinancialInstitutionImmediatelyBefore ∧ acquiredBusinessIsPrincipalImmediatelyAfter)

/-- Section 350.0.1. Captures first actual-amount route. -/
def actualAmountIncludesRequiredTaxAmount (c : Context)
    (requiredToReportUnder350_0_3 taxAmountCurrentOrPriorFiscalYear : Prop)
    : Prop :=
  c.sectionApplies "350.0.1" ∧
    (requiredToReportUnder350_0_3 ∧ taxAmountCurrentOrPriorFiscalYear)

end QuebecLaw.QuebecSalesTax.Provisions811To930
