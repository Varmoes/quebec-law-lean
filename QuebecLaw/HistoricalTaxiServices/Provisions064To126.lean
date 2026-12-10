namespace QuebecLaw.HistoricalTaxiServices.Provisions064To126

/-- The repealed Act is modeled only on verified historical facts before October 10, 2020. -/
def historicallyApplicable (dateKey : Nat) (historicalVersionVerified : Prop) : Prop :=
  dateKey < 20201010 ∧ historicalVersionVerified

/-- S-6.01, s. 55. Models production obligation on qualified request. -/
def driverTaxiPermitProductionDuty (dateKey : Nat) (historicalVersionVerified : Prop) (qualifiedOfficerOrInspectorRequests : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualifiedOfficerOrInspectorRequests)

/-- S-6.01, s. 56. Models owner maintenance duty. -/
def taxiOwnerMaintenanceComplianceSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (keptVehicleInGoodCondition compliedWithApplicableMaintenanceRequirements : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (keptVehicleInGoodCondition ∧ compliedWithApplicableMaintenanceRequirements)

/-- S-6.01, s. 57. Models 48-hour minor repair condition. -/
def minorReportedTaxiDefectRepairedTimely (dateKey : Nat) (historicalVersionVerified : Prop) (minorDefectReported : Prop) (hoursToRepair : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (minorDefectReported ∧ hoursToRepair ≤ 48)

/-- S-6.01, s. 58. Models correction duty on notice. -/
def manufacturerTaxiDefectCorrectionDuty (dateKey : Nat) (historicalVersionVerified : Prop) (ownerPermitHolder advisedOfStatutoryManufacturerDefectNotice : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (ownerPermitHolder ∧ advisedOfStatutoryManufacturerDefectNotice)

/-- S-6.01, s. 59. Models qualification duty triggered by supplied-driver arrangement. -/
def intermediarySuppliedDriverQualificationRequired (dateKey : Nat) (historicalVersionVerified : Prop) (intermediaryProvidesDriverToTaxiOwner : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (intermediaryProvidesDriverToTaxiOwner)

/-- S-6.01, s. 59.1. Models continuous dispatch duty. -/
def intermediaryContinuousTaxiDispatchDutySatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (dispatchAvailableAtAllTimes : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (dispatchAvailableAtAllTimes)

/-- S-6.01, s. 59.2. Models regulated data obligations. -/
def intermediaryRequiredDataCollectionSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (collectsAndRetainsPrescribedInformation compliesWithRegulatoryConditions : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (collectsAndRetainsPrescribedInformation ∧ compliesWithRegulatoryConditions)

/-- S-6.01, s. 60. Models public hearing prerequisite. -/
def taxiRatePublicHearingRequirementSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (commissionFixedRates publicHearingHeldFirst : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (commissionFixedRates → publicHearingHeldFirst)

/-- S-6.01, s. 61. Models fare calculation by classified authorized method. -/
def taxiRateCalculationMethodAuthorized (dateKey : Nat) (historicalVersionVerified : Prop) (prescribedAuthorizedMethod : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (prescribedAuthorizedMethod)

/-- S-6.01, s. 62. Models contractual fare exception. -/
def taxiContractFareDepartureAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (partiesAgreedInWriting copyKeptAtAuthorizedLocation regulatoryConditionsMet : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (partiesAgreedInWriting ∧ copyKeptAtAuthorizedLocation ∧ regulatoryConditionsMet)

/-- S-6.01, s. 63. Models the controlling source for shared-service fares. -/
def sharedTaxiFareConforms (dateKey : Nat) (historicalVersionVerified : Prop) (farePrescribedByApplicableRegulationOrAuthorizingContract : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (farePrescribedByApplicableRegulationOrAuthorizingContract)

/-- S-6.01, s. 64. Models prohibition on unprescribed extra charges. -/
def unprescribedAdditionalTaxiChargeProhibited (dateKey : Nat) (historicalVersionVerified : Prop) (additionalChargeRequested prescribedByRegulation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (additionalChargeRequested ∧ ¬ prescribedByRegulation)

/-- S-6.01, s. 65. Models duty to identify for civil recourse. -/
def nonpayingTaxiCustomerIdentificationRequired (dateKey : Nat) (historicalVersionVerified : Prop) (refusesFareAndCharges requestedByPeaceOfficer : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (refusesFareAndCharges ∧ requestedByPeaceOfficer)

/-- S-6.01, s. 66. Models the three authorization routes. -/
def historicalTaxiInspectorAuthorizationGate (dateKey : Nat) (historicalVersionVerified : Prop) (peaceOfficer speciallyAuthorizedByMinister authorizedEmployeeOfCoveredAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (peaceOfficer ∨ speciallyAuthorizedByMinister ∨ authorizedEmployeeOfCoveredAuthority)

/-- S-6.01, s. 67. Models the legal inspection scope gate. -/
def taxiInspectorPowersAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (authorizedInspector actingToVerifyCompliance : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (authorizedInspector ∧ actingToVerifyCompliance)

/-- S-6.01, s. 67.1. Models the authorization classes for investigation. -/
def historicalTaxiInvestigatorAuthorizationGate (dateKey : Nat) (historicalVersionVerified : Prop) (peaceOfficer speciallyAuthorizedByMinister authorizedEmployeeOfCoveredAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (peaceOfficer ∨ speciallyAuthorizedByMinister ∨ authorizedEmployeeOfCoveredAuthority)

/-- S-6.01, s. 67.2. Models protection for good-faith acts in official functions. -/
def taxiInspectorOrInvestigatorGoodFaithImmunity (dateKey : Nat) (historicalVersionVerified : Prop) (authorizedInspectorOrInvestigator officialFunctions goodFaith : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (authorizedInspectorOrInvestigator ∧ officialFunctions ∧ goodFaith)

/-- S-6.01, s. 68. Models the agreement authority between the named bodies. -/
def taxiAdministrativeAgreementAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (societeAndEligibleSection13Authority agreementConcernsStatutoryAdministration : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (societeAndEligibleSection13Authority ∧ agreementConcernsStatutoryAdministration)

/-- S-6.01, s. 69. Models the qualified interference prohibition. -/
def taxiInspectionInterferenceProhibited (dateKey : Nat) (historicalVersionVerified : Prop) (interferenceOrMisleadingOfCoveredOfficial : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (interferenceOrMisleadingOfCoveredOfficial)

/-- S-6.01, s. 70. Models credential production duty. -/
def taxiInspectorCredentialsDutySatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (requestedIdentification provedIdentityAndShowedApplicableCredentials : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requestedIdentification → provedIdentityAndShowedApplicableCredentials)

/-- S-6.01, s. 71. Models two seizure authority gates. -/
def taxiVehicleSeizureAuthorityGate (dateKey : Nat) (historicalVersionVerified : Prop) (authorizedOfficial reasonableGroundsFor117ParagraphOne reasonableGroundsForOtherOffence abscondingRisk : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (authorizedOfficial ∧ (reasonableGroundsFor117ParagraphOne ∨ (reasonableGroundsForOtherOffence ∧ abscondingRisk)))

/-- S-6.01, s. 71.1. Models 7-, 30- and 90-day levels using qualifying convictions as classified inputs. -/
def taxiLicenceSuspensionDurationSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (qualifyingOfficial reasonableGroundsUnder117ParagraphTwo : Prop) (priorConvictionsInTenYears durationDays : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualifyingOfficial ∧ reasonableGroundsUnder117ParagraphTwo ∧ durationDays = (if priorConvictionsInTenYears = 0 then 7 else if priorConvictionsInTenYears = 1 then 30 else 90))

/-- S-6.01, s. 71.2. Models lifting by a Québec Court judge upon proof. -/
def taxiLicenceSuspensionMayBeLifted (dateKey : Nat) (historicalVersionVerified : Prop) (suspensionUnder71point1 proofOfNoContravention competentJudgeInCivilChambers : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (suspensionUnder71point1 ∧ proofOfNoContravention ∧ competentJudgeInCivilChambers)

/-- S-6.01, s. 71.3. Models incorporation of classified Highway Safety Code rules. -/
def highwayRulesAdaptedToTaxiSuspension (dateKey : Nat) (historicalVersionVerified : Prop) (suspensionUnder71point1 coveredHighwayRule : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (suspensionUnder71point1 ∧ coveredHighwayRule)

/-- S-6.01, s. 71.4. Models impoundment duration equivalence. -/
def taxiImpoundmentDurationMatchesSuspension (dateKey : Nat) (historicalVersionVerified : Prop) (triggeringSuspension : Prop) (suspensionDays impoundingDays : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (triggeringSuspension ∧ suspensionDays = impoundingDays)

/-- S-6.01, s. 71.5. Models incorporation of ss. 209.3 and 209.10. -/
def highwayRulesAdaptedToTaxiSeizure (dateKey : Nat) (historicalVersionVerified : Prop) (seizureUnder71point4 coveredHighwayRule : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (seizureUnder71point4 ∧ coveredHighwayRule)

/-- S-6.01, s. 71.6. Models both owner release routes. -/
def taxiImpoundmentEarlyReleaseGate (dateKey : Nat) (historicalVersionVerified : Prop) (requestedByOwner judgeAuthorizes ownerWasDriver unforeseeableDriverContravention ownerProvesNoContravention : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requestedByOwner ∧ judgeAuthorizes ∧ ((¬ ownerWasDriver ∧ unforeseeableDriverContravention) ∨ (ownerWasDriver ∧ ownerProvesNoContravention)))

/-- S-6.01, s. 71.7. Models statutory treatment under named sections. -/
def taxiSuspensionCountsAsHighwayPenalty (dateKey : Nat) (historicalVersionVerified : Prop) (suspensionUnder71point1 highwaySection105Or106Purpose : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (suspensionUnder71point1 ∧ highwaySection105Or106Purpose)

/-- S-6.01, s. 79. Models Commission power subject to classified statutory conditions. -/
def commissionHistoricTaxiPermitPowerAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (powerListedUnder79 specificallyApplicable : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (20020630 ≤ dateKey ∧ powerListedUnder79 ∧ specificallyApplicable)

/-- S-6.01, s. 80. Models prior notice and 10-day response period with statutory exceptions. -/
def historicTaxiDecisionPriorNoticeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (writtenNoticeToPersonAndApplicableCreditor urgentOrPreventsIrreparableHarm : Prop) (daysForObservations : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (urgentOrPreventsIrreparableHarm ∨ (writtenNoticeToPersonAndApplicableCreditor ∧ 10 ≤ daysForObservations))

/-- S-6.01, s. 81. Models routed review under T-12 ss. 17.2–17.4. -/
def historicTaxiCommissionDecisionReviewAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (commissionDecision qualifiesUnderTransportActReview : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (commissionDecision ∧ qualifiesUnderTransportActReview)

/-- S-6.01, s. 82. Models the inquiry basis. -/
def historicTaxiEnforcementInquiryAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (ownInitiativeOrRequest possibleContraventionOfActOrRegulation : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (ownInitiativeOrRequest ∧ possibleContraventionOfActOrRegulation)

/-- S-6.01, s. 82.1. Models the particular authorized use of information. -/
def historicTaxiIndictmentInformationUseAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (policeTransmittedUnderPrescribedRule takingSection79Item12Measure : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (policeTransmittedUnderPrescribedRule ∧ takingSection79Item12Measure)

/-- S-6.01, s. 83. Models the basis of Commission standing. -/
def historicTaxiCreditorInjunctionApplicationGate (dateKey : Nat) (historicalVersionVerified : Prop) (hypothecaryCreditorIncitedDebtor debtorConvictedOfResultingAct : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (hypothecaryCreditorIncitedDebtor ∧ debtorConvictedOfResultingAct)

/-- S-6.01, s. 83.1. Models required disclosure for decisions. -/
def historicTaxiCommissionInformationDuty (dateKey : Nat) (historicalVersionVerified : Prop) (coveredAuthority commissionRequestsForStatutoryDecision : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (coveredAuthority ∧ commissionRequestsForStatutoryDecision)

/-- S-6.01, s. 84. Models administrative agreement authority. -/
def historicTaxiAdministrativeAgreementAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (agreementWithMinisterOrBody necessaryForActPurposes : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (agreementWithMinisterOrBody ∧ necessaryForActPurposes)

/-- S-6.01, s. 84.0.1. Models the T-12 mediation cross-reference. -/
def historicTaxiTransportMediationSubdivisionApplies (dateKey : Nat) (historicalVersionVerified : Prop) (taxiTransportation statutoryRuleWithinReferencedSubdivision : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (taxiTransportation ∧ statutoryRuleWithinReferencedSubdivision)

/-- S-6.01, s. 84.1. Models appointment gate. -/
def historicTaxiEthicsArbitratorAppointmentAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (eitherPartyRequests coveredEthicsBylawDispute qualifyingServiceRelationship : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (eitherPartyRequests ∧ coveredEthicsBylawDispute ∧ qualifyingServiceRelationship)

/-- S-6.01, s. 84.2. Models conflicts and agreed mediation exception. -/
def historicTaxiArbitratorIndependenceSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (interestInDispute representedParty previouslyMediatedPartiesDispute partiesConsent : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (¬ interestInDispute ∧ ¬ representedParty ∧ (previouslyMediatedPartiesDispute → partiesConsent))

/-- S-6.01, s. 84.3. Models authority to order conduct within the dispute. -/
def historicTaxiArbitratorMayOrderPartyConduct (dateKey : Nat) (historicalVersionVerified : Prop) (withinJurisdiction resolvesDisputeUnderApplicableLaw : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (withinJurisdiction ∧ resolvesDisputeUnderApplicableLaw)

/-- S-6.01, s. 84.4. Models decision form and three-month deadline. -/
def historicTaxiArbitrationDecisionFormSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (written reasoned signed promptlyForwarded : Prop) (monthsAfterUnderAdvisement : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (written ∧ reasoned ∧ signed ∧ promptlyForwarded ∧ monthsAfterUnderAdvisement ≤ 3)

/-- S-6.01, s. 84.4.1. Models losing party default cost liability. -/
def historicTaxiDefaultArbitrationCostDuty (dateKey : Nat) (historicalVersionVerified : Prop) (partyLost reasonedDecisionReallocatesCosts : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (partyLost ∧ ¬ reasonedDecisionReallocatesCosts)

/-- S-6.01, s. 84.5. Models immunity for good-faith official acts. -/
def historicTaxiArbitratorGoodFaithActImmunity (dateKey : Nat) (historicalVersionVerified : Prop) (officialArbitrationAct goodFaith : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (officialArbitrationAct ∧ goodFaith)

/-- S-6.01, s. 85. Models gate for contested individual decisions. -/
def historicTaxiTribunalContestTimely (dateKey : Nat) (historicalVersionVerified : Prop) (individualCommissionDecision eligibleApplicant : Prop) (daysAfterEffectiveDate : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (individualCommissionDecision ∧ eligibleApplicant ∧ daysAfterEffectiveDate ≤ 30)

/-- S-6.01, s. 86. Models participation by right without notice. -/
def historicTaxiAttorneyGeneralMayParticipate (dateKey : Nat) (historicalVersionVerified : Prop) (coveredHearing : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (coveredHearing)

/-- S-6.01, s. 87. Models no substitution on the public interest. -/
def historicTaxiTribunalPublicInterestSubstitutionBar (dateKey : Nat) (historicalVersionVerified : Prop) (proposedSubstitutionOfTribunalPublicInterestAssessment : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (proposedSubstitutionOfTribunalPublicInterestAssessment)

/-- S-6.01, s. 88. Models statutory rulemaking authority for a classified subject. -/
def historicTaxiGovernmentRegulationAuthority (dateKey : Nat) (historicalVersionVerified : Prop) (matterWithinEnumeratedStatutoryAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (matterWithinEnumeratedStatutoryAuthority)

/-- S-6.01, s. 89. Models delegation scope. -/
def historicTaxiMunicipalRegulatoryDelegationAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (governmentDelegates qualifyingMunicipalOrSupramunicipalAuthority powerInEnumeratedSubparagraphs : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (governmentDelegates ∧ qualifyingMunicipalOrSupramunicipalAuthority ∧ powerInEnumeratedSubparagraphs)

/-- S-6.01, s. 89.1. Models order and pilot purpose. -/
def historicTaxiPilotProjectAuthorizationGate (dateKey : Nat) (historicalVersionVerified : Prop) (ministerialOrder purposeWithinTaxiPilotMandate : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (ministerialOrder ∧ purposeWithinTaxiPilotMandate)

/-- S-6.01, s. 89.2. Models the prior public consultation trigger. -/
def historicTaxiPriorPublicConsultationDuty (dateKey : Nat) (historicalVersionVerified : Prop) (governmentDecisionOrRegulationUnder5point1Or10point1 : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (governmentDecisionOrRegulationUnder5point1Or10point1)

/-- S-6.01, s. 90. Models §90 fine limits in dollars. -/
def taxiOwnerFirstFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (125 ≤ fine ∧ fine ≤ 375)

/-- S-6.01, s. 91. Models §91 fine limits in dollars. -/
def taxiOwnerSecondFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (250 ≤ fine ∧ fine ≤ 750)

/-- S-6.01, s. 92. Models §92 fine limits in dollars. -/
def taxiOwnerThirdFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (300 ≤ fine ∧ fine ≤ 900)

/-- S-6.01, s. 93. Models §93 fine limits in dollars. -/
def taxiOwnerFourthFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (500 ≤ fine ∧ fine ≤ 1500)

/-- S-6.01, s. 94. Models §94 fine limits in dollars. -/
def taxiOwnerSpecializedServiceFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (600 ≤ fine ∧ fine ≤ 1800)

/-- S-6.01, s. 95. Models §95 fine limits in dollars. -/
def taxiOwnerSpecializedAutoFineRangeSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (fine : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (700 ≤ fine ∧ fine ≤ 2100)

end QuebecLaw.HistoricalTaxiServices.Provisions064To126
