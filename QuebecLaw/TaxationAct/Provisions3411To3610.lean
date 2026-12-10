import Std
import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.TaxationAct.Provisions3411To3610

private def ratMin (x y : Rat) : Rat := if x ≤ y then x else y

private def ratMax (x y : Rat) : Rat := if x ≤ y then y else x

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 752.0.10.4.0.7. Qualifying request triggers prompt valuation and written notice subject to the three-year receipt limit after the disposition year. -/
def valuationDeterminationDuty (a : Applicability) (qualifyingRequest noDispositionYet receivedWithinThreeYearsAfterYearEnd : Prop) : Prop :=
  a.verified ∧ (qualifyingRequest ∧ (noDispositionYet ∨ receivedWithinThreeYearsAfterYearEnd))

/-- Section 752.0.10.4.0.8. Written request after notification and within 90 days triggers prompt confirmation or redetermination. -/
def requestedValuationReviewDuty (a : Applicability) (noticeDay requestDay : Nat)  (valuationNotice writtenRequestByIndividual : Prop) : Prop :=
  a.verified ∧ (valuationNotice ∧ writtenRequestByIndividual ∧ noticeDay ≤ requestDay ∧ requestDay ≤ noticeDay + 90)

/-- Section 752.0.10.4.0.9. Statutory valuation or redetermination of a qualifying gift triggers certificate issuance and copy duties. -/
def valuationCertificateDuty (a : Applicability) (initialDetermination statutoryRedetermination qualifyingPublicArtOrImmovableGift : Prop) : Prop :=
  a.verified ∧ (qualifyingPublicArtOrImmovableGift ∧ (initialDetermination ∨ statutoryRedetermination))

/-- Section 752.0.10.4.1. Assessment adjustment route for Québec Cultural Heritage Act certificate or contest decision. -/
def culturalReassessmentRequirement (a : Applicability) (adjustmentNecessary culturalHeritageCertificate culturalHeritageContestDecision : Prop) : Prop :=
  a.verified ∧ (adjustmentNecessary ∧ (culturalHeritageCertificate ∨ culturalHeritageContestDecision))

/-- Section 752.0.10.4.2. Recognized reserve-of-use gift value from statutory percentage and independently determined underlying value. -/
def reservedUseGiftValue (a : Applicability) (underlyingValue percentage giftValue : Rat)  (qualifyingRecognizedGift : Prop) : Prop :=
  a.verified ∧ (qualifyingRecognizedGift ∧ giftValue = underlyingValue * percentage)

/-- Section 752.0.10.4.3. Lifetime usufruct or use rate for a donor under 25. -/
def lifetimeUseUnder25Percentage (a : Applicability) (grantorAge : Nat) (rate : Rat)  (recognizedGift lifetimeUse : Prop) : Prop :=
  a.verified ∧ (recognizedGift ∧ lifetimeUse ∧ grantorAge < 25 ∧ rate = 1 / 4)

/-- Section 752.0.10.5. Registered charity deeming rule for qualifying gifts by Canadian cross-border commuters. -/
def crossBorderGiftDeemedCanadianCharity (a : Applicability) (residentNearBorderThroughout qualifiedUSOrganization federallyDeductibleGift regularCommuteToPrincipalUSWork chiefIncomeFromUSWork : Prop) : Prop :=
  a.verified ∧ (residentNearBorderThroughout ∧ qualifiedUSOrganization ∧ federallyDeductibleGift ∧ regularCommuteToPrincipalUSWork ∧ chiefIncomeFromUSWork)

/-- Section 752.0.10.5.1. Earlier usable amounts take priority for the listed gift category in section 752.0.10.6. -/
def priorGiftPriorityBlocksAmount (a : Applicability) (qualifyingGiftAmount priorEligibleAmountStillAvailable : Prop) : Prop :=
  a.verified ∧ (qualifyingGiftAmount ∧ priorEligibleAmountStillAvailable)

/-- Section 752.0.10.5.2. Earlier usable patronage gift amounts take priority. -/
def priorPatronageGiftPriority (a : Applicability) (patronageGiftAmount priorUsablePatronageAmountStillAvailable : Prop) : Prop :=
  a.verified ∧ (patronageGiftAmount ∧ priorUsablePatronageAmountStillAvailable)

/-- Section 752.0.10.6. Historical 2000 credit lower tier for the verified gift aggregate. -/
def giftCredit2000LowerTier (a : Applicability) (year : Nat) (aggregate credit : Rat)  (individual : Prop) : Prop :=
  a.verified ∧ (individual ∧ year = 2000 ∧ aggregate ≤ 2000 ∧ credit = aggregate * 22 / 100)

/-- Section 752.0.10.6.1. 25 percent credit limited to one qualifying major cultural gift. -/
def majorCulturalGiftCredit (a : Applicability) (gift credit : Rat)  (individualNotTrust verifiedMajorGift noSecondGiftClaim : Prop) : Prop :=
  a.verified ∧ (individualNotTrust ∧ verifiedMajorGift ∧ noSecondGiftClaim ∧ credit = gift / 4)

/-- Section 752.0.10.6.2. 30 percent of verified total patronage gifts for a non-trust individual. -/
def patronageGiftCredit (a : Applicability) (total credit : Rat)  (individualNotTrust : Prop) : Prop :=
  a.verified ∧ (individualNotTrust ∧ credit = total * 3 / 10)

/-- Section 752.0.10.7. Covered cultural property gift deduction barred without certificate filed with the return. -/
def culturalGiftCertificateBar (a : Applicability) (coveredCulturalProperty certificateFiledWithReturn : Prop) : Prop :=
  a.verified ∧ (coveredCulturalProperty ∧ ¬ certificateFiledWithReturn)

/-- Section 752.0.10.7.1. Qualified property gift deduction barred without required certificates filed with return. -/
def qualifiedPropertyCertificateBar (a : Applicability) (qualifiedPropertyGift requiredCertificatesFiledWithReturn : Prop) : Prop :=
  a.verified ∧ (qualifiedPropertyGift ∧ ¬ requiredCertificatesFiledWithReturn)

/-- Section 752.0.10.8. Film gift prohibition at verified statutory dates. -/
def filmGiftDeductionBar (a : Applicability) (giftAfterDecember18_1990 certifiedQuebecFilm quebecFilmProduction withinThreeYearAcquisitionPeriod : Prop) : Prop :=
  a.verified ∧ (giftAfterDecember18_1990 ∧ (certifiedQuebecFilm ∨ quebecFilmProduction) ∧ withinThreeYearAcquisitionPeriod)

/-- Section 752.0.10.9. Gift deemed before a pre-2016 death is excluded from any other taxpayer or time. -/
def pre2016DeemedGiftExclusive (a : Applicability) (diedBefore2016 deemedGiftBeforeDeath : Prop) : Prop :=
  a.verified ∧ (diedBefore2016 ∧ deemedGiftBeforeDeath)

/-- Section 752.0.10.10. Will-gift branch triggering the estate treatment rules. -/
def willGiftEstateTreatment (a : Applicability) (estateArisingFromDeath deathAfter2015 giftByWill : Prop) : Prop :=
  a.verified ∧ (estateArisingFromDeath ∧ deathAfter2015 ∧ giftByWill)

/-- Section 752.0.10.10.0.1. Post-2015 death and 60-month timing conditions for qualifying estate gifts. -/
def estateGiftTiming (a : Applicability) (monthsAfterDeath : Rat)  (deathAfter2015 qualifyingEstate : Prop) : Prop :=
  a.verified ∧ (deathAfter2015 ∧ qualifyingEstate ∧ 0 ≤ monthsAfterDeath ∧ monthsAfterDeath ≤ 60)

/-- Section 752.0.10.10.1. Move the deemed gift into the death year for this chapter. -/
def securityGiftDeemedInDeathYear (a : Applicability) (wouldDeemGiftAfterDeathUnder752_0_10_16 : Prop) : Prop :=
  a.verified ∧ (wouldDeemGiftAfterDeathUnder752_0_10_16)

/-- Section 752.0.10.10.2. Instrument, donee and death conditions for deemed gift route. -/
def deathTransferTiming (a : Applicability) (qualifyingInstrument qualifiedDonee deathAfter2015 transferConsequentOnDeath : Prop) : Prop :=
  a.verified ∧ (qualifyingInstrument ∧ qualifiedDonee ∧ deathAfter2015 ∧ transferConsequentOnDeath)

/-- Section 752.0.10.11. Allocate eligible gift amount in proportion to a fiscal period-end partner’s share. -/
def partnershipGiftAllocation (a : Applicability) (eligibleAmount partnershipShare attributedAmount : Rat)  (memberAtFiscalPeriodEnd : Prop) : Prop :=
  a.verified ∧ (memberAtFiscalPeriodEnd ∧ attributedAmount = eligibleAmount * partnershipShare)

/-- Section 752.0.10.11.1. Donee classification and unrevoked registration prerequisites. -/
def workArtDoneePrerequisites (a : Applicability) (coveredDoneeCategory registrationRevoked : Prop) : Prop :=
  a.verified ∧ (coveredDoneeCategory ∧ ¬ registrationRevoked)

/-- Section 752.0.10.11.2. Lesser of consideration and fair market value at the donee’s disposition for the specified gift definition. -/
def artDispositionValue (a : Applicability) (consideration dispositionValue deemedValue : Rat)  (qualifyingArtGift qualifyingDonee : Prop) : Prop :=
  a.verified ∧ (qualifyingArtGift ∧ qualifyingDonee ∧ deemedValue = ratMin consideration dispositionValue)

/-- Section 752.0.10.12. Capital-property gift route requires a qualifying federal designation after December 19, 2006. -/
def capitalGiftDesignationPrerequisites (a : Applicability) (capitalProperty qualifiedDonee designatedAfter2006Cutoff designationUnderFederal118_1_6 : Prop) : Prop :=
  a.verified ∧ (capitalProperty ∧ qualifiedDonee ∧ designatedAfter2006Cutoff ∧ designationUnderFederal118_1_6)

/-- Section 752.0.10.13. Individual’s own inventory artwork route to section 752.0.10.14. -/
def creatorInventoryArtBucket (a : Applicability) (giftWithinCharitableDefinition culturalProperty232 createdByIndividual heldInInventory : Prop) : Prop :=
  a.verified ∧ (createdByIndividual ∧ heldInInventory ∧ (giftWithinCharitableDefinition ∨ culturalProperty232))

/-- Section 752.0.10.14. Deemed proceeds equal the greater of cost and advantage for the qualifying cultural work whose value exceeds cost. -/
def culturalInventoryArtDeemedProceeds (a : Applicability) (value cost advantage proceeds : Rat)  (culturalProperty232 qualifyingArtGift : Prop) : Prop :=
  a.verified ∧ (qualifyingArtGift ∧ culturalProperty232 ∧ cost < value ∧ proceeds = ratMax cost advantage)

/-- Section 752.0.10.15. Subsequent disposition and filing time gate for amended art gift return. -/
def artDispositionAmendedReturnTiming (a : Applicability) (giftYear dispositionYear filingDay filingDueDay : Nat)  (qualifyingArtGift qualifyingDonee disposedInDispositionYear : Prop) : Prop :=
  a.verified ∧ (qualifyingArtGift ∧ qualifyingDonee ∧ disposedInDispositionYear ∧ giftYear < dispositionYear ∧ filingDay ≤ filingDueDay)

/-- Section 752.0.10.15.1. Increase qualified gifts by one quarter. -/
def giftEligibleAmountIncreaseQuarter (a : Applicability) (base increased : Rat)  (listedGift : Prop) : Prop :=
  a.verified ∧ (listedGift ∧ increased = base + base / 4)

/-- Section 752.0.10.15.2. Public art gift half increase conditional on a permitted fair market valuation. -/
def publicArtGiftIncreaseHalf (a : Applicability) (base increased : Rat)  (eligiblePublicArtGift approvedValuation : Prop) : Prop :=
  a.verified ∧ (eligiblePublicArtGift ∧ approvedValuation ∧ increased = base + base / 2)

/-- Section 752.0.10.15.3. The eligible amount increase is blocked when the applicable certificate package is missing from the fiscal return. -/
def giftIncreaseBlocked (a : Applicability) (coveredGift requiredCertificatesFiledWithReturn : Prop) : Prop :=
  a.verified ∧ (coveredGift ∧ ¬ requiredCertificatesFiledWithReturn)

/-- Section 752.0.10.15.4. Registration thresholds with separately verified request before March 26, 2025 and pledge after July 3, 2013 and before March 26, 2025. -/
def pledgeRegistrationDuty (a : Applicability) (totalDollars annualMinimumDollars termYears : Nat)  (timelyRequest pledgeInDateWindow eligibleCulturalDonee signedAttestation : Prop) : Prop :=
  a.verified ∧ (timelyRequest ∧ pledgeInDateWindow ∧ eligibleCulturalDonee ∧ signedAttestation ∧ 250000 ≤ totalDollars ∧ 25000 ≤ annualMinimumDollars ∧ termYears ≤ 10)

/-- Section 752.0.10.15.5. Prospective loss of registered status after insufficient eligible gifts in a covered year when prior gifts reached the threshold or the bankruptcy condition holds. -/
def pledgeCeasesThisYear (a : Applicability) (priorEligibleDollars thisYearEligibleDollars : Nat)  (registered coveredYear bankruptInCalendarYear : Prop) : Prop :=
  a.verified ∧ (registered ∧ coveredYear ∧ thisYearEligibleDollars < 25000 ∧ (250000 ≤ priorEligibleDollars ∨ bankruptInCalendarYear))

/-- Section 752.0.10.15.6. Half increase for qualifying gifts of an eligible agricultural product made by its recognized producer. -/
def eligibleFarmProductGiftIncrease (a : Applicability) (base increased : Rat)  (recognizedFarmProducer producerProducedEligibleProduct prescribedRegisteredCharity : Prop) : Prop :=
  a.verified ∧ (recognizedFarmProducer ∧ producerProducedEligibleProduct ∧ prescribedRegisteredCharity ∧ increased = base + base / 2)

/-- Section 752.0.10.16. Nonqualifying security gift gate excluding excepted gifts. -/
def nonqualifyingSecurityGiftTrigger (a : Applicability) (giftOfNonqualifyingSecurity exceptedGift : Prop) : Prop :=
  a.verified ∧ (giftOfNonqualifyingSecurity ∧ ¬ exceptedGift)

/-- Section 752.0.10.16.1. Linked gift and acquisition trigger the deemed valuation reduction rule. -/
def linkedNonqualifyingSecurityTrigger (a : Applicability) (giftWithinSeries qualifiedDonee specifiedPersonHoldingSecurity acquisitionWithinSeries acquiredSecurityOfDonorOrHolder : Prop) : Prop :=
  a.verified ∧ (giftWithinSeries ∧ qualifiedDonee ∧ specifiedPersonHoldingSecurity ∧ acquisitionWithinSeries ∧ acquiredSecurityOfDonorOrHolder)

/-- Section 752.0.10.16.2. Reduce gift fair market value by the acquired nonqualifying security’s fair market value. -/
def linkedSecurityDeemedGiftValue (a : Applicability) (ordinaryValue acquiredSecurityValue deemedValue : Rat)  (linkedSecurityTrigger : Prop) : Prop :=
  a.verified ∧ (linkedSecurityTrigger ∧ deemedValue = ordinaryValue - acquiredSecurityValue)

/-- Section 752.0.10.16.3. Facilitation conditions for the third-party nonqualifying security route. -/
def thirdPartySecurityFacilitation (a : Applicability) (sameSeries giftToQualifiedDonee acquiredNonqualifyingSecurityOfThirdParty acquisitionReasonablyFacilitatesGift : Prop) : Prop :=
  a.verified ∧ (sameSeries ∧ giftToQualifiedDonee ∧ acquiredNonqualifyingSecurityOfThirdParty ∧ acquisitionReasonablyFacilitatesGift)

/-- Section 752.0.10.17. Replacement share deemed identical to exchanged share for the linked provisions. -/
def exchangedShareIdentity (a : Applicability) (bothSharesNonqualifying qualifyingExchangeTransaction coveredDonee : Prop) : Prop :=
  a.verified ∧ (bothSharesNonqualifying ∧ qualifyingExchangeTransaction ∧ coveredDonee)

/-- Section 752.0.10.17.1. Gift deemed to be of the other nonqualifying securities received. -/
def trustInterestGiftSubstitution (a : Applicability) (disposedOfNonqualifyingTrustInterest ordinaryDispositionDeemingWouldApply onlyOtherNonqualifyingSecuritiesReceived : Prop) : Prop :=
  a.verified ∧ (disposedOfNonqualifyingTrustInterest ∧ ordinaryDispositionDeemingWouldApply ∧ onlyOtherNonqualifyingSecuritiesReceived)

/-- Section 752.0.10.18. Subtract the amount independently determined under the second paragraph. -/
def deemedPropertyGiftFairValue (a : Applicability) (value prescribedReduction adjustedValue : Rat)  (statutoryHoldingAndGiftConditions : Prop) : Prop :=
  a.verified ∧ (statutoryHoldingAndGiftConditions ∧ adjustedValue = value - prescribedReduction)

/-- Section 752.0.10.19. Ordinary gift-total exclusion for options granted to qualified donees. -/
def optionExcludedFromGiftTotals (a : Applicability) (individualGrantedOptionToQualifiedDonee exerciseException dispositionException : Prop) : Prop :=
  a.verified ∧ (individualGrantedOptionToQualifiedDonee ∧ ¬ exerciseException ∧ ¬ dispositionException)

/-- Section 752.0.10.20. 80 percent threshold route for the exercise treatment, using verified consideration. -/
def exercisedOptionThresholdRoute (a : Applicability) (fairMarketValue considerationAggregate : Rat)  (grantedToQualifiedDonee exercisedAndTransferred : Prop) : Prop :=
  a.verified ∧ (grantedToQualifiedDonee ∧ exercisedAndTransferred ∧ considerationAggregate ≤ 4 * fairMarketValue / 5)

/-- Section 752.0.10.21. Disposition proceeds deemed equal to fair market value at the option exercise event. -/
def exercisedOptionDeemedProceeds (a : Applicability) (fairMarketValue deemedProceeds : Rat)  (optionTreatmentApplies : Prop) : Prop :=
  a.verified ∧ (optionTreatmentApplies ∧ deemedProceeds = fairMarketValue)

/-- Section 752.0.10.22. Adjusted cost base equals consideration paid by donee for non-exercise option disposal. -/
def optionDispositionDeemedBasis (a : Applicability) (paidForOption deemedBasis : Rat)  (grantedToQualifiedDonee disposedOtherwiseThanExercise : Prop) : Prop :=
  a.verified ∧ (grantedToQualifiedDonee ∧ disposedOtherwiseThanExercise ∧ deemedBasis = paidForOption)

/-- Section 752.0.10.23. Original-property return branch for application of section 752.0.10.24. -/
def returnedOriginalGiftTrigger (a : Applicability) (statutoryReceiptIssued originalPropertyReturned reasonableConsiderationOrRemuneration : Prop) : Prop :=
  a.verified ∧ (statutoryReceiptIssued ∧ originalPropertyReturned ∧ ¬ reasonableConsiderationOrRemuneration)

/-- Section 752.0.10.24. Original transfer deemed neither disposition nor gift under the statutory return rule. -/
def originalGiftTransferNegated (a : Applicability) (section752_0_10_23Applies : Prop) : Prop :=
  a.verified ∧ (section752_0_10_23Applies)

/-- Section 752.0.10.25. Return within 90 days and copy required where returned property value exceeds 50 dollars. -/
def returnedPropertyReportingDuty (a : Applicability) (fairMarketValue : Rat)  (section752_0_10_24Applies : Prop) : Prop :=
  a.verified ∧ (section752_0_10_24Applies ∧ 50 < fairMarketValue)

/-- Section 752.0.10.26. Minister may assess or reassess to the extent reasonably tied to returned property. -/
def returnedPropertyAssessmentPower (a : Applicability) (section752_0_10_24Applies reasonablyRelatesToTransfer : Prop) : Prop :=
  a.verified ∧ (section752_0_10_24Applies ∧ reasonablyRelatesToTransfer)

/-- Section 752.0.11. Core arithmetic at 20 percent using separately established B and C components. -/
def medicalExpenseCreditFormula (a : Applicability) (eligibleExpense statutoryReduction credit : Rat) : Prop :=
  a.verified ∧ (credit = (eligibleExpense - statutoryReduction) / 5)

/-- Section 752.0.11.1. Provider-payment expense category subject to applicable exclusions. -/
def medicalProviderPaymentCategory (a : Applicability) (medicalParamedicalOrDentalServices paidToQualifyingProfessional paidToPublicOrLicensedPrivateHospital statutoryExclusion : Prop) : Prop :=
  a.verified ∧ (medicalParamedicalOrDentalServices ∧ (paidToQualifyingProfessional ∨ paidToPublicOrLicensedPrivateHospital) ∧ ¬ statutoryExclusion)

/-- Section 752.0.11.1.3. Disallow duplicate use of qualifying treatment expenses in the specified same-year credit. -/
def fertilityCreditDuplicateExpenseExcluded (a : Applicability) (coveredFertilityTreatmentExpense alreadyCountedInOtherSpecifiedCreditSameYear : Prop) : Prop :=
  a.verified ∧ (coveredFertilityTreatmentExpense ∧ alreadyCountedInOtherSpecifiedCreditSameYear)

/-- Section 752.0.11.1.4. Expense deemed medical where qualifying if medical incapacity were present, subject to the section 752.0.11.1.3 exclusions. -/
def conceptionExpenseMedicalDeeming (a : Applicability) (paidForConception qualifyingPerson wouldQualifyIfMedicalIncapacity statutoryExclusion : Prop) : Prop :=
  a.verified ∧ (paidForConception ∧ qualifyingPerson ∧ wouldQualifyIfMedicalIncapacity ∧ ¬ statutoryExclusion)

/-- Section 752.0.11.1.5. Payer and expressly incorporated federal expense category conditions for the medical expense deeming rule. -/
def reproductiveReimbursementPayerAndExpenseGate (a : Applicability) (paidByIndividualOrSpouse federallyDescribedReimbursementExpense : Prop) : Prop :=
  a.verified ∧ (paidByIndividualOrSpouse ∧ federallyDescribedReimbursementExpense)

/-- Section 752.0.11.2. Reasonable private vehicle operating amount treated as paid to a provider where commercial transport is unavailable. -/
def privateVehicleExpenseDeemedPaid (a : Applicability) (commercialTransportNotReadilyAvailable qualifyingUseOfVehicle reasonableVehicleOperatingAmount : Prop) : Prop :=
  a.verified ∧ (commercialTransportNotReadilyAvailable ∧ qualifyingUseOfVehicle ∧ reasonableVehicleOperatingAmount)

/-- Section 752.0.11.3. Deemed payment of an employer-provided medical expense included in employment income. -/
def employerMedicalExpenseDeemedPayment (a : Applicability) (qualifyingExpense paidOrProvidedByEmployer qualifyingBeneficiary taxableEmploymentIncomeInclusion : Prop) : Prop :=
  a.verified ∧ (qualifyingExpense ∧ paidOrProvidedByEmployer ∧ qualifyingBeneficiary ∧ taxableEmploymentIncomeInclusion)

/-- Section 752.0.11.4. 200 dollar cap for eligible eyeglass frames for each covered person in the relevant period. -/
def eyeglassFramesCap (a : Applicability) (aggregateDollars : Rat)  (coveredPerson coveredPeriod : Prop) : Prop :=
  a.verified ∧ (coveredPerson ∧ coveredPeriod ∧ aggregateDollars ≤ 200)

/-- Section 752.0.12. Ordinary medical expense beneficiary classification, excluding exceptions o.6 and x. -/
def medicalExpenseBeneficiaryGate (a : Applicability) (ordinaryExpenseCategory forIndividual forSpouse forDependantInYearIncurred : Prop) : Prop :=
  a.verified ∧ (ordinaryExpenseCategory ∧ (forIndividual ∨ forSpouse ∨ forDependantInYearIncurred))

/-- Section 752.0.12.1. Exclusion trigger for expenses accounted for in an earlier year under linked provisions. -/
def priorExpenseReuseExclusion (a : Applicability) (previouslyUsedUnderSpecifiedProvision : Prop) : Prop :=
  a.verified ∧ (previouslyUsedUnderSpecifiedProvision)

/-- Section 752.0.13. Exclude the reimbursable portion subject to the income inclusion exception. -/
def reimbursableExpenseExclusion (a : Applicability) (coveredPersonsReimbursementEntitlement reimbursementIncludedInIncome : Prop) : Prop :=
  a.verified ∧ (coveredPersonsReimbursementEntitlement ∧ ¬ reimbursementIncludedInIncome)

/-- Section 752.0.13.0.1. Combined inclusions across claimants cannot exceed the amount includible by a sole claimant. -/
def sharedMedicalExpenseCap (a : Applicability) (sharedClaim amountIncludibleBySoleClaimant : Rat)  (multiplePotentialClaimants : Prop) : Prop :=
  a.verified ∧ (multiplePotentialClaimants ∧ sharedClaim ≤ amountIncludibleBySoleClaimant)

/-- Section 752.0.13.1. 20 percent credit on qualifying reasonable travel and lodging expenditure. -/
def travelLodgingCreditAmount (a : Applicability) (reasonableExpenses credit : Rat)  (travelAndLodgingConditionsVerified : Prop) : Prop :=
  a.verified ∧ (travelAndLodgingConditionsVerified ∧ credit = reasonableExpenses / 5)

/-- Section 752.0.13.1.1. Geographic conditions for relocation to obtain qualifying care. -/
def medicalRelocationDistanceConditions (a : Applicability) (newHomeDistanceKm : Rat)  (bothOrdinaryHomesInQuebec quebecCareFacility medicalCareUnavailableWithin200KmOfFormerLocality : Prop) : Prop :=
  a.verified ∧ (bothOrdinaryHomesInQuebec ∧ quebecCareFacility ∧ medicalCareUnavailableWithin200KmOfFormerLocality ∧ newHomeDistanceKm ≤ 80)

/-- Section 752.0.13.2. Identifies the eligible person for travel and relocation rules. -/
def medicalTravelQualifyingPerson (a : Applicability) (individual spouse dependantInYearIncurred : Prop) : Prop :=
  a.verified ∧ (individual ∨ spouse ∨ dependantInYearIncurred)

/-- Section 752.0.13.3. Deemed payment for covered employer travel, lodging or moving amounts included in employment income. -/
def employerMedicalTravelDeemedPaid (a : Applicability) (employerPaidOrFurnished linkedTravelLodgingOrMovingExpense includedInOfficeOrEmploymentIncome : Prop) : Prop :=
  a.verified ∧ (employerPaidOrFurnished ∧ linkedTravelLodgingOrMovingExpense ∧ includedInOfficeOrEmploymentIncome)

/-- Section 752.0.14. Archived 3307 dollar base multiplied by the statutory yearly rate, subject to verified applicable base and eligibility. -/
def impairmentCreditAmount (a : Applicability) (annualRate amount : Rat)  (verifiedApplicableDollarBase verifiedDisabilityCreditConditions : Prop) : Prop :=
  a.verified ∧ (verifiedApplicableDollarBase ∧ verifiedDisabilityCreditConditions ∧ amount = annualRate * 3307)

/-- Section 752.0.17. Continuous impairment lasting or reasonably expected to last at least 12 months. -/
def prolongedImpairment (a : Applicability) (actualContinuousMonths expectedContinuousMonths : Nat) : Prop :=
  a.verified ∧ (12 ≤ actualContinuousMonths ∨ 12 ≤ expectedContinuousMonths)

/-- Section 752.0.18. General health-care profession route, distinct from professions governed by the second paragraph. -/
def practitionerHealthProfessionRoute (a : Applicability) (providesHealthCareInProfession professionListedInSecondParagraph authorizedForActInRelevantJurisdiction : Prop) : Prop :=
  a.verified ∧ (providesHealthCareInProfession ∧ ¬ professionListedInSecondParagraph ∧ authorizedForActInRelevantJurisdiction)

/-- Section 752.0.18.0.1. Support, ordinary or deemed residence and qualifying kinship conditions. -/
def medicalDependantConditions (a : Applicability) (supportDuringYear ordinaryResidence deemedOrdinaryResidence qualifyingFamilyRelationship : Prop) : Prop :=
  a.verified ∧ (supportDuringYear ∧ (ordinaryResidence ∨ deemedOrdinaryResidence) ∧ qualifyingFamilyRelationship)

/-- Section 752.0.18.3. 10 percent of separately verified dues aggregate with reimbursement restrictions. -/
def employmentDuesCredit (a : Applicability) (eligibleUnreimbursedDues credit : Rat)  (performedOfficeOrEmploymentDuties : Prop) : Prop :=
  a.verified ∧ (performedOfficeOrEmploymentDuties ∧ credit = eligibleUnreimbursedDues / 10)

/-- Section 752.0.18.4. Prior-year duties deemed performed in the dues payment year, subject to exception. -/
def employmentDuesDeemedDutiesInPaymentYear (a : Applicability) (coveredParagraphBThroughGDues relatesToDutiesInPrecedingYear statutoryException : Prop) : Prop :=
  a.verified ∧ (coveredParagraphBThroughGDues ∧ relatesToDutiesInPrecedingYear ∧ ¬ statutoryException)

/-- Section 752.0.18.5. Paragraph f dues excluded where b–e dues already included for the same employment and year. -/
def employmentDuesDoubleCategoryBar (a : Applicability) (includedParagraphBThroughEDues sameOfficeOrEmployment sameTaxationYear candidateParagraphFDues : Prop) : Prop :=
  a.verified ∧ (includedParagraphBThroughEDues ∧ sameOfficeOrEmployment ∧ sameTaxationYear ∧ candidateParagraphFDues)

/-- Section 752.0.18.6. Retirement, annuity, insurance and similar benefit components do not count as covered dues. -/
def retirementAndInsurancePortionExcluded (a : Applicability) (coveredDuesComponent underRetirementPlan underAnnuityInsuranceOrSimilarPlan : Prop) : Prop :=
  a.verified ∧ (coveredDuesComponent ∧ (underRetirementPlan ∨ underAnnuityInsuranceOrSimilarPlan))

/-- Section 752.0.18.7. Exclusion where all income from the office or employment is outside computed income. -/
def nonIncludedEmploymentIncomeBarsDues (a : Applicability) (qualifyingDuesOrContributions allEmploymentIncomeNotRequiredToBeIncluded : Prop) : Prop :=
  a.verified ∧ (qualifyingDuesOrContributions ∧ allEmploymentIncomeNotRequiredToBeIncluded)

/-- Section 752.0.18.8. 10 percent of the eligible business or property dues aggregate. -/
def businessDuesCredit (a : Applicability) (eligibleDues credit : Rat) : Prop :=
  a.verified ∧ (credit = eligibleDues / 10)

/-- Section 752.0.18.9. Business or property dues excluded when all relevant income is outside computed income. -/
def nonIncludedBusinessIncomeBarsDues (a : Applicability) (wouldDeductUnder134_1 allSourceIncomeNotRequiredToBeIncluded : Prop) : Prop :=
  a.verified ∧ (wouldDeductUnder134_1 ∧ allSourceIncomeNotRequiredToBeIncluded)

/-- Section 752.0.18.9.1. Multiply verified financial assistance aggregate by the section 750(a) annual percentage. -/
def financialAssistanceCreditFormula (a : Applicability) (qualifiedAggregate statutoryRate credit : Rat) : Prop :=
  a.verified ∧ (credit = qualifiedAggregate * statutoryRate)

/-- Section 752.0.18.10. Calculation formula for the eight percent tuition and examination fee component. -/
def tuitionCreditEightPercentComponent (a : Applicability) (qualifyingAggregate statutoryReduction component : Rat) : Prop :=
  a.verified ∧ (component = (qualifyingAggregate - statutoryReduction) * 8 / 100)

/-- Section 752.0.18.10.1. Exclude ancillary tuition charges to the extent levied for a student association. -/
def studentAssociationAncillaryChargeExcluded (a : Applicability) (ancillaryTuitionCharge leviedForStudentAssociation : Prop) : Prop :=
  a.verified ∧ (ancillaryTuitionCharge ∧ leviedForStudentAssociation)

/-- Section 752.0.18.10.2. Exam ancillary charge must avoid section 752.0.18.10.1 overlap. -/
def examAncillaryFeeNoOverlap (a : Applicability) (ancillaryExamCharge alreadyIncludedUnderTuitionRule : Prop) : Prop :=
  a.verified ∧ (ancillaryExamCharge ∧ ¬ alreadyIncludedUnderTuitionRule)

/-- Section 752.0.18.10.3. Pre-2026 recognition branch for Canadian occupational training institutions. -/
def institutionRecognizedBefore2026 (a : Applicability) (year : Nat)  (institutionInCanada validRecognitionAlreadyGranted occupationalSkillsCourses nonUniversityCreditCourses : Prop) : Prop :=
  a.verified ∧ (year < 2026 ∧ institutionInCanada ∧ validRecognitionAlreadyGranted ∧ occupationalSkillsCourses ∧ nonUniversityCreditCourses)

/-- Section 752.0.18.10.4. Ministerial recognition route via qualifying government support subject to the health-sector condition. -/
def recognitionApplicationAndSupportRoute (a : Applicability) (filedSpecifiedApplication qualifyingOccupationalCourses governmentFundingOrLogisticalSupport healthSector meetsHealthSectorCondition : Prop) : Prop :=
  a.verified ∧ (filedSpecifiedApplication ∧ qualifyingOccupationalCourses ∧ governmentFundingOrLogisticalSupport ∧ (¬ healthSector ∨ meetsHealthSectorCondition))

/-- Section 752.0.18.10.5. Recognition ends at the earlier of the fourth following calendar year-end or effective revocation. -/
def recognitionHasExpired (a : Applicability) (asOfDate endOfFourthFollowingYear : Nat)  (revokedWithEffectByDate : Prop) : Prop :=
  a.verified ∧ (endOfFourthFollowingYear < asOfDate ∨ revokedWithEffectByDate)

/-- Section 752.0.18.10.6. Written prompt notice when a recognized institution stops activities or ceases to meet an applicable condition. -/
def institutionNoticeDuty (a : Applicability) (holdsRecognition ceasedActivities failsGeneralCondition healthSector failsHealthCondition : Prop) : Prop :=
  a.verified ∧ (holdsRecognition ∧ (ceasedActivities ∨ failsGeneralCondition ∨ (healthSector ∧ failsHealthCondition)))

/-- Section 752.0.18.10.7. Grounds for discretionary revocation of educational recognition. -/
def educationalRecognitionRevocationPower (a : Applicability) (holdsRecognition requestedRevocation ceasedActivities failsGeneralCondition healthSector failsHealthCondition : Prop) : Prop :=
  a.verified ∧ (holdsRecognition ∧ (requestedRevocation ∨ ceasedActivities ∨ failsGeneralCondition ∨ (healthSector ∧ failsHealthCondition)))

/-- Section 752.0.18.11. The tuition and examination fees together must strictly exceed 100 dollars for the deduction. -/
def feeThresholdMet (a : Applicability) (tuitionDollars examinationDollars : Rat) : Prop :=
  a.verified ∧ (100 < tuitionDollars + examinationDollars)

/-- Section 752.0.18.11.1. Reduce covered fees by separately determined federal deemed payment. -/
def tuitionReducedByFederalTrainingCredit (a : Applicability) (before federalDeemedPayment after : Rat) : Prop :=
  a.verified ∧ (after = before - federalDeemedPayment)

/-- Section 752.0.18.12. Exclude fees funded by an applicable employer unless included in relevant income. -/
def employerPaidTuitionExclusion (a : Applicability) (paidOrReimbursedByCoveredEmployer includedInRelevantIncome : Prop) : Prop :=
  a.verified ∧ (paidOrReimbursedByCoveredEmployer ∧ ¬ includedInRelevantIncome)

/-- Section 752.0.18.12.1. Exclude prior-year fees where the individual was nonresident throughout that earlier year. -/
def priorFeesExcludedForNonResidence (a : Applicability) (feesForPrecedingYear nonresidentInCanadaForEntirePrecedingYear : Prop) : Prop :=
  a.verified ∧ (feesForPrecedingYear ∧ nonresidentInCanadaForEntirePrecedingYear)

/-- Section 752.0.18.13. One prerequisite is no prior Québec deduction using that amount. -/
def tuitionAmountPriorUseGate (a : Applicability) (alreadyUsedForQuebecCreditInPrecedingYear : Prop) : Prop :=
  a.verified ∧ (¬ alreadyUsedForQuebecCreditInPrecedingYear)

/-- Section 752.0.18.13.1. Gross-up formula for each verified A component under the ordinary eight percent rule. -/
def tuitionCarryforwardEightPercentComponent (a : Applicability) (componentA grossedAmount : Rat)  (thirdParagraphException : Prop) : Prop :=
  a.verified ∧ (¬ thirdParagraphException ∧ grossedAmount = componentA / (8 / 100))

/-- Section 752.0.18.14. Specified Canada conditions are read out for tuition where the absence and Québec residence criteria hold. -/
def foreignTuitionResidenceOverride (a : Applicability) (absentFromCanada residentInQuebecAllOrPartOfTuitionYear feesForThatYear : Prop) : Prop :=
  a.verified ∧ (absentFromCanada ∧ residentInQuebecAllOrPartOfTuitionYear ∧ feesForThatYear)

/-- Section 752.0.18.15. 20 percent credit over verified aggregate of student loan interest. -/
def studentLoanInterestCredit (a : Applicability) (eligibleInterest credit : Rat) : Prop :=
  a.verified ∧ (credit = eligibleInterest / 5)

/-- Section 752.0.22. Ordering places section 752.0.14 before the sections 752.0.11–752.0.13.1.1 cluster. -/
def disabilityBeforeMedicalCredits (a : Applicability) (disabilityPosition medicalPosition : Nat) : Prop :=
  a.verified ∧ (disabilityPosition < medicalPosition)

/-- Section 752.0.23. Applicable proportion caps qualifying deductions excluding section 752.0.10.0.9. -/
def departureCreditProportionCap (a : Applicability) (fullCredit proportion claimed : Rat)  (coveredIndividual coveredCredit : Prop) : Prop :=
  a.verified ∧ (coveredIndividual ∧ coveredCredit ∧ claimed ≤ fullCredit * proportion)

/-- Section 752.0.24. Canadian residence period prerequisite for the first branch of the listed part-year deductions. -/
def partYearResidentDeductionGate (a : Applicability) (partYearCanadianResident claimForCanadianResidencePeriod : Prop) : Prop :=
  a.verified ∧ (partYearCanadianResident ∧ claimForCanadianResidencePeriod)

/-- Section 752.0.24.1. Part-year Canadian residence route includes covered benefits wholly attributable to a residence period. -/
def partYearCoveredBenefitRequirement (a : Applicability) (coveredBenefitSubjectToCredit partYearCanadianResident reasonablyWhollyAttributableToResidentPeriod : Prop) : Prop :=
  a.verified ∧ (coveredBenefitSubjectToCredit ∧ partYearCanadianResident ∧ reasonablyWhollyAttributableToResidentPeriod)

/-- Section 752.0.25. General exclusion of listed credits for individuals covered by section 26 second paragraph. -/
def nonresidentCreditDefaultExclusion (a : Applicability) (secondParagraphOfSection26Applies statutoryException : Prop) : Prop :=
  a.verified ∧ (secondParagraphOfSection26Applies ∧ ¬ statutoryException)

/-- Section 752.0.26. Ceiling on combined deductions with a related separate return in the same calendar year. -/
def separateReturnsCombinedCap (a : Applicability) (combinedDeductions singleReturnCap : Rat)  (coveredSeparateReturn relatedOtherReturnEndingSameYear : Prop) : Prop :=
  a.verified ∧ (coveredSeparateReturn ∧ relatedOtherReturnEndingSameYear ∧ combinedDeductions ≤ singleReturnCap)

/-- Section 752.0.27. Prorate sections 752.0.1–752.0.7 amounts by the bankruptcy taxation year’s day fraction. -/
def bankruptYearOrdinaryCreditProration (a : Applicability) (fullCredit periodDays calendarDays deductible : Rat)  (applicableBankruptcyTaxYear coveredCredit : Prop) : Prop :=
  a.verified ∧ (applicableBankruptcyTaxYear ∧ coveredCredit ∧ calendarDays > 0 ∧ deductible = fullCredit * periodDays / calendarDays)

/-- Section 752.0.27.1. Covered benefit must be wholly attributable to the applicable taxation year within the bankruptcy calendar year. -/
def bankruptYearCoveredBenefitRequirement (a : Applicability) (bankruptDuringCalendarYear section752_0_0_3AppliesForAllTaxYears whollyAttributableToOneTaxationYear : Prop) : Prop :=
  a.verified ∧ (bankruptDuringCalendarYear ∧ section752_0_0_3AppliesForAllTaxYears ∧ whollyAttributableToOneTaxationYear)

/-- Section 752.0.28. Treat the individual as age 65 throughout the calendar year for section 752.0.10.0.3 when both events occur that year. -/
def age65DeemedThroughoutBankruptcyYear (a : Applicability) (reachedAge65InCalendarYear becameBankruptInCalendarYear : Prop) : Prop :=
  a.verified ∧ (reachedAge65InCalendarYear ∧ becameBankruptInCalendarYear)

/-- Section 752.12. Claim capped at the lesser of verified unused seven-year carryover and statutory tax difference. -/
def sevenYearAdditionalTaxDeductionCap (a : Applicability) (availableCarryover taxDifference claimed : Rat) : Prop :=
  a.verified ∧ (claimed ≤ ratMin availableCarryover taxDifference)

/-- Section 752.14. Nonnegative excess of section 776.46 minimum tax over tax calculated without sections 772.2–772.13.3. -/
def additionalTaxExcess (a : Applicability) (minimumTax otherTax additionalTax : Rat) : Prop :=
  a.verified ∧ (otherTax ≤ minimumTax ∧ additionalTax = minimumTax - otherTax)

/-- Section 752.15. Apply the externally determined residence proportion to minimum tax when required. -/
def proratedMinimumTax (a : Applicability) (minimumTax proportion result : Rat)  (prorationApplies : Prop) : Prop :=
  a.verified ∧ (prorationApplies ∧ result = minimumTax * proportion)

/-- Section 752.16. Separate fiscal return exclusions from section 752.12. -/
def additionalTaxDeductionExcluded (a : Applicability) (separateReturnUnder429SecondParagraph under681 under784 under1003 : Prop) : Prop :=
  a.verified ∧ (separateReturnUnder429SecondParagraph ∨ under681 ∨ under784 ∨ under1003)

/-- Section 766.2. Tax adjustment trigger for either linked non-inclusion rule. -/
def adjustmentFromIncomeExclusion (a : Applicability) (excludedBy312_5 excludedBy694_0_0_1 : Prop) : Prop :=
  a.verified ∧ (excludedBy312_5 ∨ excludedBy694_0_0_1)

/-- Section 766.2.1. Interest addition timing when a covered amount relates to a year earlier than the immediately preceding taxation year. -/
def interestYearCondition (a : Applicability) (receiptTaxYear eligibleTaxYear : Nat)  (section766_2Applies coveredAmountRelatesToEligibleYear : Prop) : Prop :=
  a.verified ∧ (section766_2Applies ∧ coveredAmountRelatesToEligibleYear ∧ eligibleTaxYear + 1 < receiptTaxYear)

/-- Section 766.2.2. Full-year Canadian residence with bankruptcy year and former averaging period excluded. -/
def eligibleTaxationYear (a : Applicability) (residentInCanadaThroughout bankruptcyCalendarYearAtYearEnd includedInFormerAveragingPeriod : Prop) : Prop :=
  a.verified ∧ (residentInCanadaThroughout ∧ ¬ bankruptcyCalendarYearAtYearEnd ∧ ¬ includedInFormerAveragingPeriod)

/-- Section 766.3. Proration of sections 766.2 and 766.2.1 amounts for Book II individuals under applicable residence rules. -/
def averagingProration (a : Applicability) (underlyingAmount proportion result : Rat)  (bookIIApplies applicableResidenceProportion : Prop) : Prop :=
  a.verified ∧ (bookIIApplies ∧ applicableResidenceProportion ∧ result = underlyingAmount * proportion)

/-- Section 766.3.1. A covered amount must be attributable to a preceding taxation year after 2003. -/
def coveredBenefitTiming (a : Applicability) (determinationYear attributionYear : Nat) : Prop :=
  a.verified ∧ (2003 < attributionYear ∧ attributionYear < determinationYear)

/-- Section 766.3.2. Six-component addition for eligible Québec residents, with components independently established. -/
def precedingBenefitAdjustment (a : Applicability) (componentA componentB componentC componentD componentE componentF result : Rat)  (residentInQuebecAtYearEnd beneficiaryOfCoveredBenefit : Prop) : Prop :=
  a.verified ∧ (residentInQuebecAtYearEnd ∧ beneficiaryOfCoveredBenefit ∧ result = componentA - componentB + componentC + componentD + componentE - componentF)

/-- Section 766.3.3. Arm’s-length capital property exclusions, with the death-related transfer exception and substitution facts supplied. -/
def armsLengthCapitalBranch (a : Applicability) (propertyOfIndividual derivedFromRelatedBusiness borrowed transferredFromRelatedPerson deathTransfer : Prop) : Prop :=
  a.verified ∧ (propertyOfIndividual ∧ ¬ derivedFromRelatedBusiness ∧ ¬ borrowed ∧ (¬ transferredFromRelatedPerson ∨ deathTransfer))

/-- Section 766.3.3.1. Hours-based active engagement deeming route. -/
def deemedActiveInBusiness (a : Applicability) (hoursPerWeek : Rat)  (duringOperatingPortion : Prop) : Prop :=
  a.verified ∧ (duringOperatingPortion ∧ 20 ≤ hoursPerWeek)

/-- Section 766.3.4. 25.75 percent split-income addition before prescribed residence proration. -/
def splitIncomeAdditionBeforeProration (a : Applicability) (splitIncome addition : Rat)  (specifiedIndividual : Prop) : Prop :=
  a.verified ∧ (specifiedIndividual ∧ addition = splitIncome * (2575 / 10000))

/-- Section 766.3.5. Recharacterizes a qualifying minor’s share gain at double the amount as a non-eligible taxable dividend. -/
def nonEligibleDividendFromShareGain (a : Applicability) (ageBeforeYear : Nat) (taxableGain dividend : Rat)  (specifiedIndividual taxableShareGain excludedAmount listedShares mutualFundCorporationShares nonArmsLengthTransfer : Prop) : Prop :=
  a.verified ∧ (specifiedIndividual ∧ ageBeforeYear < 17 ∧ taxableShareGain ∧ ¬ excludedAmount ∧ ¬ listedShares ∧ ¬ mutualFundCorporationShares ∧ nonArmsLengthTransfer ∧ dividend = 2 * taxableGain)

/-- Section 766.3.6. Sections 662 and 663 inclusion displaced to the extent attributable to qualifying trust share gains. -/
def trustGainInclusionDisplaced (a : Applicability) (ageBeforeYear : Nat)  (specifiedIndividual ordinaryTrustInclusion attributableToCoveredTrustShareGain : Prop) : Prop :=
  a.verified ∧ (specifiedIndividual ∧ ageBeforeYear < 17 ∧ ordinaryTrustInclusion ∧ attributableToCoveredTrustShareGain)

/-- Section 766.3.7. Tax payable floor from three independently established statutory components. -/
def minimumTaxWithAdditions (a : Applicability) (otherwisePayable componentA componentB componentC : Rat) : Prop :=
  a.verified ∧ (componentA + componentB + componentC ≤ otherwisePayable)

/-- Section 766.8. Temporal and replaced-income threshold for the covered benefit definition. -/
def coveredBenefit2004Timing (a : Applicability) (determinationYear : Nat)  (attributableToEarlierPeriod replaces725eIncome : Prop) : Prop :=
  a.verified ∧ (determinationYear = 2004 ∧ ¬ attributableToEarlierPeriod ∧ ¬ replaces725eIncome)

/-- Section 766.9. Standard 2004 addition is the lesser of 1840 dollars and 20 percent of the statutory aggregate. -/
def coveredBenefit2004Addition (a : Applicability) (statutoryAggregate addition : Rat)  (sectionApplies standardCapApplies : Prop) : Prop :=
  a.verified ∧ (sectionApplies ∧ standardCapApplies ∧ addition = ratMin 1840 (statutoryAggregate / 5))

/-- Section 766.10. Lesser-of amount for the employer-paid first 14 full days branch. -/
def employerFirstFourteenDaysAmount (a : Applicability) (componentA componentB componentC componentD result : Rat)  (relevantCommissionBenefit firstFourteenFullDays paidByEmployer : Prop) : Prop :=
  a.verified ∧ (relevantCommissionBenefit ∧ firstFourteenFullDays ∧ paidByEmployer ∧ componentC ≠ 0 ∧ result = ratMin (4 * componentA / 5) (9 * componentB / (10 * componentC) * componentD))

/-- Section 766.11. Daily comparison for covered benefits determined by the automobile insurance authority. -/
def saaqDailyAmount (a : Applicability) (candidateA candidateB dailyAmount : Rat)  (covered2004Benefit determinedBySAAQ : Prop) : Prop :=
  a.verified ∧ (covered2004Benefit ∧ determinedBySAAQ ∧ dailyAmount = ratMin candidateA candidateB)

/-- Section 766.12. Daily comparison for covered benefits determined by another authority. -/
def otherAuthorityDailyAmount (a : Applicability) (candidateA candidateB dailyAmount : Rat)  (covered2004Benefit determinedByCNESST determinedBySAAQ : Prop) : Prop :=
  a.verified ∧ (covered2004Benefit ∧ ¬ determinedByCNESST ∧ ¬ determinedBySAAQ ∧ dailyAmount = ratMin candidateA candidateB)

/-- Section 766.13. Include a covered amount only if wholly attributable to a Canadian residence period. -/
def partYearCoveredBenefitInclusion (a : Applicability) (section766_9Applies partYearCanadianResident whollyAttributableToResidentPeriod : Prop) : Prop :=
  a.verified ∧ (section766_9Applies ∧ partYearCanadianResident ∧ whollyAttributableToResidentPeriod)

/-- Section 766.14. Section 22 proportion multiplied by 1840 dollars. -/
def capBySection22Proportion (a : Applicability) (proportion cap : Rat)  (coveredBenefitApplies section22SecondParagraphApplies : Prop) : Prop :=
  a.verified ∧ (coveredBenefitApplies ∧ section22SecondParagraphApplies ∧ cap = 1840 * proportion)

/-- Section 766.15. Allocate only amounts wholly attributable to the relevant bankruptcy taxation year. -/
def bankruptcyYearBenefitAllocation (a : Applicability) (bankruptIn2004 taxationYearUnder779 whollyAttributableToTaxationYear : Prop) : Prop :=
  a.verified ∧ (bankruptIn2004 ∧ taxationYearUnder779 ∧ whollyAttributableToTaxationYear)

/-- Section 767. Post-2021 component for amounts included under section 497 second paragraph a. -/
def nonEligibleDividendCreditAfter2021Component (a : Applicability) (year : Nat) (income component : Rat)  (generalIndividualRoute : Prop) : Prop :=
  a.verified ∧ (generalIndividualRoute ∧ 2021 < year ∧ component = income * (3933 / 15000))

/-- Section 768. General trust tax base component using verified section 750.1.1 rate, before any additional amount. -/
def generalTrustTaxBase (a : Applicability) (rate taxableIncome result : Rat)  (qualifiedDisabilityTrust section770Trust siftTrust graduatedRateEstate : Prop) : Prop :=
  a.verified ∧ (¬ qualifiedDisabilityTrust ∧ ¬ section770Trust ∧ ¬ siftTrust ∧ ¬ graduatedRateEstate ∧ result = rate * taxableIncome)

/-- Section 768.1. Former qualified disability trust condition for the year immediately before Canadian residence ceases. -/
def formerQualifiedTrustDepartureTrigger (a : Applicability) (qualifiedDisabilityTrustInPrecedingYear yearEndedImmediatelyBeforeLeavingCanada : Prop) : Prop :=
  a.verified ∧ (qualifiedDisabilityTrustInPrecedingYear ∧ yearEndedImmediatelyBeforeLeavingCanada)

/-- Section 768.2. Beneficial interest is sufficient for inclusion as a beneficiary under these sections. -/
def trustBeneficiaryInclusion (a : Applicability) (beneficiallyInterestedInTrust : Prop) : Prop :=
  a.verified ∧ (beneficiallyInterestedInTrust)

/-- Section 770. Mutual fund trust taxation using verified capital-gain excess and section 729 additions. -/
def mutualFundTrustTax (a : Applicability) (rate taxableIncome gainExcess deductions729 result : Rat)  (mutualFundTrust siftTrust : Prop) : Prop :=
  a.verified ∧ (mutualFundTrust ∧ ¬ siftTrust ∧ result = rate * (taxableIncome - gainExcess + deductions729))

/-- Section 770.0.1. Taxable-income adjustment for the SIFT trust’s counterfactual section 768 or 770 computation. -/
def siftTaxableIncomeForCounterfactual (a : Applicability) (ordinaryTaxableIncome distributionComponent adjustedIncome : Rat)  (siftTrust : Prop) : Prop :=
  a.verified ∧ (siftTrust ∧ adjustedIncome = ordinaryTaxableIncome - distributionComponent)

/-- Section 770.1. Chapter classification for exceptions to the general trust deduction restriction. -/
def trustDeductionChapterPermitted (a : Applicability) (underChapterI_0_2_1 underChapterI_3 underChapterIII : Prop) : Prop :=
  a.verified ∧ (underChapterI_0_2_1 ∨ underChapterI_3 ∨ underChapterIII)

/-- Section 771. Basic rate times taxable income for the section 804(b) deposit insurer branch. -/
def depositInsuranceCorporationTax (a : Applicability) (basicRate taxableIncome tax : Rat)  (depositInsuranceCorporation804b : Prop) : Prop :=
  a.verified ∧ (depositInsuranceCorporation804b ∧ tax = basicRate * taxableIncome)

/-- Section 771.0.2.2. Corporate amount from the statutory quotient, with verified applicable proportion and basic rate. -/
def corporateAmountFromRates (a : Applicability) (componentA proportion basicRate result : Rat) : Prop :=
  a.verified ∧ (proportion * basicRate ≠ 0 ∧ result = componentA / (proportion * basicRate))

/-- Section 771.0.2.3.1. Fixed 11.9 percent basic-rate branch for a year beginning after 2008 and ending before 2017. -/
def baseRate2009Through2016 (a : Applicability) (startYear endYear : Nat) (rate : Rat) : Prop :=
  a.verified ∧ (2009 ≤ startYear ∧ endYear < 2017 ∧ rate = 119 / 1000)

/-- Section 771.0.2.4. 1.4 percent weighted component for days before March 24, 2006 in the pre-2009-start branch. -/
def pre2009CorporateMarch2006RateComponent (a : Applicability) (daysBeforeCutoff daysInYear component : Rat)  (taxationYearBeganBefore2009 : Prop) : Prop :=
  a.verified ∧ (taxationYearBeganBefore2009 ∧ 0 < daysInYear ∧ component = 14 * daysBeforeCutoff / (1000 * daysInYear))

/-- Section 771.0.2.5. 50 percent manufacturing threshold and 3.9 percent base component for the pre-April 2015 branch. -/
def manufacturingThresholdAndBaseComponent (a : Applicability) (manufacturingFraction base : Rat)  (manufacturingCorporation yearBeganBeforeApril2015 : Prop) : Prop :=
  a.verified ∧ (manufacturingCorporation ∧ yearBeganBeforeApril2015 ∧ 1 / 2 ≤ manufacturingFraction ∧ base = 39 / 1000)

/-- Section 771.0.2.6. 50 percent activity threshold and 7.8 percent weighted pre-2018 component in high-tier calculation. -/
def primaryManufacturingHighTierFirstComponent (a : Applicability) (sectorFraction daysBefore2018 daysInYear component : Rat)  (primaryManufacturingCorporation : Prop) : Prop :=
  a.verified ∧ (primaryManufacturingCorporation ∧ 1 / 2 ≤ sectorFraction ∧ 0 < daysInYear ∧ component = 78 * daysBefore2018 / (1000 * daysInYear))

end QuebecLaw.TaxationAct.Provisions3411To3610
