namespace QuebecLaw.RemStatute.Provisions001To046


/-- Section 1. Shared transportation project includes publicly announced REM and statutory Bridge-Bonaventure addition. -/
def remProjectStatutoryScope
    (sharedInfrastructureUnderTransportAct publiclyAnnouncedREM bridgeBonaventureStation : Prop) : Prop :=
  sharedInfrastructureUnderTransportAct ∧ (publiclyAnnouncedREM ∨ bridgeBonaventureStation)

/-- Section 2. Fund includes Caisse and designated subsidiary class. -/
def fundDefinition
    (caisse subsidiaryUnderTransport88_15 : Prop) : Prop :=
  caisse ∨ subsidiaryUnderTransport88_15

/-- Section 3. Single general and special partners must each be covered subsidiaries and purpose REM construction or operation, for State mandatary status. -/
def exclusiveFundPartnershipGate
    (generalPartnerIsCoveredSubsidiary specialPartnerIsCoveredSubsidiary carriesOnRemConstructionOrOperation : Prop) (generalPartners specialPartners : Nat) : Prop :=
  generalPartners = 1 ∧ specialPartners = 1 ∧ generalPartnerIsCoveredSubsidiary ∧ specialPartnerIsCoveredSubsidiary ∧ carriesOnRemConstructionOrOperation

/-- Section 4. Exclusive Fund-controlled partnership may join qualifying agreement if Fund is also party at formation. -/
def exclusivePartnershipCanJoinAgreement
    (exclusiveAtAgreementDate fundAlsoParty agreementUnderTransport88_10 : Prop) : Prop :=
  exclusiveAtAgreementDate ∧ fundAlsoParty ∧ agreementUnderTransport88_10

/-- Section 5. REM statute takes precedence in a conflict. -/
def remStatutoryPrecedence
    (remStatuteApplies conflictingProvisionOfAnotherAct : Prop) : Prop :=
  remStatuteApplies ∧ conflictingProvisionOfAnotherAct

/-- Section 6. Minister may acquire qualifying property for project on ministerially determined conditions. -/
def ministerAcquisitionConditionsGate
    (remProject coveredM28Acquisition byAgreementOrExpropriation ministerDeterminedConditions : Prop) : Prop :=
  remProject ∧ coveredM28Acquisition ∧ byAgreementOrExpropriation ∧ ministerDeterminedConditions

/-- Section 7. Fund alone acquires required property held by listed federal owner or undertaking. -/
def fundExclusiveFederalAcquisition
    (requiredForProject federalGovernmentOrOrgan federalUndertaking : Prop) : Prop :=
  requiredForProject ∧ (federalGovernmentOrOrgan ∨ federalUndertaking)

/-- Section 8. No E-25 §4 first-paragraph Government authorization for qualifying expropriation. -/
def governmentExpropriationAuthorizationNotRequired
    (ministerDecisionUnderM28_11_1 forRemProject : Prop) : Prop :=
  ministerDecisionUnderM28_11_1 ∧ forRemProject

/-- Section 11. Acquisition may precede Transport Act agreement or Bridge-Bonaventure amendment. -/
def earlyMinisterAcquisitionPermitted
    (requiredRemProperty byAgreementOrExpropriation beforeAgreementOrStationAmendment : Prop) : Prop :=
  requiredRemProperty ∧ byAgreementOrExpropriation ∧ beforeAgreementOrStationAmendment

/-- Section 12. A-19.1 section 152 period reduced to 60 days and section 155 period to 45 for covered Fund project. -/
def remLandUseShortenedPeriod
    (forSection152 : Bool) (days : Nat) : Prop :=
  days = if forSection152 then 60 else 45

/-- Section 13. Fund must provide grade separation where crossing remains, subject to qualifying road modification. -/
def fundGradeSeparationDuty
    (guidewayIntersectsPublicRoad alternativeRoadModificationAvoidsInterference : Prop) : Prop :=
  guidewayIntersectsPublicRoad ∧ ¬ alternativeRoadModificationAvoidsInterference

/-- Section 14. Permissible agreement subjects for REM road impact. -/
def municipalRoadAgreementSubject
    (remProject temporaryOccupation qualifyingModification relatedReconfiguration : Prop) : Prop :=
  remProject ∧ (temporaryOccupation ∨ qualifyingModification ∨ relatedReconfiguration)

/-- Section 15. Covered agreement concerns all Montréal agglomeration related municipalities. -/
def montrealAgglomerationCollectiveAgreement
    (localMunicipalityInMontrealAgglomeration agreementUnder14 : Prop) : Prop :=
  localMunicipalityInMontrealAgglomeration ∧ agreementUnder14

/-- Section 16. Required municipal notice contents including disclosure where applicable. Separate 30-day follow-up deadline. -/
def requiredNoticeContents
    (identifiesRoads durationAndProjectedChanges hazardousDisclosureRequired requiredListIncluded : Prop) : Prop :=
  identifiesRoads ∧ durationAndProjectedChanges ∧ (hazardousDisclosureRequired → requiredListIncluded)

/-- Section 17. Designated documents posted as soon as sent to municipality and updated upon amendment. -/
def publicDocumentPostingDuty
    (coveredSection16Document sentToMunicipality : Prop) : Prop :=
  coveredSection16Document ∧ sentToMunicipality

/-- Section 18. Municipality forwards held road plans and records to Fund within 30 days of receipt. -/
def municipalRoadRecordsReplyTimely
    (sendsHeldPlansAndRecords : Prop) (daysAfterReceipt : Nat) : Prop :=
  sendsHeldPlansAndRecords ∧ daysAfterReceipt ≤ 30

/-- Section 19. Default right to occupy/work after 60 days without agreement or consideration, with plans observed. -/
def defaultRoadOccupationTiming
    (noAgreement worksConformToTransmittedPlans noDifferentNegotiationDeadline : Prop) (elapsedDays : Nat) : Prop :=
  noAgreement ∧ worksConformToTransmittedPlans ∧ noDifferentNegotiationDeadline ∧ 60 ≤ elapsedDays

/-- Section 20. Qualified work triggers vesting of affected road land in Fund on commencement. -/
def roadPropertyVestsInFundAtStart
    (noAgreement coveredRemWorkOnPublicRoad workCommences : Prop) : Prop :=
  noAgreement ∧ coveredRemWorkOnPublicRoad ∧ workCommences

/-- Section 21. Continued public utility appropriation wherever held. -/
def transferredPublicRoadRemainsPublicUtility
    (fundAcquiredUnder20Part1 remainsPublicRoadAfterCompletion : Prop) : Prop :=
  fundAcquiredUnder20Part1 ∧ remainsPublicRoadAfterCompletion

/-- Section 22. Transfers automatically without formality or reciprocal consideration. -/
def roadTransferByOperationOfLaw
    (section20Transfer : Prop) : Prop :=
  section20Transfer

/-- Section 23. Road modification or reconfiguration preserves overall connected network functionality and integration. -/
def roadNetworkContinuityGate
    (maintainsConnectedAndBorderingNetworkFunction designedAndMadeForIntegration : Prop) : Prop :=
  maintainsConnectedAndBorderingNetworkFunction ∧ designedAndMadeForIntegration

/-- Section 24. Reasonable inspection window of at least 15 days unless mutually altered. -/
def municipalInspectionWindow
    (reasonableTime agreedDifferentTimeLimit : Prop) (daysFromCompletion : Nat) : Prop :=
  agreedDifferentTimeLimit ∨ (reasonableTime ∧ 15 ≤ daysFromCompletion)

/-- Section 25. Certified document set sent within six months after completed road work. -/
def completedRoadDocumentTransmission
    (certifiedCopiesOfRequiredSet : Prop) (elapsedMonths : Nat) : Prop :=
  certifiedCopiesOfRequiredSet ∧ elapsedMonths ≤ 6

/-- Section 26. Fund indemnifies qualifying repair costs, subject to possible release where municipality impedes subrogation. -/
def municipalRepairIndemnityGate
    (coveredTransferredWarranty localPropertyOrManagement eligibleRepairCost : Prop) : Prop :=
  coveredTransferredWarranty ∧ localPropertyOrManagement ∧ eligibleRepairCost

/-- Section 27. Fund must take up qualifying municipal defence unless already subrogated. -/
def fundDefenceDutyGate
    (coveredWarrantyApplication eligibleMunicipalPropertyOrManagement fundAlreadySubrogated : Prop) : Prop :=
  coveredWarrantyApplication ∧ eligibleMunicipalPropertyOrManagement ∧ ¬ fundAlreadySubrogated

/-- Section 28. Party aware of covered event must inform counterpart promptly. -/
def reciprocalNotificationDuty
    (awarePotential26Or27Event counterpartNotAlreadyNotified : Prop) : Prop :=
  awarePotential26Or27Event ∧ counterpartNotAlreadyNotified

/-- Section 29. Covered disputes go to arbitration, with CCP procedure unless another arbitration procedure agreed. -/
def remWorkArbitrationRequired
    (disputeOnRemWork qualifyingFundMunicipalityOrContractorParties : Prop) : Prop :=
  disputeOnRemWork ∧ qualifyingFundMunicipalityOrContractorParties

/-- Section 30. Prescription runs from completion for municipal rights related to covered road work. -/
def municipalPrescriptionStart
    (municipalClaimForFundPublicRoadWork : Prop) (completionDate startDate : Nat) : Prop :=
  municipalClaimForFundPublicRoadWork ∧ startDate = completionDate

/-- Section 31. Municipal network or qualifying works retain municipal title after completion despite section 20. -/
def municipalNetworkRetainsOwnership
    (coveredNetworkOrWorks municipalProperty workCompleted : Prop) : Prop :=
  coveredNetworkOrWorks ∧ municipalProperty ∧ workCompleted

/-- Section 32. Chapter does not authorize Fund alteration of nonmunicipal utility equipment without consent. -/
def nonMunicipalPublicUtilityConsentGate
    (nonMunicipalPublicUtilityEquipment alteration consentObtained : Prop) : Prop :=
  (nonMunicipalPublicUtilityEquipment ∧ alteration) → consentObtained

/-- Section 33. Fund may delegate chapter functions to qualifying partnership; section 20 ownership stays with Fund. -/
def exclusiveFundPartnershipDelegation
    (exclusiveFundPartnership delegatedChapterFunctions : Prop) : Prop :=
  exclusiveFundPartnership ∧ delegatedChapterFunctions

/-- Section 34. Qualifying servitude arises without indemnity on ministerial/Fund agreement. -/
def ministerialRoadServitudeGate
    (coveredRoadOrImmovable ministerAndFundAgreement identifiesTerms remSite : Prop) : Prop :=
  coveredRoadOrImmovable ∧ ministerAndFundAgreement ∧ identifiesTerms ∧ remSite

/-- Section 35. Minister may obtain no-access servitude for Fund, including over road not owned by Fund. -/
def noAccessServitudeAcquisitionGate
    (ministerAcquiresForFund publicRoadModifiedOrReconfiguredUnderIII accessProhibitedOrLimited agreementOrExpropriation : Prop) : Prop :=
  ministerAcquiresForFund ∧ publicRoadModifiedOrReconfiguredUnderIII ∧ accessProhibitedOrLimited ∧ agreementOrExpropriation

/-- Section 36. Authority promotes REM construction/service while ensuring multimodal integration. -/
def authorityRemPromotionAndIntegrationDuty
    (promotesConstructionAndContinuedService ensuresRegionalServiceIntegration : Prop) : Prop :=
  promotesConstructionAndContinuedService ∧ ensuresRegionalServiceIntegration

/-- Section 37. Fund promptly sends certified REM agreement to Authority. -/
def fundSendsAgreementCopy
    (agreementUnder88_10 certifiedCopy sentToAuthorityWithoutDelay : Prop) : Prop :=
  agreementUnder88_10 ∧ certifiedCopy ∧ sentToAuthorityWithoutDelay

/-- Section 38. Additional contribution maximum $600 million over up to 50 years; separate period-payment cap. -/
def additionalAuthorityContributionCaps
    (totalOtherSums periodYears : Nat) : Prop :=
  totalOtherSums ≤ 600000000 ∧ periodYears ≤ 50

/-- Section 39. REM service remuneration agreement under constraints of governing Transport Act agreement. -/
def sharedServiceCompensationAgreementGate
    (operatorAndAuthority inJurisdiction withinTransportAgreementTerms notMoreOnerous : Prop) : Prop :=
  operatorAndAuthority ∧ inJurisdiction ∧ withinTransportAgreementTerms ∧ notMoreOnerous

/-- Section 40. Either agreement is deemed under A-33.3 section 8 third paragraph subparagraph 3. -/
def agreementDeemedUnderA33_3
    (agreementUnder38 agreementUnder39 : Prop) : Prop :=
  agreementUnder38 ∨ agreementUnder39

/-- Section 41. Exclusive rights over construction/operation subject to specified agreement. -/
def exclusiveRemJurisdictionGate
    (fundOrExclusivePartnershipOrOperator concernsConstructionOrOperation section39AgreementProvidesOtherwise : Prop) : Prop :=
  fundOrExclusivePartnershipOrOperator ∧ concernsConstructionOrOperation ∧ ¬ section39AgreementProvidesOtherwise

/-- Section 42. Authority tariff may include REM services only under an enabling agreement. -/
def remTariffInclusionGate
    (agreementUnder88_10Allows section39AgreementAllows : Prop) : Prop :=
  agreementUnder88_10Allows ∨ section39AgreementAllows

/-- Section 43. Identified coordination zone must lie within a 1 km station radius. -/
def remStationZoneDistanceGate
    (coordinationZoneUnder97_1 : Prop) (distanceMetres : Nat) : Prop :=
  coordinationZoneUnder97_1 ∧ distanceMetres ≤ 1000

/-- Section 44. Qualifying transit authority proposes integration plan on request. -/
def newTransitPlanProposalDuty
    (coveredTransitAuthority authorityRequests : Prop) : Prop :=
  coveredTransitAuthority ∧ authorityRequests

/-- Section 45. Chapters VII and VIII powers extend to REM unless agreement provides otherwise. -/
def remAuthorityEnforcementPowersGate
    (powerUnderA33_3ChapterVIIOrVIII agreementProvidesOtherwise : Prop) : Prop :=
  powerUnderA33_3ChapterVIIOrVIII ∧ ¬ agreementProvidesOtherwise

/-- Section 46. D-15.1 excluded for completed qualifying transfer except transfers removing property from REM. Separate dual ownership/voting test. -/
def transferDutyException
    (completedTransfer partOfRem excludesImmovableFromRem fundTransferee limitedPartnershipMeetsOwnershipTests : Prop) : Prop :=
  completedTransfer ∧ partOfRem ∧ ¬ excludesImmovableFromRem ∧ (fundTransferee ∨ limitedPartnershipMeetsOwnershipTests)

/-- Section 16. The Fund must provide the required follow-up documents within
    thirty days of municipal receipt of notice. -/
def supportingDocumentsTimely (daysSinceReceipt : Nat) : Prop :=
  daysSinceReceipt ≤ 30

/-- Section 38. A periodic payment under paragraph 2 cannot exceed proceeds
    from REM dues collected for the same interval. -/
def periodicContributionUnderDuesCap (payment periodDuesProceeds : Nat) : Prop :=
  payment ≤ periodDuesProceeds

/-- Section 46. Qualified public holdings of the partnership stock and voting rights
    in its corporate general partner must each reach ten percent. -/
def limitedPartnershipOwnershipThresholds (generalPartnerIsCorporation : Prop)
    (stockBasisPoints votingRightsBasisPoints : Nat) : Prop :=
  generalPartnerIsCorporation ∧ 1000 ≤ stockBasisPoints ∧ 1000 ≤ votingRightsBasisPoints

end QuebecLaw.RemStatute.Provisions001To046
