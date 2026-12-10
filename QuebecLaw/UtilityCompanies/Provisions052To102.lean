namespace QuebecLaw.UtilityCompanies.Provisions052To102

/-- C-44, s. 50. -/
def additionalShareRegisterEntryCompliant
    (verifiedEditionApplicability : Prop) (authorizedSubscription enteredImmediately dateAndShareCountRecorded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (authorizedSubscription ∧ enteredImmediately ∧ dateAndShareCountRecorded)

/-- C-44, s. 51. -/
def shareSubscriptionFullPaymentLiability
    (verifiedEditionApplicability : Prop) (isShareholder : Prop) (subscribedAmount liableAmount : Nat) : Prop :=
  verifiedEditionApplicability ∧ (isShareholder ∧ liableAmount = subscribedAmount)

/-- C-44, s. 52. -/
def shareCallSpacingAndMaximumCompliant
    (verifiedEditionApplicability : Prop) (originalStockOfCompanyFormedBefore1855May30 : Bool) (percentage monthsSincePreviousCall : Nat) : Prop :=
  verifiedEditionApplicability ∧ (percentage ≤ 10 ∧
    (if originalStockOfCompanyFormedBefore1855May30 then 3 else 1) ≤ monthsSincePreviousCall)

/-- C-44, s. 53. -/
def unpaidShareForfeitureAvailable
    (verifiedEditionApplicability : Prop) (unpaid personalDemandSixtyDaysElapsed qualifiedSixWeekPublicationRouteComplete section4NoticeRouteComplete : Prop) : Prop :=
  verifiedEditionApplicability ∧ (unpaid ∧
    (personalDemandSixtyDaysElapsed ∨ qualifiedSixWeekPublicationRouteComplete ∨ section4NoticeRouteComplete))

/-- C-44, s. 54. -/
def forfeitedShareFurtherLiabilityDischarged
    (verifiedEditionApplicability : Prop) (validForfeiture liabilityRelatesToThoseShares : Prop) : Prop :=
  verifiedEditionApplicability ∧ (validForfeiture ∧ liabilityRelatesToThoseShares)

/-- C-44, s. 55. -/
def directorsMaySueForUnpaidCalls
    (verifiedEditionApplicability : Prop) (stockholderCallDueAndUnpaid suitChosenInsteadOfForfeiture : Prop) : Prop :=
  verifiedEditionApplicability ∧ (stockholderCallDueAndUnpaid ∧ suitChosenInsteadOfForfeiture)

/-- C-44, s. 56. -/
def overdueCallInterestRateMatches (verifiedEditionApplicability : Prop) (paymentMissed : Prop) (annualPercentage : Nat) : Prop :=
  verifiedEditionApplicability ∧ (paymentMissed ∧ annualPercentage = 6)

/-- C-44, s. 57. -/
def callAndInterestActionAvailable
    (verifiedEditionApplicability : Prop) (unpaidCallAndInterest directorsBringAction competentCourt : Prop) : Prop :=
  verifiedEditionApplicability ∧ (unpaidCallAndInterest ∧ directorsBringAction ∧ competentCourt)

/-- C-44, s. 58. -/
def simplifiedShareCallPleadingSufficient
    (verifiedEditionApplicability : Prop) (allegedShareholder statusAndNumberOfSharesStated callsInArrearsAmountStated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allegedShareholder ∧ statusAndNumberOfSharesStated ∧ callsInArrearsAmountStated)

/-- C-44, s. 59. -/
def singleWitnessProofSufficient
    (verifiedEditionApplicability : Prop) (section58Action eachDeclaredFactSupportedByCreditedWitness : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section58Action ∧ eachDeclaredFactSupportedByCreditedWitness)

/-- C-44, s. 60. -/
def municipalCompanySupportAvailable
    (verifiedEditionApplicability : Prop) (companyWorksInMunicipality classifiedSupportAction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (companyWorksInMunicipality ∧ classifiedSupportAction)

/-- C-44, s. 61. -/
def municipalChiefOfficerExOfficioDirector
    (verifiedEditionApplicability : Prop) (isChiefMunicipalOfficer : Prop) (sharesHeldByMunicipality totalShares : Nat) : Prop :=
  verifiedEditionApplicability ∧ (isChiefMunicipalOfficer ∧ 0 < totalShares ∧ totalShares ≤ 10 * sharesHeldByMunicipality)

/-- C-44, s. 63. -/
def utilityCompanySalePower (verifiedEditionApplicability : Prop) (coveredMeterFittingOrManufacturingResidualSale : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredMeterFittingOrManufacturingResidualSale)

/-- C-44, s. 64. -/
def utilityEquipmentLeasePower
    (verifiedEditionApplicability : Prop) (coveredGasOrWaterEquipment rentAgreedWithConsumerOrTenant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredGasOrWaterEquipment ∧ rentAgreedWithConsumerOrTenant)

/-- C-44, s. 65. -/
def utilityPublicPlaceWorksGate
    (verifiedEditionApplicability : Prop) (withinRelevantMunicipality coveredPublicPlace necessaryForSupply noUnnecessaryDamage passagePreservedAsFarAsPossible : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinRelevantMunicipality ∧
    coveredPublicPlace ∧ necessaryForSupply ∧ noUnnecessaryDamage ∧ passagePreservedAsFarAsPossible)

/-- C-44, s. 66. -/
def utilityMainProximityGate
    (verifiedEditionApplicability : Prop) (coveredCompanyMain ordinaryOrClosestPracticableSeparation consentAndCompensationRouteSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredCompanyMain → (ordinaryOrClosestPracticableSeparation ∨ consentAndCompensationRouteSatisfied))

/-- C-44, s. 67. -/
def ownPremisesSupplySaved (verifiedEditionApplicability : Prop) (worksSupplyOwnPremises : Prop) : Prop :=
  verifiedEditionApplicability ∧ (worksSupplyOwnPremises)

/-- C-44, s. 68. -/
def multiOccupantBuildingServiceGate
    (verifiedEditionApplicability : Prop) (separateOwnersOccupantsOrLessees qualifyingBuildingService exteriorPlacementConditionSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (separateOwnersOccupantsOrLessees ∧
    qualifyingBuildingService ∧ exteriorPlacementConditionSatisfied)

/-- C-44, s. 69. -/
def commonPassageWorksGate (verifiedEditionApplicability : Prop) (sharedPassage qualifyingUtilityWorks minimumDamage : Prop) : Prop :=
  verifiedEditionApplicability ∧ (sharedPassage ∧ qualifyingUtilityWorks ∧ minimumDamage)

/-- C-44, s. 70. -/
def statutoryWorksCompensationRequired
    (verifiedEditionApplicability : Prop) (damageFromExerciseOfStatutoryPower claimantOwnerOccupantOrPublic : Prop) : Prop :=
  verifiedEditionApplicability ∧ (damageFromExerciseOfStatutoryPower ∧ claimantOwnerOccupantOrPublic)

/-- C-44, s. 71. -/
def utilityWorksPublicProtectionDutySatisfied (verifiedEditionApplicability : Prop) (protectedPublicHealthAndSafety : Prop) : Prop :=
  verifiedEditionApplicability ∧ (protectedPublicHealthAndSafety)

/-- C-44, s. 72. -/
def priorWrittenOwnerConsentRequired
    (verifiedEditionApplicability : Prop) (protectedPropertyOrDomesticWater affectedForCompanyPurposes : Prop) : Prop :=
  verifiedEditionApplicability ∧ (protectedPropertyOrDomesticWater ∧ affectedForCompanyPurposes)

/-- C-44, s. 73. -/
def utilityArrearsSuspensionGate
    (verifiedEditionApplicability : Prop) (paymentInArrears companyOrAuthorizedPerson : Prop) (noticeHours : Nat) : Prop :=
  verifiedEditionApplicability ∧ (paymentInArrears ∧ companyOrAuthorizedPerson ∧ 48 ≤ noticeHours)

/-- C-44, s. 74. -/
def utilityPropertyRecoveryEntryGate
    (verifiedEditionApplicability : Prop) (lawfulSupplySuspension advanceNoticeToOccupantOrPersonInCharge legalEntryWindow minimizedDisturbance : Prop) (noticeHours : Nat) : Prop :=
  verifiedEditionApplicability ∧ (lawfulSupplySuspension ∧
    advanceNoticeToOccupantOrPersonInCharge ∧ legalEntryWindow ∧ minimizedDisturbance ∧ 48 ≤ noticeHours)

/-- C-44, s. 75. -/
def utilityMaintenanceEntryGate
    (verifiedEditionApplicability : Prop) (authorizedEmployee alreadyServedPremises legalEntryWindow statutoryPurpose : Prop) : Prop :=
  verifiedEditionApplicability ∧ (authorizedEmployee ∧ alreadyServedPremises ∧ legalEntryWindow ∧ statutoryPurpose)

/-- C-44, s. 76. -/
def continuingUtilityEntryObstructionPenaltyMatches
    (verifiedEditionApplicability : Prop) (statutoryObstruction : Prop) (daysContinued penaltyDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (statutoryObstruction ∧ penaltyDollars = 40 + 4 * daysContinued)

/-- C-44, s. 77. -/
def utilityExpropriationProceedingGate
    (verifiedEditionApplicability : Prop) (necessaryOrProperWorks landWithin16KilometresOfRelevantTerritory consentUnavailable : Prop) : Prop :=
  verifiedEditionApplicability ∧ (necessaryOrProperWorks ∧ landWithin16KilometresOfRelevantTerritory ∧ consentUnavailable)

/-- C-44, s. 78. -/
def utilityBorrowingRateAvailable (verifiedEditionApplicability : Prop) (presidentAndDirectorsDeemRateNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (presidentAndDirectorsDeemRateNecessary)

/-- C-44, s. 79. -/
def utilityBorrowingSecurityGate
    (verifiedEditionApplicability : Prop) (companyOrPresident majorityDirectorsConsent coveredAssets securePrincipalAndInterest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (companyOrPresident ∧ majorityDirectorsConsent ∧ coveredAssets ∧ securePrincipalAndInterest)

/-- C-44, s. 80. -/
def utilityDebtSecurityTransferFormAvailable (verifiedEditionApplicability : Prop) (coveredSecurity directorSelectedForm : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSecurity ∧ directorSelectedForm)

/-- C-44, s. 81. -/
def coveredDebtSecurityDenominationCompliant (verifiedEditionApplicability : Prop) (faceValueDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (200 ≤ faceValueDollars)

/-- C-44, s. 82. -/
def pledgedSecuritiesPaymentPriorityCompliant (verifiedEditionApplicability : Prop) (rateable equitable noPreference : Prop) : Prop :=
  verifiedEditionApplicability ∧ (rateable ∧ equitable ∧ noPreference)

/-- C-44, s. 83. -/
def futureCallsRemainAvailableForCompanyPurposes (verifiedEditionApplicability : Prop) (bondAndSecurityDebt unpaidCalls : Nat) : Prop :=
  verifiedEditionApplicability ∧ (bondAndSecurityDebt ≤ unpaidCalls)

/-- C-44, s. 84. -/
def presidentOrManagerSigningAuthorizationAvailable
    (verifiedEditionApplicability : Prop) (boardResolutionEnteredInBooks signerPresidentOrManager : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardResolutionEnteredInBooks ∧ signerPresidentOrManager)

/-- C-44, s. 85. -/
def companyNegotiableInstrumentAuthority
    (verifiedEditionApplicability : Prop) (authorizedPresidentOrManager companyPurpose directorsDeemNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (authorizedPresidentOrManager ∧ companyPurpose ∧ directorsDeemNecessary)

/-- C-44, s. 86. -/
def utilityInstrumentBindsCompany (verifiedEditionApplicability : Prop) (coveredInstrument executedAsStatutorilyAuthorized : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredInstrument ∧ executedAsStatutorilyAuthorized)

/-- C-44, s. 87. -/
def unauthorizedUtilityConnectionFineMatches
    (verifiedEditionApplicability : Prop) (classifiedOffence : Prop) (connectionDays fineDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (classifiedOffence ∧ fineDollars = 120 + 4 * connectionDays)

/-- C-44, s. 88. -/
def utilitySupplyOffenceFineWithinMaximum
    (verifiedEditionApplicability : Prop) (classifiedWaterSupplyOrOveruseOffence : Prop) (fineDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (classifiedWaterSupplyOrOveruseOffence ∧ fineDollars ≤ 20)

/-- C-44, s. 89. -/
def meterUnderrecordingSanctionWithinRange
    (verifiedEditionApplicability : Prop) (knowinglyAndWilfullyQualifyingUnderrecording : Prop) (fineDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (knowinglyAndWilfullyQualifyingUnderrecording ∧ 4 ≤ fineDollars ∧ fineDollars ≤ 20)

/-- C-44, s. 90. -/
def wilfulPublicLampExtinguishingFineWithinRange
    (verifiedEditionApplicability : Prop) (willfullyExtinguishedCompanyPublicLampOrLight : Prop) (fineDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (willfullyExtinguishedCompanyPublicLampOrLight ∧ 4 ≤ fineDollars ∧ fineDollars ≤ 20)

/-- C-44, s. 94. -/
def utilityEquipmentProtectedFromPremisesClaims
    (verifiedEditionApplicability : Prop) (companyProperty coveredRentSeizureOrThirdPartyDebtClaim : Prop) : Prop :=
  verifiedEditionApplicability ∧ (companyProperty ∧ coveredRentSeizureOrThirdPartyDebtClaim)

/-- C-44, s. 95. -/
def electricalCompanyEquipmentProtectionExtension
    (verifiedEditionApplicability : Prop) (dulyConstitutedCoveredElectricCompany : Prop) : Prop :=
  verifiedEditionApplicability ∧ (dulyConstitutedCoveredElectricCompany)

/-- C-44, s. 96. -/
def electricalTransmissionLineSection9Applies (verifiedEditionApplicability : Prop) (buildingElectricityTransmissionLines : Prop) : Prop :=
  verifiedEditionApplicability ∧ (buildingElectricityTransmissionLines)

/-- C-44, s. 98. -/
def designatedMinisterAdministrationApplies (verifiedEditionApplicability : Prop) (nonRegistrarProvision : Prop) : Prop :=
  verifiedEditionApplicability ∧ (nonRegistrarProvision)

end QuebecLaw.UtilityCompanies.Provisions052To102
