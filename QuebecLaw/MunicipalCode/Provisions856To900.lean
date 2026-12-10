namespace QuebecLaw.MunicipalCode.Provisions856To900

/-- C-27.1, s. 676: Bars a second meeting of the stated kind on the same subject in the same fiscal period absent board consent. -/
def MunicipalAssociationSecondSpecialMeetingBarApplies (firstSpecialMeetingRequestedByMembers sameSubject sameFiscalPeriod boardConsents : Prop) : Prop :=
  firstSpecialMeetingRequestedByMembers ∧ sameSubject ∧ sameFiscalPeriod ∧ ¬ boardConsents

/-- C-27.1, s. 677: Covered ratepayer rules extend to State mandatary. -/
def MunicipalAssociationBusinessRatepayerRulesApplyToStateMandatary (stateMandatary eligibleBusinessRatepayer : Prop) : Prop :=
  stateMandatary ∧ eligibleBusinessRatepayer

/-- C-27.1, s. 678: Regional county by-laws or resolutions on matters mentioned in listed articles. -/
def RegionalCountyMunicipalityReferencedLegislativePowerAvailable (matterMentionedInListedArticles : Prop) : Prop :=
  matterMentionedInListedArticles

/-- C-27.1, s. 678.0.1: Police-service jurisdiction resolution needs ministerial approval to take effect. -/
def RegionalCountyPoliceJurisdictionResolutionEffectiveApprovalGate (assertsPoliceServiceJurisdiction ministerOfPublicSecurityApproved : Prop) : Prop :=
  assertsPoliceServiceJurisdiction → ministerOfPublicSecurityApproved

/-- C-27.1, s. 678.0.2: Statutory priority of jurisdiction resolution terms over conflicting article 10.3 by-law terms. -/
def RegionalCountyJurisdictionResolutionTermsPrevail (conflictingTermsRelevantToArticles10Point1And10Point2 : Prop) : Prop :=
  conflictingTermsRelevantToArticles10Point1And10Point2

/-- C-27.1, s. 678.0.2.1: Targeted assertion by by-law over listed subject areas. -/
def RegionalCountyTargetedJurisdictionBylawAvailable (assertedByBylaw coveredLocalMunicipality coveredStatutoryField : Prop) : Prop :=
  assertedByBylaw ∧ coveredLocalMunicipality ∧ coveredStatutoryField

/-- C-27.1, s. 678.0.2.2: Intention resolution identifies subjects and municipalities, with authenticated registered-mail copies. -/
def RegionalCountyJurisdictionIntentionResolutionNoticeSatisfied (resolutionIdentifiesMunicipalitiesAndMatter authenticatedCopySentByRegisteredMailToAllLocalMunicipalities : Prop) : Prop :=
  resolutionIdentifiesMunicipalitiesAndMatter ∧ authenticatedCopySentByRegisteredMailToAllLocalMunicipalities

/-- C-27.1, s. 678.0.2.3: Sixty-day transmission deadline for locally supplied inventory. -/
def LocalJurisdictionTransferInventoryTransmittedInTime (inventoryTransmittedToRegionalCounty : Prop) (daysAfterResolutionNotification : Nat) : Prop :=
  inventoryTransmittedToRegionalCounty ∧ daysAfterResolutionNotification ≤ 60

/-- C-27.1, s. 678.0.2.4: Commission referral after failed agreement within 15 days after deadline. -/
def RegionalCountyTransferConditionsReferralTimely (equipmentOrMaterialIdentified noAgreementWithinSixtyDayLimit referralToCommission : Prop) (daysAfterAgreementDeadline : Nat) : Prop :=
  equipmentOrMaterialIdentified ∧ noAgreementWithinSixtyDayLimit ∧ referralToCommission ∧ daysAfterAgreementDeadline ≤ 15

/-- C-27.1, s. 678.0.2.5: Temporary constraint on hiring and compensation increases with two exceptions. -/
def LocalJurisdictionTransferEmploymentFreezeApplies (withinStatutoryWindow coveredEmploymentIncreaseOrHiring regionalCountyAuthorized requiredByExistingAgreementOrContract : Prop) : Prop :=
  withinStatutoryWindow ∧ coveredEmploymentIncreaseOrHiring ∧ ¬ regionalCountyAuthorized ∧ ¬ requiredByExistingAgreementOrContract

/-- C-27.1, s. 678.0.2.6: Safeguard against dismissal solely due to jurisdiction loss. -/
def LocalJurisdictionLossAloneCannotJustifyDismissal (localOfficerOrEmployee solelyBecauseOfJurisdictionLossUnderBylaw : Prop) : Prop :=
  localOfficerOrEmployee ∧ solelyBecauseOfJurisdictionLossUnderBylaw

/-- C-27.1, s. 678.0.2.7: Ordinary adoption and commencement window with no equipment or materials listed. -/
def RegionalCountyJurisdictionBylawNoEquipmentWindowSatisfied (noEquipmentOrMaterialIdentified : Prop) (daysAfterNotice : Nat) : Prop :=
  noEquipmentOrMaterialIdentified ∧ 90 ≤ daysAfterNotice ∧ daysAfterNotice ≤ 180

/-- C-27.1, s. 678.0.2.8: Effective by-law triggers clerk-treasurer's authenticated copies. -/
def RegionalCountyJurisdictionBylawCopyDutyTriggered (bylawAdoptedUnder678Point0Point2Point1 enteredIntoForce : Prop) : Prop :=
  bylawAdoptedUnder678Point0Point2Point1 ∧ enteredIntoForce

/-- C-27.1, s. 678.0.2.9: Withdrawal right unavailable for targeted assertion of jurisdiction. -/
def LocalMunicipalWithdrawalBarAppliesToAssertedJurisdiction (jurisdictionAffirmedUnder678Point0Point2Point1 : Prop) : Prop :=
  jurisdictionAffirmedUnder678Point0Point2Point1

/-- C-27.1, s. 678.0.3: Asserting regional county acquires municipal powers except imposition of taxes. -/
def RegionalCountyAssertedJurisdictionTaxingPowerExcluded (jurisdictionExercisedUnderCoveredAssertion : Prop) : Prop :=
  jurisdictionExercisedUnderCoveredAssertion

/-- C-27.1, s. 678.0.4: Article 678.0.3 ceases to apply from sending qualifying resolution by registered mail. -/
def RegionalCountyAssertedJurisdictionSubstitutionCeases (qualifyingLocalResolutionAfterExercise sentByRegisteredMailToRegionalCounty : Prop) : Prop :=
  qualifyingLocalResolutionAfterExercise ∧ sentByRegisteredMailToRegionalCounty

/-- C-27.1, s. 678.1: Nonassenting municipality excluded from costs and later deliberation and voting. -/
def RegionalCountyTwinningCostsAndLaterVoteExclusionApplies (municipalRepresentativesFailedRequiredFavourableVote councilAuthorizedTwinningAgreement : Prop) : Prop :=
  municipalRepresentativesFailedRequiredFavourableVote ∧ councilAuthorizedTwinningAgreement

/-- C-27.1, s. 678.2: Agreement for regional county management of designated land with Hydro-Québec. -/
def RegionalCountyHydroQuebecLandManagementAgreementAvailable (agreementWithHydroQuebec designatesLandForRegionalCountyManagement : Prop) : Prop :=
  agreementWithHydroQuebec ∧ designatesLandForRegionalCountyManagement

/-- C-27.1, s. 681.1: Positive eligibility and two exclusions for supralocal equipment designation. -/
def RegionalCountySupralocalEquipmentDesignationPartialGate (equipmentQualifiesForSupralocalDesignation previouslyDesignatedMetropolitan activeCommissionActOrder : Prop) : Prop :=
  equipmentQualifiesForSupralocalDesignation ∧ ¬ previouslyDesignatedMetropolitan ∧ ¬ activeCommissionActOrder

/-- C-27.1, s. 681.2: Territorial constraints on regional county financing of local housing payments. -/
def RegionalCountyHousingFinanceMontrealTerritorialGate (regionalCountyEntirelyInMontrealCommunity regionalCountyPartlyInMontrealCommunity localMunicipalityOutsideMontrealCommunity : Prop) : Prop :=
  ¬ regionalCountyEntirelyInMontrealCommunity ∧ (regionalCountyPartlyInMontrealCommunity → localMunicipalityOutsideMontrealCommunity)

end QuebecLaw.MunicipalCode.Provisions856To900
