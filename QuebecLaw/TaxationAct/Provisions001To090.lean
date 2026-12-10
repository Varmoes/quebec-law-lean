import Std

namespace QuebecLaw.TaxationAct.Provisions001To090

/-- I-3, s. 1. Models the classification of enabling legislation for a labour-sponsored fund. -/
def labourSponsoredFundEnablingAct (verifiedApplicableVersion : Prop)
    (fondactionAct solidarityFundAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fondactionAct ∨ solidarityFundAct)

/-- I-3, s. 1.0.1. Models one cross-system interpretation rule. -/
def commonLawMovablePropertyReading (verifiedApplicableVersion : Prop)
    (appliesInCommonLawContext referencesMovableProperty readsPersonalPropertyWithAdaptations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesInCommonLawContext ∧ referencesMovableProperty → readsPersonalPropertyWithAdaptations)

/-- I-3, s. 1.1. Models the lease inclusion for immovable property. -/
def immovableRealRightIncludesLease (verifiedApplicableVersion : Prop)
    (immovableLease securityOnly treatedAsRealRight : Prop) : Prop :=
  verifiedApplicableVersion ∧ (immovableLease ∧ ¬ securityOnly → treatedAsRealRight)

/-- I-3, s. 1.2. Models continuity through a verified chain, subject to the express scope exclusion. -/
def chainOfReplacementProperty (verifiedApplicableVersion : Prop)
    (verifiedChainOfSubstitution paragraph618a treatmentAsReplacement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedChainOfSubstitution ∧ ¬ paragraph618a → treatmentAsReplacement)

/-- I-3, s. 1.3. Models the interpretation of class references for a class issued in series. -/
def classReferenceAsShareSeries (verifiedApplicableVersion : Prop)
    (classSharesIssuedInSeries referenceReadAsApplicableSeries : Prop) : Prop :=
  verifiedApplicableVersion ∧ (classSharesIssuedInSeries → referenceReadAsApplicableSeries)

/-- I-3, s. 1.5. Models inclusion of qualifying related transactions or events. -/
def seriesIncludesRelatedTransactions (verifiedApplicableVersion : Prop)
    (relatedTransactionOrEvent completedInContemplation includedInSeries : Prop) : Prop :=
  verifiedApplicableVersion ∧ (relatedTransactionOrEvent ∧ completedInContemplation → includedInSeries)

/-- I-3, s. 1.6. Models alignment with the depreciable-property availability timing. -/
def availableForUseAlignment (verifiedApplicableVersion : Prop)
    (partException : Prop) (wouldBeAvailableAsDepreciableDay actualAvailabilityDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ partException → actualAvailabilityDay = wouldBeAvailableAsDepreciableDay)

/-- I-3, s. 1.7. Models the statutory corporation designation irrespective of pecuniary gain. -/
def legalPersonIsCorporation (verifiedApplicableVersion : Prop)
    (legalPerson classifiedCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (legalPerson → classifiedCorporation)

/-- I-3, s. 1.8. Models the income or loss share ratio using separately verified amounts and a nonzero total. -/
def partnershipAgreedIncomeProportion (verifiedApplicableVersion : Prop)
    (memberShare partnershipTotal numerator denominator : Int) : Prop :=
  verifiedApplicableVersion ∧ (partnershipTotal ≠ 0 ∧ denominator ≠ 0 ∧ numerator * partnershipTotal = denominator * memberShare)

/-- I-3, s. 2. Models the inclusion of a taxpayer spouse’s parent in parent references. -/
def parentIncludesParentOfSpouse (verifiedApplicableVersion : Prop)
    (contextOverrides parentOfTaxpayerSpouse treatedAsParent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ contextOverrides ∧ parentOfTaxpayerSpouse → treatedAsParent)

/-- I-3, s. 2.1. Models the pre-regime owner branch. -/
def matrimonialRegimePreservesPriorOwner (verifiedApplicableVersion : Prop)
    (ownershipIndeterminateByRegime spousePreviouslyOwned otherwiseProvided deemedStillOwnedByThatSpouse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownershipIndeterminateByRegime ∧ spousePreviouslyOwned ∧ ¬ otherwiseProvided → deemedStillOwnedByThatSpouse)

/-- I-3, s. 2.1.1. Models disregard of retroactive effect in the ordinary partition branch. -/
def generalPartitionTreatment (verifiedApplicableVersion : Prop)
    (coOwnedPropertyPartitioned specifiedException appliesRuleDespiteRetroactivity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coOwnedPropertyPartitioned ∧ ¬ specifiedException → appliesRuleDespiteRetroactivity)

/-- I-3, s. 2.1.2. Models the per-owner equal fair-market-value proportion test. -/
def partitionRightProportionPreserved (verifiedApplicableVersion : Prop)
    (beforeShare beforeTotal afterShare afterTotal : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < beforeTotal ∧ 0 < afterTotal ∧ beforeShare * afterTotal = afterShare * beforeTotal)

/-- I-3, s. 2.1.3. Models threshold circumstances for specified deemed treatment. -/
def deathRelatedMatrimonialPropertyScope (verifiedApplicableVersion : Prop)
    (transferAfterDeath pursuantToProvincialSpousalPropertyLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferAfterDeath ∧ pursuantToProvincialSpousalPropertyLaw)

/-- I-3, s. 2.2. Models the extended spouse and former spouse definition for specified provisions. -/
def annulledMarriageSpousalInclusion (verifiedApplicableVersion : Prop)
    (enumeratedProvision otherPersonPartyToAnnulledOrAnnullableMarriage includesAsSpouseOrFormerSpouse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (enumeratedProvision ∧ otherPersonPartyToAnnulledOrAnnullableMarriage → includesAsSpouseOrFormerSpouse)

/-- I-3, s. 2.2.1. Models the ordinary 12-month spouse route before separation deeming. -/
def conjugalSpouseCohabitationGate (verifiedApplicableVersion : Prop)
    (cohabitingConjugally : Prop) (continuousMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (cohabitingConjugally ∧ 12 ≤ continuousMonths)

/-- I-3, s. 2.3. Models date and subject-matter threshold. -/
def legacyContractAmountScope (verifiedApplicableVersion : Prop)
    (instrumentBefore1997July31 purportedlyAffectsTaxpayerRightToAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (instrumentBefore1997July31 ∧ purportedlyAffectsTaxpayerRightToAmount)

/-- I-3, s. 3. Models excess of qualifying receipts over the section 4 amount. -/
def deathBenefitAfterStatutorySubtraction (verifiedApplicableVersion : Prop)
    (qualifyingReceivedAmounts statutorySubtraction deathBenefit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deathBenefit = qualifyingReceivedAmounts - statutorySubtraction)

/-- I-3, s. 4. Models the sole recipient’s remaining $10,000 subtraction and current-receipts limit. -/
def soleRecipientDeathBenefitSubtraction (verifiedApplicableVersion : Prop)
    (currentReceived pastReceived subtraction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (subtraction = min currentReceived (10000 - pastReceived))

/-- I-3, s. 5. Models matching the taxation year ending within the named calendar year. -/
def taxationYearNamedByCalendarYear (verifiedApplicableVersion : Prop)
    (taxationYearEndingCalendarYear namedCalendarYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYearEndingCalendarYear = namedCalendarYear)

/-- I-3, s. 6. Models inclusion of coincident terminal dates. -/
def financialPeriodCoincidentEndIncluded (verifiedApplicableVersion : Prop)
    (endCoincides deemedEndingInYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (endCoincides → deemedEndingInYear)

/-- I-3, s. 6.1. Models applicability trigger for unusually long periods. -/
def corporateLongFiscalPeriodThreshold (verifiedApplicableVersion : Prop)
    (applicableCorporateFiscalPeriod electionException : Prop) (periodDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (applicableCorporateFiscalPeriod ∧ ¬ electionException ∧ 365 < periodDays)

/-- I-3, s. 6.1.1. Models the status-change entry gate. -/
def corporateControlStatusChangeScope (verifiedApplicableVersion : Prop)
    (becomesOrCeasesCanadianControlledPrivateCorporation excludedControlAcquisitionOrFederalRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (becomesOrCeasesCanadianControlledPrivateCorporation ∧ ¬ excludedControlAcquisitionOrFederalRule)

/-- I-3, s. 6.2. Models the threshold before timing rules apply. -/
def generalControlAcquisitionScope (verifiedApplicableVersion : Prop)
    (verifiedAcquisitionOfControl exclusionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedAcquisitionOfControl ∧ ¬ exclusionApplies)

/-- I-3, s. 6.2.1. Models the required federal deemed year-end trigger. -/
def testamentaryTrustFederalClosingTrigger (verifiedApplicableVersion : Prop)
    (testamentaryTrust qualifyingFederalDeemedYearEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (testamentaryTrust ∧ qualifyingFederalDeemedYearEnd)

/-- I-3, s. 6.3. Models the ordinary period cap for the estate accounts. -/
def graduatedRateEstateOrdinaryPeriod (verifiedApplicableVersion : Prop)
    (graduatedRateEstate : Prop) (months : Nat) : Prop :=
  verifiedApplicableVersion ∧ (graduatedRateEstate ∧ months ≤ 12)

/-- I-3, s. 7. Models the ordinary assessment accounting period reference. -/
def fiscalPeriodOrdinaryAccountingBasis (verifiedApplicableVersion : Prop)
    (coveredBusinessOrProperty accountsMadeUpForPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredBusinessOrProperty ∧ accountsMadeUpForPeriod)

/-- I-3, s. 7.0.1. Models the triggering condition for the specialized partnership treatment. -/
def partnershipNoShareDeemingScope (verifiedApplicableVersion : Prop)
    (memberOtherwiseHasNoIncomeOrLossShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberOtherwiseHasNoIncomeOrLossShare)

/-- I-3, s. 7.0.2. Models back-to-back fiscal periods. -/
def successiveFiscalPeriodBoundary (verifiedApplicableVersion : Prop)
    (nextBeginsImmediatelyAfterPreviousEnds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nextBeginsImmediatelyAfterPreviousEnds)

/-- I-3, s. 7.0.3. Models continuous business operation as an entry condition. -/
def continuousBusinessThroughPeriodGate (verifiedApplicableVersion : Prop)
    (coveredFiscalPeriod businessCarriedThroughoutRelevantInterval : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFiscalPeriod ∧ businessCarriedThroughoutRelevantInterval)

/-- I-3, s. 7.0.4. Models the expenditure-based exclusion. -/
def taxShelterExpenditureException (verifiedApplicableVersion : Prop)
    (primarilyTaxShelterInvestmentsInCoveredPeriod firstParagraphOfSection7point0point3Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primarilyTaxShelterInvestmentsInCoveredPeriod → ¬ firstParagraphOfSection7point0point3Applies)

/-- I-3, s. 7.0.5. Models the exclusion for an individual’s qualifying federal election. -/
def federalFiscalElectionException (verifiedApplicableVersion : Prop)
    (post2006December19 qualifyingElection firstParagraphOfSection7point0point3Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (post2006December19 ∧ qualifyingElection → ¬ firstParagraphOfSection7point0point3Applies)

/-- I-3, s. 7.0.6. Models consent for changing the specified year-end. -/
def changeFiscalEndWithMinisterialConcurrence (verifiedApplicableVersion : Prop)
    (secondParagraphSection7Period endChanged ministerConcurred : Prop) : Prop :=
  verifiedApplicableVersion ∧ (secondParagraphSection7Period ∧ endChanged → ministerConcurred)

/-- I-3, s. 7.1. Models one testamentary route for the death consequence deeming. -/
def deathConsequenceUnderWill (verifiedApplicableVersion : Prop)
    (propertyTransferredDistributedOrAcquired underOrBecauseOfWill deemedConsequenceOfDeath : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyTransferredDistributedOrAcquired ∧ underOrBecauseOfWill → deemedConsequenceOfDeath)

/-- I-3, s. 7.2. Models the person and property entry limits. -/
def releaseOfTestamentaryBenefitScope (verifiedApplicableVersion : Prop)
    (beneficiaryUnderWillOrIntestacy coveredReleaseOrSurrender propertyHeldImmediatelyBeforeDeath : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beneficiaryUnderWillOrIntestacy ∧ coveredReleaseOrSurrender ∧ propertyHeldImmediatelyBeforeDeath)

/-- I-3, s. 7.3. Models the exclusion where the person directs who benefits. -/
def outOfQuebecReleaseNoDirectedBeneficiary (verifiedApplicableVersion : Prop)
    (releaseUnderOtherProvinceLaw directsRecipient qualifiesUnderParagraphA : Prop) : Prop :=
  verifiedApplicableVersion ∧ (releaseUnderOtherProvinceLaw ∧ directsRecipient → ¬ qualifiesUnderParagraphA)

/-- I-3, s. 7.4. Models the ordinary Québec renunciation route and time limit. -/
def quebecSuccessionDisclaimerWithinDeadline (verifiedApplicableVersion : Prop)
    (renunciationUnderQuebecLaw madeInFavourOfSomeone : Prop) (monthsAfterDeath : Nat) : Prop :=
  verifiedApplicableVersion ∧ (renunciationUnderQuebecLaw ∧ ¬ madeInFavourOfSomeone ∧ monthsAfterDeath ≤ 36)

/-- I-3, s. 7.4.1. Models the statutory court-order deeming. -/
def courtCreatedTrustDeemedTestamentary (verifiedApplicableVersion : Prop)
    (trustCreatedBySuccessionCourtOrder qualifyingProvincialLaw deemedCreatedByWill : Prop) : Prop :=
  verifiedApplicableVersion ∧ (trustCreatedBySuccessionCourtOrder ∧ qualifyingProvincialLaw → deemedCreatedByWill)

/-- I-3, s. 7.4.2. Models vesting exclusion for the governed individual or spouse trust situation. -/
def testamentaryPropertyVestingRestriction (verifiedApplicableVersion : Prop)
    (governedTestamentarySituation vestedBeforeRelevantDeath deemedIndefeasiblyVested : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governedTestamentarySituation ∧ ¬ vestedBeforeRelevantDeath → ¬ deemedIndefeasiblyVested)

/-- I-3, s. 7.5. Models the default floor on calculated amounts or numbers. -/
def negativeFormulaFlooredAtZero (verifiedApplicableVersion : Prop)
    (otherwiseProvided : Prop) (raw computed : Int) : Prop :=
  verifiedApplicableVersion ∧ (¬ otherwiseProvided → computed = max 0 raw)

/-- I-3, s. 7.6. Models the specified-agreement entry scope. -/
def taxConventionAgreementScope (verifiedApplicableVersion : Prop)
    (ministerAndOtherPersonAreParties specifiedFederalConventionOrAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAndOtherPersonAreParties ∧ specifiedFederalConventionOrAgreement)

/-- I-3, s. 7.7. Models the same-issuer and rights test. -/
def identicalDebtRightsGate (verifiedApplicableVersion : Prop)
    (sameIssuer rightsIdenticalImmediatelyAndInFuture : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sameIssuer ∧ rightsIdenticalImmediatelyAndInFuture)

/-- I-3, s. 7.8. Models status deeming for direct or indirect interests under listed provisions. -/
def indirectInterestDeemedBeneficiaryOrMember (verifiedApplicableVersion : Prop)
    (coveredProvision interestAfter1981November12 deemedBeneficiaryOrMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProvision ∧ interestAfter1981November12 → deemedBeneficiaryOrMember)

/-- I-3, s. 7.9. Models the property-interest trigger. -/
def usufructDeemingScope (verifiedApplicableVersion : Prop)
    (propertySubjectToUsufructUseOrSubstitution covered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertySubjectToUsufructUseOrSubstitution → covered)

/-- I-3, s. 7.9.1. Models the express exception. -/
def recognizedReservedGiftException (verifiedApplicableVersion : Prop)
    (recognizedGiftWithReservedUsufructOrUse section7point9Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizedGiftWithReservedUsufructOrUse → ¬ section7point9Applies)

/-- I-3, s. 7.10. Models core historical conditions and express exclusion classes. -/
def nonTrustArrangementDeeming (verifiedApplicableVersion : Prop)
    (qualifyingPreOctober31Of2003WrittenQuebecContract substantiallySimilarTrustRights partnership qualifyingArrangement alreadyTrust deemedTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPreOctober31Of2003WrittenQuebecContract ∧ substantiallySimilarTrustRights ∧ ¬ (partnership ∨ qualifyingArrangement ∨ alreadyTrust) → deemedTrust)

/-- I-3, s. 7.10.1. Models licensing prerequisite of the first route. -/
def qualifyingArrangementLicensedProvider (verifiedApplicableVersion : Prop)
    (eligibleArrangement counterpartyLicensedOrAuthorized qualifyingUnderLicensedBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleArrangement ∧ qualifyingUnderLicensedBranch → counterpartyLicensedOrAuthorized)

/-- I-3, s. 7.11. Models forms of right that enter the provision. -/
def beneficiaryRightRecognitionScope (verifiedApplicableVersion : Prop)
    (presentOrFutureAbsoluteOrContingent rightToIncomeOrCapitalFromCoveredProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (presentOrFutureAbsoluteOrContingent ∧ rightToIncomeOrCapitalFromCoveredProperty)

/-- I-3, s. 7.11.0.1. Models the qualified-donee gift exception. -/
def qualifiedDoneeBareOwnershipGiftException (verifiedApplicableVersion : Prop)
    (immovableBareOwnershipGivenToQualifiedDonee retainedLifetimeUseOrUsufruct section7point9Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (immovableBareOwnershipGivenToQualifiedDonee ∧ retainedLifetimeUseOrUsufruct → ¬ section7point9Applies)

/-- I-3, s. 7.11.1. Models the direct right route to beneficial interest. -/
def directBeneficialInterestScope (verifiedApplicableVersion : Prop)
    (rightImmediateOrFutureAbsoluteOrContingent appliesToTrustIncomeOrCapital : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rightImmediateOrFutureAbsoluteOrContingent ∧ appliesToTrustIncomeOrCapital)

/-- I-3, s. 7.11.2. Models threshold for inter-trust liability treatment. -/
def trustTransferLiabilityScope (verifiedApplicableVersion : Prop)
    (interTrustTransfer qualifiesUnderReferencedTransferRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interTrustTransfer ∧ qualifiesUnderReferencedTransferRules)

/-- I-3, s. 7.11.3. Models deemed agency or mandate outside this section. -/
def coveredTrustActsAsAgent (verifiedApplicableVersion : Prop)
    (transferWithinSection248SecondParagraphG otherSectionContext deemedAgentOrMandatary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferWithinSection248SecondParagraphG ∧ otherSectionContext → deemedAgentOrMandatary)

/-- I-3, s. 7.11.4. Models cost equal to the amount enforceable under the right. -/
def unitIssuedForEnforceableCapitalPaymentRight (verifiedApplicableVersion : Prop)
    (verifiedConditions : Prop) (paymentRight unitCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConditions ∧ unitCost = paymentRight)

/-- I-3, s. 7.11.5. Models the prescribed addition to interest cost. -/
def addEnforceablePaymentRightToTrustInterestCost (verifiedApplicableVersion : Prop)
    (verifiedConditions : Prop) (otherwiseCost enforceableAmount adjustedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConditions ∧ adjustedCost = otherwiseCost + enforceableAmount)

/-- I-3, s. 7.12. Models the default bar on either accounting method. -/
def prohibitedAccountingMethods (verifiedApplicableVersion : Prop)
    (specifiedPermission usesEquityOrConsolidation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ specifiedPermission → ¬ usesEquityOrConsolidation)

/-- I-3, s. 7.13. Models the scope of the statutory assumption. -/
def incomeTaxPrivilegeAgreementGate (verifiedApplicableVersion : Prop)
    (quebecAgreementInForce providesPrivilegeOtherThanTaxExemption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecAgreementInForce ∧ providesPrivilegeOtherThanTaxExemption)

/-- I-3, s. 7.14. Models statutory independence from the Civil Code residence provision. -/
def taxResidenceIndependentOfCivilCode77 (verifiedApplicableVersion : Prop)
    (taxResidenceDetermination affectedByCivilCode77 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxResidenceDetermination → ¬ affectedByCivilCode77)

/-- I-3, s. 7.15. Models scoped aggregation of union structural units. -/
def unionUnitsSingleEmployer (verifiedApplicableVersion : Prop)
    (coveredTaxProvision structuralUnitsTreatedAsSingleEmployerAndEntity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTaxProvision → structuralUnitsTreatedAsSingleEmployerAndEntity)

/-- I-3, s. 7.16. Models principal amount for a deemed obligation at issuance. -/
def qualifyingLiabilityPrincipal (verifiedApplicableVersion : Prop)
    (verifiedCoveredLiability : Prop) (liabilityAtIssue principalAtIssue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredLiability ∧ principalAtIssue = liabilityAtIssue)

/-- I-3, s. 7.17. Models inclusion of a part of a larger obligation. -/
def portionOfDebtObligation (verifiedApplicableVersion : Prop)
    (partOfLargerDebt contextOverrides treatedAsDebtorObligation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partOfLargerDebt ∧ ¬ contextOverrides → treatedAsDebtorObligation)

/-- I-3, s. 7.18. Models Canadian business deeming for verified qualifying conduct. -/
def nonresidentBusinessDeeming (verifiedApplicableVersion : Prop)
    (nonresident duringTaxationYear coveredActivityOrDisposition deemedCanadianBusiness : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonresident ∧ duringTaxationYear ∧ coveredActivityOrDisposition → deemedCanadianBusiness)

/-- I-3, s. 7.18.1. Models the scope entry gates for specified purposes. -/
def specialBusinessDeemingScope (verifiedApplicableVersion : Prop)
    (enumeratedProvision verifiedActivityOrInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (enumeratedProvision ∧ verifiedActivityOrInterest)

/-- I-3, s. 7.18.2. Models qualifying entities and interest context. -/
def eligibleEntityPartnershipHoldingScope (verifiedApplicableVersion : Prop)
    (eligibleRegisteredOrganization qualifyingPartnershipInterest referencedTaxChapters : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleRegisteredOrganization ∧ qualifyingPartnershipInterest ∧ referencedTaxChapters)

/-- I-3, s. 7.18.3. Models deemed ownership proportion in the covered chapters, before rounding. -/
def partnershipPropertyFairValueProportion (verifiedApplicableVersion : Prop)
    (memberInterestValue allInterestsValue ownedPropertyPart wholeProperty : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < allInterestsValue ∧ ownedPropertyPart * allInterestsValue = wholeProperty * memberInterestValue)

/-- I-3, s. 7.19. Models the default against repeat inclusion or deduction. -/
def noDuplicateIncomeAmount (verifiedApplicableVersion : Prop)
    (previouslyAccountedInComputingTaxIncome explicitException duplicateTreatmentPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (previouslyAccountedInComputingTaxIncome ∧ ¬ explicitException → ¬ duplicateTreatmentPermitted)

/-- I-3, s. 7.19.1. Models the scope and Minister’s agreeing to the covered application. -/
def recognizedFederalElectionGateway (verifiedApplicableVersion : Prop)
    (provisionRefersToValidFederalElection federalMinisterAgreesCoveredApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (provisionRefersToValidFederalElection ∧ federalMinisterAgreesCoveredApplication)

/-- I-3, s. 7.19.2. Models the mixed-use fact pattern in the listed statutory contexts. -/
def mixedFarmingFishingPropertyGate (verifiedApplicableVersion : Prop)
    (operatesFarmingAndFishing principallyUsedInThoseBusinesses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatesFarmingAndFishing ∧ principallyUsedInThoseBusinesses)

/-- I-3, s. 7.20. Models the two alternatives preventing the advantage alone from disqualifying the gift. -/
def giftAdvantageThresholdOrIntent (verifiedApplicableVersion : Prop)
    (intentEstablishedToMinister : Prop) (advantage fairMarketValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100 * advantage ≤ 80 * fairMarketValue ∨ intentEstablishedToMinister)

/-- I-3, s. 7.21. Models ordinary eligible gift amount. -/
def ordinaryGiftEligibleAmount (verifiedApplicableVersion : Prop)
    (fairMarketValue advantage eligibleAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAmount = fairMarketValue - advantage)

/-- I-3, s. 7.22. Models the two-component aggregation. -/
def giftAdvantageAggregate (verifiedApplicableVersion : Prop)
    (valueOfOtherAdvantages relevantDebtAmounts aggregate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (aggregate = valueOfOtherAdvantages + relevantDebtAmounts)

/-- I-3, s. 7.23. Models cost based on fair value at gift date. -/
def advantagePropertyCost (verifiedApplicableVersion : Prop)
    (propertyIncludedInAdvantage : Prop) (fairValueAtGift cost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (propertyIncludedInAdvantage → cost = fairValueAtGift)

/-- I-3, s. 7.24. Models condition on the principal repayment. -/
def formerLimitedRecourseDebtRepaymentCondition (verifiedApplicableVersion : Prop)
    (paidPrincipal originalGiftRelated formerlyCoveredLimitedRecourseDebt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidPrincipal ∧ originalGiftRelated ∧ formerlyCoveredLimitedRecourseDebt)

/-- I-3, s. 7.25. Models the minimum of fair value and the applicable cost measure. -/
def deemedGiftFairMarketValueCap (verifiedApplicableVersion : Prop)
    (verifiedLowerOfRuleApplies : Prop) (fairValue statutoryCostMetric deemedValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedLowerOfRuleApplies ∧ deemedValue = min fairValue statutoryCostMetric)

/-- I-3, s. 7.26. Models the threshold to adjust acquisition cost in specified cases. -/
def nonArmLengthTransferPriorAcquisitionScope (verifiedApplicableVersion : Prop)
    (nonDeathAcquisition coveredTimingBranch priorNonArmLengthAcquisitionInWindow : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonDeathAcquisition ∧ coveredTimingBranch ∧ priorNonArmLengthAcquisitionInWindow)

/-- I-3, s. 7.27. Models two express exclusions from the deemed-value rule. -/
def inventoryOrCanadianImmovableGiftException (verifiedApplicableVersion : Prop)
    (inventoryGift canadianImmovableGift section7point25Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inventoryGift ∨ canadianImmovableGift → ¬ section7point25Applies)

/-- I-3, s. 7.28. Models zero eligibility after the required finding. -/
def avoidanceLinkedGiftEligibleAmountZero (verifiedApplicableVersion : Prop)
    (reasonablyConcludedQualifyingAvoidanceOrTaxBenefit : Prop) (eligibleAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reasonablyConcludedQualifyingAvoidanceOrTaxBenefit → eligibleAmount = 0)

/-- I-3, s. 7.29. Models the main altered-gift arrangement gates. -/
def substitutedProceedsGiftScope (verifiedApplicableVersion : Prop)
    (capitalPropertyDisposedToQualifiedDonee ruleWouldApplyToSubstantiveGift proceedsOrSubstituteGifted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (capitalPropertyDisposedToQualifiedDonee ∧ ruleWouldApplyToSubstantiveGift ∧ proceedsOrSubstituteGifted)

/-- I-3, s. 7.30. Models express disapplication. -/
def registeredCharityGiftException (verifiedApplicableVersion : Prop)
    (registeredCharityGivesToQualifiedDonee section7point20Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredCharityGivesToQualifiedDonee → ¬ section7point20Applies)

/-- I-3, s. 7.31. Models zero amount when reduction circumstances are not disclosed before receipt. -/
def nonDisclosureGiftAmountZero (verifiedApplicableVersion : Prop)
    (coveredReductionCircumstances disclosedBeforeReceipt : Prop) (eligibleAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredReductionCircumstances ∧ ¬ disclosedBeforeReceipt → eligibleAmount = 0)

/-- I-3, s. 8. Models the cumulative sojourn branch. -/
def sojournerDeemedQuebecResident (verifiedApplicableVersion : Prop)
    (ordinarilyResidentOutsideCanada : Prop) (quebecSojournDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinarilyResidentOutsideCanada ∧ 183 ≤ quebecSojournDays)

/-- I-3, s. 8.1. Models disapplication of the 183-day branch for the listed eligibility purposes. -/
def omitSojournerDeemingForSpecifiedEligibility (verifiedApplicableVersion : Prop)
    (listedStatusOrProducerResidence consideredSection8ParagraphA : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedStatusOrProducerResidence → ¬ consideredSection8ParagraphA)

/-- I-3, s. 8.2. Models the algebraic CPI ratio equivalence before statutory rounding. -/
def unroundedSection8ThresholdIndexation (verifiedApplicableVersion : Prop)
    (previousAmount numerator denominator adjustedAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < denominator ∧ adjustedAmount * denominator = previousAmount * numerator)

/-- I-3, s. 9. Models the part-year rule for the listed classes. -/
def partialYearDeemedResidence (verifiedApplicableVersion : Prop)
    (ceasesCoveredIndividualStatus otherwiseFullYearDeemedResident deemedResidentOnlyBeforeCessation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasesCoveredIndividualStatus ∧ otherwiseFullYearDeemedResident → deemedResidentOnlyBeforeCessation)

/-- I-3, s. 10. Models inclusion of ordinary residents in Québec or Canada. -/
def ordinarilyResidentFallsWithinResident (verifiedApplicableVersion : Prop)
    (ordinarilyResidentInRelevantJurisdiction consideredResidentForPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinarilyResidentInRelevantJurisdiction → consideredResidentForPart)

/-- I-3, s. 11. Models the ordinary Canada incorporation route using verified YYYYMMDD dates. -/
def corporateResidenceCanadianIncorporation (verifiedApplicableVersion : Prop)
    (incorporatedInCanada : Prop) (incorporationDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (incorporatedInCanada ∧ 19650426 < incorporationDate)

end QuebecLaw.TaxationAct.Provisions001To090
