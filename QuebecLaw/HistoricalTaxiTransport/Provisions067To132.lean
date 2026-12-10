namespace QuebecLaw.HistoricalTaxiTransport.Provisions067To132

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- T-11.1, s. 43. Shared service uses fare prescribed by authorizing regulation, by-law or contract. -/
def sharedTaxiFareMatches (historical : HistoricalContext) (charged prescribedFare : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (charged = prescribedFare)

/-- T-11.1, s. 44. Permit holder operating in permit region may use tariff providing odometer calculation. -/
def additionalOdometerTariffOption (historical : HistoricalContext) (taxiPermitHolder serviceWithinPermitRegion : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (taxiPermitHolder ∧ serviceWithinPermitRegion)

/-- T-11.1, s. 46. Limousine tariff uses time, zone, or both bases. -/
def limousineTariffBasisAllowed (historical : HistoricalContext) (hourAndFraction zone : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (hourAndFraction ∨ zone)

/-- T-11.1, s. 47. Tariffs for a specialized type may vary among carriers. -/
def specializedTariffMayVaryByCarrier (historical : HistoricalContext) (sameTypeOfSpecializedTransportation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sameTypeOfSpecializedTransportation)

/-- T-11.1, s. 48. Only discounts provided by the scale may be offered for covered transport. -/
def discountAllowedByScale (historical : HistoricalContext) (coveredTransportation discountWithinScale : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredTransportation ∧ discountWithinScale)

/-- T-11.1, s. 48.0.1. Extra charge prohibited unless prescribed by government regulation. -/
def extraTaxiChargeProhibited (historical : HistoricalContext) (driverRequiresChargeBeyondTariff governmentRegulationPrescribesCharge : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (driverRequiresChargeBeyondTariff ∧ ¬ governmentRegulationPrescribesCharge)

/-- T-11.1, s. 48.1. Customer refusing payment identifies themself when asked for civil remedy. -/
def customerIdentificationRequired (historical : HistoricalContext) (customerRefusesFareOrApplicableCharge peaceOfficerRequestsForCivilRemedy : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (customerRefusesFareOrApplicableCharge ∧ peaceOfficerRequestsForCivilRemedy)

/-- T-11.1, s. 59.1. Transport Minister can authorize compliance inspector. -/
def ministerInspectorAuthorizationAvailable (historical : HistoricalContext) (transportMinister compliancePurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (transportMinister ∧ compliancePurpose)

/-- T-11.1, s. 59.2. Officer or inspector’s role, official duty and compliance purpose gate. -/
def inspectionAuthorityContext (historical : HistoricalContext) (authorizedInspectorOrPeaceOfficer actingInDuties compliancePurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (authorizedInspectorOrPeaceOfficer ∧ actingInDuties ∧ compliancePurpose)

/-- T-11.1, s. 59.3. Prohibition on hindering peace officer or inspector. -/
def inspectorHindranceForbidden (historical : HistoricalContext) (peaceOfficerOrAuthorizedInspector hindrance : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficerOrAuthorizedInspector ∧ hindrance)

/-- T-11.1, s. 59.4. Inspector identifies themself and shows appropriate credentials. -/
def inspectionCredentialDutySatisfied (historical : HistoricalContext) (identifiedSelf showedCertificate showedBadgeAsApplicable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (identifiedSelf ∧ (showedCertificate ∨ showedBadgeAsApplicable))

/-- T-11.1, s. 59.5. Alternative legal grounds for seizure during qualifying inspection. -/
def automobileSeizureLegalGate (historical : HistoricalContext) (peaceOfficer section59p2Inspection reasonableGroundsForOffence riskOfAbsconding reasonableGroundsForSection70p1 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficer ∧ section59p2Inspection ∧ ((reasonableGroundsForOffence ∧ riskOfAbsconding) ∨ reasonableGroundsForSection70p1))

/-- T-11.1, s. 59.6. Seizing officer holds custody until court disposition. -/
def seizingOfficerRetainsCustody (historical : HistoricalContext) (seizedAutomobile courtDeclaredConfiscationOrOrderedReturn : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (seizedAutomobile ∧ ¬ courtDeclaredConfiscationOrOrderedReturn)

/-- T-11.1, s. 60. Government regulation may delimit urban areas. -/
def governmentMayDelimitUrbanAreas (historical : HistoricalContext) (governmentRegulationDelimitsUrbanAreas : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governmentRegulationDelimitsUrbanAreas)

/-- T-11.1, s. 61. Regional replacement by-law displaces specified government regulations for covered operators. -/
def governmentRegulationDisplaced (historical : HistoricalContext) (coveredRegulation coveredOperator inRegionalTerritory correspondingReplacementBylawInForce : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredRegulation ∧ coveredOperator ∧ inRegionalTerritory ∧ correspondingReplacementBylawInForce)

/-- T-11.1, s. 62. Regional authority can fix private fare by by-law. -/
def regionalAuthorityMayFixPrivateTariff (historical : HistoricalContext) (regionalAuthority bylawFixesPrivateFare : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regionalAuthority ∧ bylawFixesPrivateFare)

/-- T-11.1, s. 62.1. Special permit fee requires one of two territorial links. -/
def specialPermitFeeTerritorialGate (historical : HistoricalContext) (establishmentInTerritory storageAndMaintenancePlaceInTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (establishmentInTerritory ∨ storageAndMaintenancePlaceInTerritory)

/-- T-11.1, s. 63. First regulatory exercise requires resolution and 10-day, 180-day and 10-day successive deadlines. -/
def firstBylawSequenceTimingSatisfied (historical : HistoricalContext) (resolutionAdopted : Prop) (daysToPublish daysToPass daysToInformCommission : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (resolutionAdopted ∧ daysToPublish ≤ 10 ∧ daysToPass ≤ 180 ∧ daysToInformCommission ≤ 10)

/-- T-11.1, s. 64. Ninety-day ministerial period after receiving by-law copy. -/
def ministerialReviewOrdinaryWindowOpen (historical : HistoricalContext) (daysSinceReceipt : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceReceipt ≤ 90)

/-- T-11.1, s. 65. Default day-91 gate where no disallowance or hearing notice was received. -/
def bylawWaitingPeriodDefaultSatisfied (historical : HistoricalContext) (daysSinceMinisterReceived : Nat) (noDisallowanceOrHearingNotice : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (91 ≤ daysSinceMinisterReceived ∧ noDisallowanceOrHearingNotice)

/-- T-11.1, s. 66. Send draft to constituent municipalities before passing section 62 by-law. -/
def draftCopyDueBeforeBylaw (historical : HistoricalContext) (regionalCountyMunicipality bylawUnder62 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regionalCountyMunicipality ∧ bylawUnder62)

/-- T-11.1, s. 67. Joint board agreement territorial gate and all-participants urban area condition. -/
def intermunicipalAgreementTerritorialGate (historical : HistoricalContext) (sameRegionalCountyMunicipality includesUrbanAreaMunicipality allUrbanAreaMunicipalitiesParticipate : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sameRegionalCountyMunicipality ∧ (includesUrbanAreaMunicipality → allUrbanAreaMunicipalitiesParticipate))

/-- T-11.1, s. 68. Commission acts on taxi permits within regulations. -/
def commissionPermitActionWithinScope (historical : HistoricalContext) (taxiPermitAction regulatoryScopeAllows : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (taxiPermitAction ∧ regulatoryScopeAllows)

/-- T-11.1, s. 68.1. Eligible standing and thirty-day Tribunal deadline. -/
def commissionContestTimelyAndEligible (historical : HistoricalContext) (daysSinceEffective : Nat) (affectedPerson opponent attorneyGeneral : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceEffective ≤ 30 ∧ (affectedPerson ∨ opponent ∨ attorneyGeneral))

/-- T-11.1, s. 68.2. Attorney General may participate without notice as party. -/
def attorneyGeneralMayParticipate (historical : HistoricalContext) (tribunalHearing attorneyGeneral : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (tribunalHearing ∧ attorneyGeneral)

/-- T-11.1, s. 68.3. Tribunal cannot substitute public-interest assessment. -/
def publicInterestSubstitutionBar (historical : HistoricalContext) (tribunalAssessesFactOrLaw commissionPublicInterestAssessmentUnderActOrRegulations : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (tribunalAssessesFactOrLaw ∧ commissionPublicInterestAssessmentUnderActOrRegulations)

/-- T-11.1, s. 70. Fine bounds for listed statutory and subordinate contraventions. -/
def generalFineWithinBounds (historical : HistoricalContext) (section70Contravention : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (section70Contravention ∧ 75 ≤ dollars ∧ dollars ≤ 1400)

/-- T-11.1, s. 70.0.1. Fine bounds for section 4 contravention. -/
def section4FineWithinBounds (historical : HistoricalContext) (section4Contravention : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (section4Contravention ∧ 300 ≤ dollars ∧ dollars ≤ 1000)

/-- T-11.1, s. 70.1. Fine bounds for listed violations under section 70.1. -/
def listedOffenceFineWithinBounds (historical : HistoricalContext) (section70p1Contravention : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (section70p1Contravention ∧ 1000 ≤ dollars ∧ dollars ≤ 3000)

/-- T-11.1, s. 70.1.1. Fine for deviation from Commission tariff subject to section 42. -/
def privateTariffDeviationFineWithinBounds (historical : HistoricalContext) (carrierRequiresNonTariffRemunerationForPrivateTaxi section42Exception : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (carrierRequiresNonTariffRemunerationForPrivateTaxi ∧ ¬ section42Exception ∧ 75 ≤ dollars ∧ dollars ≤ 1400)

/-- T-11.1, s. 70.2. Permit scope overreach fines including repeat conviction. -/
def permitOverreachFineWithinBounds (historical : HistoricalContext) (suppliesBeyondSection91Or93Permit : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (suppliesBeyondSection91Or93Permit ∧ (if subsequent then 3000 ≤ dollars ∧ dollars ≤ 4000 else 2000 ≤ dollars ∧ dollars ≤ 3000))

/-- T-11.1, s. 70.3. Fine for unlicensed offer with exceptions and repeat bounds. -/
def unlicensedServiceOfferFineWithinBounds (historical : HistoricalContext) (offersRemuneratedAutomobilePassengerService holdsTaxiPermit fallsWithinStatutoryException : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (offersRemuneratedAutomobilePassengerService ∧ ¬ holdsTaxiPermit ∧ ¬ fallsWithinStatutoryException ∧ (if subsequent then 1000 ≤ dollars ∧ dollars ≤ 2000 else 500 ≤ dollars ∧ dollars ≤ 1000))

/-- T-11.1, s. 70.4. Fine for unlicensed offer of car lease with driver. -/
def unlicensedLeaseWithDriverFineWithinBounds (historical : HistoricalContext) (offersCarLeaseWithDriver holdsTaxiPermit : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (offersCarLeaseWithDriver ∧ ¬ holdsTaxiPermit ∧ 1000 ≤ dollars ∧ dollars ≤ 3000)

/-- T-11.1, s. 70.5. Fine for interests in both car-leasing and driver-service firms. -/
def dualFirmInterestFineWithinBounds (historical : HistoricalContext) (hasInterestInCarLeasingFirm hasInterestInDriverServiceFirm : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (hasInterestInCarLeasingFirm ∧ hasInterestInDriverServiceFirm ∧ 1000 ≤ dollars ∧ dollars ≤ 3000)

/-- T-11.1, s. 71. Knowing aid to listed offence makes aider a party. -/
def knowingAidCreatesPartyLiability (historical : HistoricalContext) (listedSection70Or70p1Offence knowingAidByActOrOmission : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (listedSection70Or70p1Offence ∧ knowingAidByActOrOmission)

/-- T-11.1, s. 72. Listed people who directed or consented to entity offence become parties. -/
def entityOffencePartyLiability (historical : HistoricalContext) (legalPersonGuiltyOfListedOffence directorEmployeeOrAgent orderedAuthorizedRecommendedOrConsented : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (legalPersonGuiltyOfListedOffence ∧ directorEmployeeOrAgent ∧ orderedAuthorizedRecommendedOrConsented)

/-- T-11.1, s. 73. Local authorities may institute penal proceedings for offences within territory. -/
def localProceedingsAuthorized (historical : HistoricalContext) (regionalAuthorityOrMunicipality offenceUnderAct committedInOwnTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regionalAuthorityOrMunicipality ∧ offenceUnderAct ∧ committedInOwnTerritory)

/-- T-11.1, s. 77.3. Payment of proper sum to prosecutor or designate is deemed payment. -/
def paymentDeemedMade (historical : HistoricalContext) (properSumPaid recipientProsecutorOrDesignate : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (properSumPaid ∧ recipientProsecutorOrDesignate)

/-- T-11.1, s. 78. Passenger transport by automobile is presumed to be remunerated in proceedings. -/
def remunerationPresumed (historical : HistoricalContext) (proceedings passengerTransportationByAutomobile : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (proceedings ∧ passengerTransportationByAutomobile)

/-- T-11.1, s. 79. Timely proof in 48 hours ends effect of qualifying statement of offence. -/
def statementCeasesAfterTimelyProof (historical : HistoricalContext) (qualifyingNotice proofToAuthorizedRecipient : Prop) (hoursSinceNotice : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (qualifyingNotice ∧ proofToAuthorizedRecipient ∧ hoursSinceNotice ≤ 48)

/-- T-11.1, s. 79.1. Prohibition on hindering qualifying enforcement officer or employee. -/
def enforcementHindranceForbidden (historical : HistoricalContext) (peaceOfficerOrAuthorizedRegionalEmployee hindered : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficerOrAuthorizedRegionalEmployee ∧ hindered)

/-- T-11.1, s. 79.2. Qualifying regional employee produces credentials upon request. -/
def regionalEmployeeCredentialProductionRequired (historical : HistoricalContext) (authorizedUnder79 requested : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (authorizedUnder79 ∧ requested)

/-- T-11.1, s. 80. Fine belongs wholly to prosecuting local authority. -/
def collectedFineBelongsToLocalProsecutor (historical : HistoricalContext) (regionalAuthorityOrMunicipalityInstitutedProceedings : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regionalAuthorityOrMunicipalityInstitutedProceedings)

end QuebecLaw.HistoricalTaxiTransport.Provisions067To132
