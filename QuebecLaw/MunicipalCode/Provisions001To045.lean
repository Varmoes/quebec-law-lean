namespace QuebecLaw.MunicipalCode.Provisions001To045


/-- Section 1. Default Code application, charter priority, Cities and Towns Act exception and village exclusion. -/
def municipalCodeProvisionApplies
    (quebecMunicipality inconsistentCharter governedByCitiesAndTownsAct particularProvisionApplicableByLaw excludedNorthernCreeOrNaskapiVillage : Prop) : Prop :=
  quebecMunicipality ∧ ¬ inconsistentCharter ∧ ¬ excludedNorthernCreeOrNaskapiVillage ∧ (governedByCitiesAndTownsAct → particularProvisionApplicableByLaw)

/-- Section 2. Petition and notice for replacement or removal by letters patent. -/
def charterLettersPatentPetitionCompliant
    (localCouncilPetition replaceByCodeOrStrikeUnmatchedCharterProvision gazetteSummaryAtLeastOneMonthBefore matchingLocalNoticeInTime : Prop) : Prop :=
  localCouncilPetition ∧ replaceByCodeOrStrikeUnmatchedCharterProvision ∧ gazetteSummaryAtLeastOneMonthBefore ∧ matchingLocalNoticeInTime

/-- Section 4. Deeming for non-Title XXV regional powers or specified Title XXV functions. -/
def citiesActMunicipalityDeemedCodeLocal
    (citiesActMunicipality withinRegionalCountyMunicipality rcmExercisesNonTitleTwentyFivePower titleTwentyFiveFunctionUnderListedRoute : Prop) : Prop :=
  citiesActMunicipality ∧ withinRegionalCountyMunicipality ∧ (rcmExercisesNonTitleTwentyFivePower ∨ titleTwentyFiveFunctionUnderListedRoute)

/-- Section 6. Municipality may have a seal. -/
def municipalSealMayBeHeld
    (municipality : Prop) : Prop :=
  municipality

/-- Section 6.2. Recipient classes for gratuitous transfer or loan for use of municipal process rights and licences. -/
def municipalProcessRecipientAllowed
    (governmentMinisterOrBody municipality metropolitanCommunity schoolServiceCentreOrSchoolBoard nonprofit : Prop) : Prop :=
  governmentMinisterOrBody ∨ municipality ∨ metropolitanCommunity ∨ schoolServiceCentreOrSchoolBoard ∨ nonprofit

/-- Section 7. General leasing and disposal restrictions with immovable recipient exception. -/
def municipalPropertyTransactionGate
    (mainlyAcquiresOrBuildsToLease gratuitousAlienation statutoryExceptionApplies immovable eligibleSecondParagraphRecipient : Prop) : Prop :=
  (mainlyAcquiresOrBuildsToLease ∨ gratuitousAlienation) → statutoryExceptionApplies ∨ (immovable ∧ eligibleSecondParagraphRecipient)

/-- Section 7.1. Website list trigger, strict $50,000 threshold and distinct sensitive-property information exception. -/
def propertyMustBeListed
    (immovableAlienatedOrLeasedUnderSeven otherwiseAlienated auctionOrPublicTender : Prop) (valueCents : Nat) : Prop :=
  immovableAlienatedOrLeasedUnderSeven ∨ (otherwiseAlienated ∧ ¬ auctionOrPublicTender ∧ 5000000 < valueCents)

/-- Section 9. Permissible assistance form, ministerial permission above 20 percent and conditional voter approval. -/
def suretyAssistanceAuthorizationCompliant
    (expresslyPermitted noFormPrescribedForAssistance ministerAuthorized ministerRequiresVoterApproval votersApproved : Prop) (possibleTotalObligationsCents operatingAppropriationsCents : Nat) : Prop :=
  (expresslyPermitted ∨ noFormPrescribedForAssistance) ∧ (operatingAppropriationsCents < 5 * possibleTotalObligationsCents → ministerAuthorized ∧ (ministerRequiresVoterApproval → votersApproved))

/-- Section 10. Regional county municipality cannot accept until 90 days after notice. -/
def regionalDelegationAcceptanceCompliant
    (delegationAllowedByLaw fromQualifiedGovernmentDelegator councilIntentionResolution notifiedAllLocalMunicipalitiesByRegisteredMail : Prop) (daysAfterNotification : Nat) : Prop :=
  delegationAllowedByLaw ∧ fromQualifiedGovernmentDelegator ∧ councilIntentionResolution ∧ notifiedAllLocalMunicipalitiesByRegisteredMail ∧ 90 ≤ daysAfterNotification

/-- Section 10.1. Withdrawal effective upon registered-mail dispatch unless the power is exclusive to RCMs. -/
def withdrawalFromDelegatedPowerEffective
    (disagreementResolution sentByRegisteredMailToRcm rcmExclusivePower : Prop) : Prop :=
  disagreementResolution ∧ sentByRegisteredMailToRcm ∧ ¬ rcmExclusivePower

/-- Section 10.2. Prior withdrawing municipality rejoins upon registered-mail dispatch, with restored participation and expenses. -/
def rejoiningDelegatedPowerEffective
    (previousWithdrawal rejoiningResolution sentByRegisteredMailToRcm : Prop) : Prop :=
  previousWithdrawal ∧ rejoiningResolution ∧ sentByRegisteredMailToRcm

/-- Section 10.3. Required by-law and copies to nonwithdrawn municipalities. -/
def delegationWithdrawalBylawCompliant
    (administrativeAndFinancialTermsSpecified amountsOnJoiningAndLeavingCovered copiesSentToNonwithdrawnLocalMunicipalities : Prop) : Prop :=
  administrativeAndFinancialTermsSpecified ∧ amountsOnJoiningAndLeavingCovered ∧ copiesSentToNonwithdrawnLocalMunicipalities

/-- Section 10.4. No withdrawal from power exclusively exercisable by RCM. -/
def withdrawalRouteBarred
    (legislativelyExclusiveRcmPower : Prop) : Prop :=
  legislativelyExclusiveRcmPower

/-- Section 10.5. Government agreement transferring specified statutory or regulatory responsibilities. -/
def responsibilityTransferAgreementAllowed
    (agreementWithGovernment responsibilitiesSpecified assignedByLegislationToGovernmentMinisterOrBody : Prop) : Prop :=
  agreementWithGovernment ∧ responsibilitiesSpecified ∧ assignedByLegislationToGovernmentMinisterOrBody

/-- Section 10.7. Municipal or metropolitan partners may join for agreement with Government. -/
def jointResponsibilityAgreementAllowed
    (sectionTenFiveAgreement anotherMunicipalityOrMetropolitanCommunityJoins : Prop) : Prop :=
  sectionTenFiveAgreement ∧ anotherMunicipalityOrMetropolitanCommunityJoins

/-- Section 10.8. Agreement priority over inconsistent Acts and regulations. -/
def responsibilityAgreementPrevails
    (sectionTenFiveAgreement inconsistentGeneralSpecialActOrRegulation : Prop) : Prop :=
  sectionTenFiveAgreement ∧ inconsistentGeneralSpecialActOrRegulation

/-- Section 10.9. Municipal food inspection agreement and RCM overlap exclusion. -/
def municipalFoodInspectionAgreementAllowed
    (agricultureMinister governmentDesignatedMunicipality foodInspectionProvisionsUnderMinister coversTerritoryOfParty : Prop) : Prop :=
  agricultureMinister ∧ governmentDesignatedMunicipality ∧ foodInspectionProvisionsUnderMinister ∧ coversTerritoryOfParty

/-- Section 10.10. Municipal prosecution for covered offences within territory unless agreement changes default. -/
def foodInspectionProsecutionAvailable
    (municipalityPartyToTenNine offenceInOwnTerritory coveredProvision agreementProvidesOtherwise : Prop) : Prop :=
  municipalityPartyToTenNine ∧ offenceInOwnTerritory ∧ coveredProvision ∧ ¬ agreementProvidesOtherwise

/-- Section 14.1. Qualified-voter approval gate with three exceptions. -/
def infrastructureContractVoterApprovalCompliant
    (municipalFinancialCommitment counterpartyBuildsEnlargesOrSubstantiallyModifiesMunicipalInfrastructure constructionContract qualifyingThirdPartyFinancedEnergyEfficiency intermunicipalAgreement loanBylawVotingApproval : Prop) : Prop :=
  municipalFinancialCommitment ∧ counterpartyBuildsEnlargesOrSubstantiallyModifiesMunicipalInfrastructure ∧ ¬ (constructionContract ∨ qualifyingThirdPartyFinancedEnergyEfficiency ∨ intermunicipalAgreement) → loanBylawVotingApproval

/-- Section 14.2. Municipal ownership for land reserve purposes. -/
def municipalLandReserveOwnershipAllowed
    (municipality propertyIsImmovable forLandReserve : Prop) : Prop :=
  municipality ∧ propertyIsImmovable ∧ forLandReserve

/-- Section 14.3. Gratuitous or conditional disposal to adjoining owner, with municipal aid exclusion. -/
def lowValueParcelAlienationAllowed
    (parcelOfLittleValue recipientOwnsContiguousImmovable : Prop) : Prop :=
  parcelOfLittleValue ∧ recipientOwnsContiguousImmovable

/-- Section 14.8. Municipality may make an agreement of intermunicipal kind with covered band council. -/
def intermunicipalTypeBandAgreementAllowed
    (coveredBandCouncil agreementLawAllowsBetweenMunicipalities municipalRulesMet : Prop) : Prop :=
  coveredBandCouncil ∧ agreementLawAllowsBetweenMunicipalities ∧ municipalRulesMet

/-- Section 14.8.1. Approved reserve agreement, priority and possible effective date set by order. -/
def municipalReserveAgreementEffective
    (indianActBandCouncil reserveWithinMunicipality bandCouncilHasAuthority governsExerciseOfMunicipalPowers governmentApproved : Prop) : Prop :=
  indianActBandCouncil ∧ reserveWithinMunicipality ∧ bandCouncilHasAuthority ∧ governsExerciseOfMunicipalPowers ∧ governmentApproved

/-- Section 14.10. Extra-Québec municipal supply or expertise agreement and external implementation. -/
def externalMunicipalSupplyAgreementAllowed
    (eligiblePersonOrNonQuebecGovernmentCounterpart municipalJurisdiction commercialUseOutsideQuebec compliesWithExternalRelationsAndExecutiveCouncilActs : Prop) : Prop :=
  eligiblePersonOrNonQuebecGovernmentCounterpart ∧ municipalJurisdiction ∧ commercialUseOutsideQuebec ∧ compliesWithExternalRelationsAndExecutiveCouncilActs

/-- Section 14.11. Recognizes qualifying natural resources and State land agreements. -/
def stateResourceAgreementAllowed
    (agreementUnderM252OrT81AuthorizedDivision : Prop) : Prop :=
  agreementUnderM252OrT81AuthorizedDivision

/-- Article 7. A childcare enterprise qualifies under the specified purpose limitation. -/
def propertyRecipientWithinArticleSeven (publicBody nonprofit qualifyingChildcareOrDaycare
    setupAtImmovable : Prop) : Prop :=
  publicBody ∨ nonprofit ∨ (qualifyingChildcareOrDaycare ∧ setupAtImmovable)

/-- Article 7.1. Protection exception relates to identifying detail, not listing. -/
def propertyPublicationCompliant (publishedOnAuthorizedWebsite showsAllListedProperties
    allNonprotectedEntriesIncludeDescriptionPriceAndIdentity : Prop) (updatesPerYear : Nat) :
    Prop :=
  publishedOnAuthorizedWebsite ∧ showsAllListedProperties ∧
    allNonprotectedEntriesIncludeDescriptionPriceAndIdentity ∧ 2 ≤ updatesPerYear

/-- Articles 10.1 and 10.2. Representation and contribution apply while subject to the power. -/
def delegatedPowerParticipationAndContributionApply (currentlySubjectToDelegatedPower : Prop) :
    Prop :=
  currentlySubjectToDelegatedPower

/-- Article 10.9. Equal food-inspection coverage in a local municipality removes it
from the regional agreement's territorial reach. -/
def localAreaSubtractedFromRegionalFoodAgreement (regionalAgreementInEffect
    localMunicipalityPartyToSameOrConcurrentAgreement overlappingProvisions :
    Prop) : Prop :=
  regionalAgreementInEffect ∧ localMunicipalityPartyToSameOrConcurrentAgreement ∧ overlappingProvisions

/-- Article 14.8.1. The approving order sets the effective date, which may be retroactive. -/
def approvedReserveAgreementEffectiveOn (governmentApproved : Prop)
    (dateSpecifiedInOrder effectiveDate : Nat) : Prop :=
  governmentApproved ∧ effectiveDate = dateSpecifiedInOrder

end QuebecLaw.MunicipalCode.Provisions001To045
