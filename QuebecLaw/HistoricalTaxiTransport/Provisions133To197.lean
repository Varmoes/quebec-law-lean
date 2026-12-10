namespace QuebecLaw.HistoricalTaxiTransport.Provisions133To197

/-- Historical application of the repealed Act requires verification of the applicable version. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 81. Proceedings may be brought before the qualifying municipal court. -/
def municipalCourtProceedingAvailable (context : ArchivedContext)
    (regionalOrMunicipalTerritorySubjectInWholeOrPartToCourt : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (regionalOrMunicipalTerritorySubjectInWholeOrPartToCourt)

/-- Section 82. Application to replace a qualifying permit before April 1, 1985. -/
def specializedPermitApplicationAvailable (context : ArchivedContext)
    (qualifyingNonTaxiOwnerPermit remuneratedTransportByNonTaxiAutomobile : Prop) (applicationDate : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingNonTaxiOwnerPermit ∧ remuneratedTransportByNonTaxiAutomobile ∧ applicationDate < 19850401)

/-- Section 83. Chapter permit restricted to its authorized specialized transportation. -/
def specializedPermitAllowsTransport (context : ArchivedContext)
    (permitIssuedUnderChapter transportationIsSpecializedAndAuthorized : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (permitIssuedUnderChapter ∧ transportationIsSpecializedAndAuthorized)

/-- Section 84. Exceptions for s. 21 and ss. 49–59. -/
def ordinaryProvisionExcluded (context : ArchivedContext)
    (specializedPermitIssuedUnderChapter : Prop) (sectionNumber : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (specializedPermitIssuedUnderChapter ∧ (sectionNumber = 21 ∨ (49 ≤ sectionNumber ∧ sectionNumber ≤ 59)))

/-- Section 86. Qualifying predecessor permit may be replaced by a limousine permit. -/
def limousineReplacementPermitAvailable (context : ArchivedContext)
    (oldPermitInForceNov16_1983 noSocialEventRestriction permitsNonTaxiLuxuryTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (oldPermitInForceNov16_1983 ∧ noSocialEventRestriction ∧ permitsNonTaxiLuxuryTransport)

/-- Section 87. Cap by qualifying fleet registered and operated between 1980 and November 16, 1983. -/
def firmLimousineMaximumValid (context : ArchivedContext)
    (maximum historicalRegisteredOperatedMaximum : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (maximum ≤ historicalRegisteredOperatedMaximum)

/-- Section 88. Territorial rule and its endpoint or underserved-area exceptions. -/
def montrealLimousineTripWithinTerritorialRule (context : ArchivedContext)
    (pickupInMontrealUrbanCommunity destinationInMontrealUrbanCommunity bothOutsideAndUnserved : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (pickupInMontrealUrbanCommunity ∨ destinationInMontrealUrbanCommunity ∨ bothOutsideAndUnserved)

/-- Section 90. Only Commission-registered limousines qualify. -/
def limousineRegistrationConditionMet (context : ArchivedContext)
    (usesOnlyCommissionRegisteredLimousines : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (usesOnlyCommissionRegisteredLimousines)

/-- Section 90.1. Government order and continuous use of historical authority for a non-taxi-permit holder. -/
def regionalLimousinePermitAvailable (context : ArchivedContext)
    (effectiveGovernmentOrder holdsTaxiPermit eligibleUnder1985Section77 exerciseContinuous : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (effectiveGovernmentOrder ∧ ¬ holdsTaxiPermit ∧ eligibleUnder1985Section77 ∧ exerciseContinuous)

/-- Section 90.2. Regional principal-establishment territory and historical fleet cap. -/
def regionalLimousineMaximumAndAreaValid (context : ArchivedContext)
    (territoryContainsPrincipalEstablishment : Prop) (maximum historicalSection77Maximum : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (territoryContainsPrincipalEstablishment ∧ maximum ≤ historicalSection77Maximum)

/-- Section 90.3. Issuing area or statutory endpoint and underserved-area exceptions. -/
def regionalLimousineTripWithinTerritorialRule (context : ArchivedContext)
    (pickupInIssuingAuthorityArea destinationInIssuingAuthorityArea bothOutsideAndUnserved : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (pickupInIssuingAuthorityArea ∨ destinationInIssuingAuthorityArea ∨ bothOutsideAndUnserved)

/-- Section 90.4. Identifies the two statutory references for regional limousine permits. -/
def regionalPermitCrossReferenceApplies (context : ArchivedContext)
    (permitIssuedUnderSection90_1 : Prop) (sectionNumber : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (permitIssuedUnderSection90_1 ∧ (sectionNumber = 89 ∨ sectionNumber = 90))

/-- Section 90.5. Fleet cap revised from April 1, 1997 using qualifying 1995–1997 operation. -/
def revisedLimousineMaximumMatches (context : ArchivedContext)
    (permitMaximum observedMaximumDuringStatutoryWindow : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (permitMaximum = observedMaximumDuringStatutoryWindow)

/-- Section 90.6. Limousine permit holder must declare storage and maintenance address. -/
def limousineStorageAddressMustBeDeclared (context : ArchivedContext)
    (holdsPermitUnderSection86Or90_1 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (holdsPermitUnderSection86Or90_1)

/-- Section 91. Restricted single-vehicle permit for four listed events, valid Québec-wide. -/
def specialEventPermitAvailable (context : ArchivedContext)
    (applied meetsRegulatoryConditions remuneratedTransportForCoveredEvent : Prop) (automobiles : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (applied ∧ meetsRegulatoryConditions ∧ remuneratedTransportForCoveredEvent ∧ automobiles = 1)

/-- Section 91.1. Storage and maintenance address disclosure. -/
def eventPermitStorageAddressMustBeDeclared (context : ArchivedContext)
    (holdsSection91Permit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (holdsSection91Permit)

/-- Section 92. Eligible permit holders may operate comparable service without separate s. 91 permit. -/
def eventServiceNeedsNoSeparatePermit (context : ArchivedContext)
    (taxiOrLimousinePermitHolder usesCorrespondingPermittedVehicle serviceComparableToSection91 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (taxiOrLimousinePermitHolder ∧ usesCorrespondingPermittedVehicle ∧ serviceComparableToSection91)

/-- Section 93. Single-vehicle Québec-wide restricted permit for antique automobile transport. -/
def antiqueAutomobilePermitAvailable (context : ArchivedContext)
    (applied meetsRegulatoryConditions remuneratedTransportByAntiqueAutomobile : Prop) (automobiles : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (applied ∧ meetsRegulatoryConditions ∧ remuneratedTransportByAntiqueAutomobile ∧ automobiles = 1)

/-- Section 94. Six-month initial term ceiling. -/
def antiquePermitTermWithinLimit (context : ArchivedContext)
    (withinSixCalendarMonths : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (withinSixCalendarMonths)

/-- Section 94.1. Commission authorization for a permit holder on designated routes and tariffs. -/
def commissionMayAuthorizeTouristService (context : ArchivedContext)
    (hasTaxiPermit usesRoutesAndTariffsDeterminedByCommission : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (hasTaxiPermit ∧ usesRoutesAndTariffsDeterminedByCommission)

/-- Section 94.2. Tourist service must accord with Commission authorization. -/
def touristTaxiServiceComplies (context : ArchivedContext)
    (providedAccordingToCommissionAuthorization : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (providedAccordingToCommissionAuthorization)

/-- Section 116. Covered former statutory or regulatory references map to equivalent rules. -/
def legacyReferenceMapsToEquivalentProvision (context : ArchivedContext)
    (coveredLegacyTaxiOrDriverPermitReference equivalentProvisionExists : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (coveredLegacyTaxiOrDriverPermitReference ∧ equivalentProvisionExists)

/-- Section 116.1. Consistent Transport Act rules apply with adaptations. -/
def adaptedTransportRuleApplies (context : ArchivedContext)
    (coveredInquiryCommissionOrReviewRule consistentWithTaxiAct : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (coveredInquiryCommissionOrReviewRule ∧ consistentWithTaxiAct)

/-- Section 116.2. Qualifying enforcement personnel may act as inspectors. -/
def enforcementPersonnelMayActAsInspector (context : ArchivedContext)
    (peaceOfficerOrRegionalEmployee entrustedWithEnforcement : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (peaceOfficerOrRegionalEmployee ∧ entrustedWithEnforcement)

/-- Section 117. Transitional deeming before April 1, 1985. -/
def oldTaxiPermitDeemedNew (context : ArchivedContext)
    (ownerPermitUnderListedFormerRegime : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (ownerPermitUnderListedFormerRegime ∧ date < 19850401)

/-- Section 119. Pending taxi matters continue under this Act. -/
def pendingTaxiMatterContinues (context : ArchivedContext)
    (pendingBeforeCommissionUnderTransportActOnDec21_1983 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (pendingBeforeCommissionUnderTransportActOnDec21_1983)

/-- Section 120. Act does not apply to the carrier for performance and duration of a qualifying contract. -/
def accessibilityContractExemptionApplies (context : ArchivedContext)
    (contractBeforeNov16_1983 withMunicipalityOrPublicTransportBody providesTransportationForPersonsWithDisabilities carrierBoundAndPerformingWithinTerm : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (contractBeforeNov16_1983 ∧ withMunicipalityOrPublicTransportBody ∧ providesTransportationForPersonsWithDisabilities ∧ carrierBoundAndPerformingWithinTerm)

/-- Section 121. Earlier Commission recognition carries over. -/
def formerTaxiLeagueDeemedRecognized (context : ArchivedContext)
    (commissionRecognizedBeforeNov16_1983 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (commissionRecognizedBeforeNov16_1983)

/-- Section 122. Administration assigned to Minister of Transport. -/
def transportMinisterResponsible (context : ArchivedContext)
    (actorIsMinisterOfTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actorIsMinisterOfTransport)

/-- Section 123. Contracting power cannot be restricted for designated special or shared taxi service. -/
def collectiveAgreementRestrictionIneffective (context : ArchivedContext)
    (publicTransportBodyCollectiveAgreement restrictsQualifyingTaxiContract : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (publicTransportBodyCollectiveAgreement ∧ restrictsQualifyingTaxiContract)

end QuebecLaw.HistoricalTaxiTransport.Provisions133To197
