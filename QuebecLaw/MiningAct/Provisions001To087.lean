namespace QuebecLaw.MiningAct.Provisions001To087

/-- Independently verify that the archived provision applies to the facts and date. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Definition of prospecting as territorial search without the relevant real and immovable right. -/
def prospectingDefinition (applicableEdition searchesForMinerals
    lacksRealImmovableMiningRightForTerritory : Prop) : Prop :=
  applicableEdition ∧ (searchesForMinerals ∧ lacksRealImmovableMiningRightForTerritory)

/-- Section 2. Binding effect on Government, departments and State mandatary agencies. -/
def governmentEntityBound (applicableEdition government department stateMandataryAgency : Prop) :
    Prop :=
  applicableEdition ∧ (government ∨ department ∨ stateMandataryAgency)

/-- Section 2.1. Separate government consultation where circumstances warrant. -/
def separateIndigenousConsultationRequired (applicableEdition circumstancesWarrant : Prop) : Prop :=
  applicableEdition ∧ (circumstancesWarrant)

/-- Section 2.2. Community rights and interests in reconciling land uses. -/
def miningReconciliationComplies (applicableEdition
    accountedForIndigenousCommunityRightsAndInterests : Prop) : Prop :=
  applicableEdition ∧ (accountedForIndigenousCommunityRightsAndInterests)

/-- Section 2.3. Prepare, publish and update a sector-specific policy. -/
def miningConsultationPolicyComplies (applicableEdition drawnUp public keptCurrent
    specificToMiningSector : Prop) : Prop :=
  applicableEdition ∧ (drawnUp ∧ public ∧ keptCurrent ∧ specificToMiningSector)

/-- Section 2.4. Reservation or withdrawal by agreement with eligible party. -/
def reservationOrWithdrawalAgreementAvailable (applicableEdition eligibleIndigenousParty
    statutoryReconciliationPurpose boundariesAndConditionsIdentified : Prop) : Prop :=
  applicableEdition ∧ (eligibleIndigenousParty ∧ statutoryReconciliationPurpose ∧
    boundariesAndConditionsIdentified)

/-- Section 3. Default State-domain rights subject to tilth and statutory exceptions. -/
def mineralRightsInStateDomain (applicableEdition notTilth section4Or5Exception : Prop) : Prop :=
  applicableEdition ∧ (notTilth ∧ ¬ section4Or5Exception)

/-- Section 4. May 28, 2024 operation gate, historical land and interest conditions, and gold/silver exception. -/
def historicGrantMineralExceptionApplies (applicableEdition eligibleLandAndHistoricalInterest
    evidenceAndFilingConditionsMet minedOnMay28_2024 excludedGoldOrSilverDeposit : Prop) : Prop :=
  applicableEdition ∧ (eligibleLandAndHistoricalInterest ∧ evidenceAndFilingConditionsMet ∧
    minedOnMay28_2024 ∧ ¬ excludedGoldOrSilverDeposit)

/-- Section 5. Surface owner rights for listed isolated substances and tilth. -/
def ownerMineralRightsSurrendered (applicableEdition grantedOrAlienatedForNonminingPurpose
    listedSubstance isolatedInNaturalState tilth : Prop) : Prop :=
  applicableEdition ∧ (grantedOrAlienatedForNonminingPurpose ∧ ((listedSubstance ∧
    isolatedInNaturalState) ∨ tilth))

/-- Section 6. Domestic use by qualifying State lessee on leased parcel. -/
def stateLandLesseeMayUseMinerals (applicableEdition nonminingStateLease section5Minerals
    onLeasedParcel domesticNeeds : Prop) : Prop :=
  applicableEdition ∧ (nonminingStateLease ∧ section5Minerals ∧ onLeasedParcel ∧ domesticNeeds)

/-- Section 7. Transfer of tailings rights to consenting soil owner on qualifying event. -/
def tailingsRightsPassToSoilOwner (applicableEdition qualifyingExpiryAbandonmentOrRevocation
    depositedWithOwnerConsent : Prop) : Prop :=
  applicableEdition ∧ (qualifyingExpiryAbandonmentOrRevocation ∧ depositedWithOwnerConsent)

/-- Section 8. Four mining-title categories confer immovable real rights. -/
def titleConfersImmovableRealRight (applicableEdition oneOfFourListedMiningTitles : Prop) : Prop :=
  applicableEdition ∧ (oneOfFourListedMiningTitles)

/-- Section 9. Separate rights and compensation exclusion from use or State land transactions. -/
def soilUseDoesNotConferMiningCompensation (applicableEdition useByThirdPerson
    stateLandRightTransferredOrGranted : Prop) : Prop :=
  applicableEdition ∧ (useByThirdPerson ∨ stateLandRightTransferredOrGranted)

/-- Section 11. Public register kept for covered rights. -/
def miningRightsRegisterRequired (applicableEdition coveredGrantedRealImmovableMiningRight : Prop) :
    Prop :=
  applicableEdition ∧ (coveredGrantedRealImmovableMiningRight)

/-- Section 13. Register duties for title lifecycle, listed instruments and promises to purchase. -/
def registrarMustRecord (applicableEdition rightOrListedStatusChange otherInstrumentForListedTitle
    promiseToPurchaseExclusiveExplorationRight : Prop) : Prop :=
  applicableEdition ∧ (rightOrListedStatusChange ∨ otherInstrumentForListedTitle ∨
    promiseToPurchaseExclusiveExplorationRight)

/-- Section 13.1. Record listed ministerial authorizations and qualifying declarations. -/
def registrarMustRecordAuthorizationOrDeclaration (applicableEdition authorizationUnderListedSection
    coveredDiscoveryDeclaration : Prop) : Prop :=
  applicableEdition ∧ (authorizationUnderListedSection ∨ coveredDiscoveryDeclaration)

/-- Section 14. Instrument copy and prescribed fees, with State opposability modeled separately. -/
def coveredInstrumentRegistrationComplies (applicableEdition transferOrOtherCoveredAct
    instrumentCopyPresented prescribedFeePaid : Prop) : Prop :=
  applicableEdition ∧ (transferOrOtherCoveredAct ∧ instrumentCopyPresented ∧ prescribedFeePaid)

/-- Section 16. Fee and interested-person prerequisites for certificate. -/
def mustIssueRegisterCertificate (applicableEdition interestedPerson paidRegulatedFee : Prop) : Prop
    :=
  applicableEdition ∧ (interestedPerson ∧ paidRegulatedFee)

/-- Section 17. Principal objectives and additional future-generation and Québec expertise purposes. -/
def miningActPurposesConsidered (applicableEdition mineralActivitiesAndQuebecProcessing
    sustainableDevelopmentAndCircularEconomy fairShareAndOtherLandUses
    futureGenerationsAndHomegrownExpertise : Prop) : Prop :=
  applicableEdition ∧ (mineralActivitiesAndQuebecProcessing ∧
    sustainableDevelopmentAndCircularEconomy ∧ fairShareAndOtherLandUses ∧
    futureGenerationsAndHomegrownExpertise)

/-- Section 18. Chapter scope for State and qualifying private lands. -/
def chapterAppliesToMinerals (applicableEdition stateLand privateDomainLand mineralsInStateDomain :
    Prop) : Prop :=
  applicableEdition ∧ (stateLand ∨ (privateDomainLand ∧ mineralsInStateDomain))

/-- Section 18.1. Regulatory conditions to apply for and hold rights. -/
def personMayApplyForAndHoldMiningRight (applicableEdition prescribedRegulatoryConditionsMet : Prop)
    : Prop :=
  applicableEdition ∧ (prescribedRegulatoryConditionsMet)

/-- Section 19. General State-land prospecting route. -/
def stateLandProspectingMayProceed (applicableEdition stateLand compliesWithDivision : Prop) : Prop
    :=
  applicableEdition ∧ (stateLand ∧ compliesWithDivision)

/-- Section 26. Access protected for lawful prospecting with identification on request. -/
def accessInterferenceProhibited (applicableEdition lawfulProspecting identifiedIfRequested : Prop)
    : Prop :=
  applicableEdition ∧ (lawfulProspecting ∧ identifiedIfRequested)

/-- Section 27. Title, suspension, withdrawal and qualified reservation bars. -/
def prospectingProhibited (applicableEdition coveredExistingMiningTitle suspensionNotice
    territoryWithdrawn stateReservation statutoryReservationException : Prop) : Prop :=
  applicableEdition ∧ (coveredExistingMiningTitle ∨ suspensionNotice ∨ territoryWithdrawn ∨
    (stateReservation ∧ ¬ statutoryReservationException))

/-- Section 30.1. Work barred on outstanding geological sites classified under section 305.1. -/
def workProhibitedAtClassifiedGeologicalSite (applicableEdition classifiedUnderSection305_1
    explorationOrMiningOperationWork : Prop) : Prop :=
  applicableEdition ∧ (classifiedUnderSection305_1 ∧ explorationOrMiningOperationWork)

/-- Section 33. Prior ministerial authorization for two land categories. -/
def priorMinisterAuthorizationNeededForProspecting (applicableEdition
    indianReserveOrDesignatedMigratoryBirdSanctuary : Prop) : Prop :=
  applicableEdition ∧ (indianReserveOrDesignatedMigratoryBirdSanctuary)

/-- Section 34. Authority to attach conditions or requirements to prospecting authorization. -/
def authorizationConditionsMayBeImposed (applicableEdition ministerialAuthorization : Prop) : Prop
    :=
  applicableEdition ∧ (ministerialAuthorization)

/-- Section 38. General reopening time and additional 30-day restriction for covered applicants. -/
def waitingPeriodBarsDesignation (applicableEdition previousRightEventCovered beforeGeneralOpening
    previouslyInterestedOrUnsuccessfulAppellant actingOnOwnBehalf beforeAdditionalPeriodEnds : Prop)
    : Prop :=
  applicableEdition ∧ (previousRightEventCovered ∧ (beforeGeneralOpening ∨
    (previouslyInterestedOrUnsuccessfulAppellant ∧ actingOnOwnBehalf ∧ beforeAdditionalPeriodEnds)))

/-- Section 39. Duty to designate discovery parcel in favour of the State. -/
def stateDiscoveryMustBeDesignated (applicableEdition oreDiscovered
    departmentEmployeePerformingDuties orPersonActingForState : Prop) : Prop :=
  applicableEdition ∧ (oreDiscovered ∧ (departmentEmployeePerformingDuties ∨
    orPersonActingForState))

/-- Section 40. Current map designation and included legacy rights. -/
def exclusiveExplorationRightClassification (applicableEdition obtainedByCurrentMapDesignation
    legacyStakingOrDesignationBeforeNovember29_2024 : Prop) : Prop :=
  applicableEdition ∧ (obtainedByCurrentMapDesignation ∨
    legacyStakingOrDesignationBeforeNovember29_2024)

/-- Section 41. Registration in favour of State. -/
def stateMayReceiveRegisteredExplorationRight (applicableEdition exclusiveExplorationRight
    inFavourOfState : Prop) : Prop :=
  applicableEdition ∧ (exclusiveExplorationRight ∧ inFavourOfState)

/-- Section 42. Ministerial area/shape and registration, changes effective on specified date. -/
def designationParcelGeometryComplies (applicableEdition ministerDeterminesAreaAndShape
    recordedInPublicRegister changesUseNoticeEffectiveDate : Prop) : Prop :=
  applicableEdition ∧ (ministerDeterminesAreaAndShape ∧ recordedInPublicRegister ∧
    changesUseNoticeEffectiveDate)

/-- Section 42.1. Converted-right refusal of excess area within 60 days. -/
def convertedExcessPortionMayBeRefused (applicableEdition mapRightObtainedByConversion
    excessAreaImposesNewSection231Requirements within60DaysOfCertificate : Prop) : Prop :=
  applicableEdition ∧ (mapRightObtainedByConversion ∧ excessAreaImposesNewSection231Requirements ∧
    within60DaysOfCertificate)

/-- Section 42.2. Extension when land is open after initial inability. -/
def parcelExtensionRequired (applicableEdition previouslyUnableToCoverRegisteredParcel
    newlyIncludedAreaOpen : Prop) : Prop :=
  applicableEdition ∧ (previouslyUnableToCoverRegisteredParcel ∧ newlyIncludedAreaOpen)

/-- Section 42.3. No increase in work cost during term due to extension. -/
def extensionTermWorkCostProtected (applicableEdition section42_2Extension sameTermAsExtension
    proposedIncreaseDueToExtension : Prop) : Prop :=
  applicableEdition ∧ (section42_2Extension ∧ sameTermAsExtension ∧ proposedIncreaseDueToExtension)

/-- Section 42.4. Ministerial jurisdiction over application and necessary surveys. -/
def ministerMayDecideAreaOrOrderNecessarySurvey (applicableEdition concernsSections42_1Or42_2 :
    Prop) : Prop :=
  applicableEdition ∧ (concernsSections42_1Or42_2)

/-- Section 47. Notice filing followed by registration. -/
def exclusiveExplorationRightAcquired (applicableEdition noticeFiled subsequentlyRegistered : Prop)
    : Prop :=
  applicableEdition ∧ (noticeFiled ∧ subsequentlyRegistered)

/-- Section 49. Required form, information and fee. -/
def mapDesignationNoticeAdmissible (applicableEdition usedMinisterForm prescribedInformation
    feeAccompanies : Prop) : Prop :=
  applicableEdition ∧ (usedMinisterForm ∧ prescribedInformation ∧ feeAccompanies)

/-- Section 52. Eight mandatory registrar refusal grounds. -/
def mapDesignationNoticeMustBeRefused (applicableEdition registeredExplorationRight
    competingTitleOrApplication mineralsWithdrawn temporarilySuspended outstandingGeologicalSite
    contravenesDesignationRules applicantIneligible areaAtMostPointOneHectare : Prop) : Prop :=
  applicableEdition ∧ (registeredExplorationRight ∨ competingTitleOrApplication ∨ mineralsWithdrawn
    ∨ temporarilySuspended ∨ outstandingGeologicalSite ∨ contravenesDesignationRules ∨
    applicantIneligible ∨ areaAtMostPointOneHectare)

/-- Section 52.1. Public-interest and territory-use grounds for ministerial conditions. -/
def ministerMayImposeExplorationConditions (applicableEdition isRightHolder publicInterest
    prioritizesOrReconcilesUsesAndPreservesTerritory : Prop) : Prop :=
  applicableEdition ∧ (isRightHolder ∧ (publicInterest ∨
    prioritizesOrReconcilesUsesAndPreservesTerritory))

/-- Section 53. Referral of other apparent defects or disputes. -/
def registrarMustReferOtherCase (applicableEdition otherThanCasesAlreadySpecified
    apparentNoncompliance dispute : Prop) : Prop :=
  applicableEdition ∧ (otherThanCasesAlreadySpecified ∧ (apparentNoncompliance ∨ dispute))

/-- Section 55. Written, reasoned and timely refusal notice. -/
def refusalDecisionComplies (applicableEdition written givesReasons notifiedToInterestedPerson
    within15Days : Prop) : Prop :=
  applicableEdition ∧ (written ∧ givesReasons ∧ notifiedToInterestedPerson ∧ within15Days)

/-- Section 56. Certificate and public entry after acceptance, with evidence from filing date. -/
def certificateAndRegisterEntryRequired (applicableEdition noticeAccepted : Prop) : Prop :=
  applicableEdition ∧ (noticeAccepted)

/-- Section 58. Ministerial decisions on overlap or noncompliant parcel geometry. -/
def ministerialAreaDecisionAvailable (applicableEdition parcelsOverlap geometryDoesNotMeetRules :
    Prop) : Prop :=
  applicableEdition ∧ (parcelsOverlap ∨ geometryDoesNotMeetRules)

/-- Section 58.1. Jurisdiction over conversions, amalgamations and replacements. -/
def ministerialConversionDecisionAvailable (applicableEdition stakedToMapConversion
    amalgamationOrReplacementOfMappedRights : Prop) : Prop :=
  applicableEdition ∧ (stakedToMapConversion ∨ amalgamationOrReplacementOfMappedRights)

/-- Section 59. Survey continuity and terminating events. -/
def surveyRemainsOperative (applicableEdition statutorySurvey abandonedRevokedExpiredOrAreaAltered :
    Prop) : Prop :=
  applicableEdition ∧ (statutorySurvey ∧ ¬ abandonedRevokedExpiredOrAreaAltered)

/-- Section 59.1. Third-party effect of qualifying statement and agreement. -/
def conversionMaterialOpposableToThirdParties (applicableEdition section59Paragraph3Statement
    signedStakedRightHolderConversionAgreement : Prop) : Prop :=
  applicableEdition ∧ (section59Paragraph3Statement ∨ signedStakedRightHolderConversionAgreement)

/-- Section 60.1. Ministerial mapping, updates and public modification log. -/
def territorialBoundaryRecordComplies (applicableEdition ministerDeterminesAndRegisters
    boundariesUpdatedAsRequired changesLogged : Prop) : Prop :=
  applicableEdition ∧ (ministerDeterminesAndRegisters ∧ boundariesUpdatedAsRequired ∧ changesLogged)

/-- Section 61. Four renewal conditions, and ordinary term lengths modeled separately. -/
def renewalEntitlement (applicableEdition beforeExpiryOnMinisterFormAndPrescribedInformation
    prescribedFeePaid pastTermComplianceIncludingWorkAndReporting otherRegulatedRequirements : Prop)
    : Prop :=
  applicableEdition ∧ (beforeExpiryOnMinisterFormAndPrescribedInformation ∧ prescribedFeePaid ∧
    pastTermComplianceIncludingWorkAndReporting ∧ otherRegulatedRequirements)

/-- Section 63. Three alternative suspension grounds. -/
def explorationTermSuspensionAvailable (applicableEdition ministerialConditionsMet
    rightValidityContested preventedFromRequiredWork miningLeaseApplicationCoversLand : Prop) : Prop
    :=
  applicableEdition ∧ (ministerialConditionsMet ∧ (rightValidityContested ∨
    preventedFromRequiredWork ∨ miningLeaseApplicationCoversLand))

/-- Section 64. Exclusive right subject to mineral and surface-lease exclusions. -/
def exclusiveExplorationApplies (applicableEdition holdsRight coveredParcel
    excludedSubstanceOrOverlappingLease : Prop) : Prop :=
  applicableEdition ∧ (holdsRight ∧ coveredParcel ∧ ¬ excludedSubstanceOrOverlappingLease)

/-- Section 65. Access/work right subject to section 235 on covered land; notice windows separately modeled. -/
def restrictedParcelAccessComplies (applicableEdition holdsRight coveredParcel
    nonminingStateGrantAlienationOrLeaseOrExclusiveSurfaceLease section235Complies : Prop) : Prop :=
  applicableEdition ∧ (holdsRight ∧ coveredParcel ∧
    (nonminingStateGrantAlienationOrLeaseOrExclusiveSurfaceLease → section235Complies))

/-- Section 65.1. Annual planning, filing, consultation and publication of applicable information. -/
def annualExplorationWorkPlanningComplies (applicableEdition ministerialForm
    transmittedToMinisterAndCoveredRepresentatives timelyBeforeStartAndEachContinuingYear
    previousWorkSummaryIfApplicable meetingHeldWhenRequested publicationAndApplicableMeetingSummary
    : Prop) : Prop :=
  applicableEdition ∧ (ministerialForm ∧ transmittedToMinisterAndCoveredRepresentatives ∧
    timelyBeforeStartAndEachContinuingYear ∧ previousWorkSummaryIfApplicable ∧
    meetingHeldWhenRequested ∧ publicationAndApplicableMeetingSummary)

/-- Section 66. Prior authorization and order-based exception. -/
def constructionNeedsMinisterialAuthorization (applicableEdition rightHolder onStateLand
    onExplorationParcel constructionDefinedByMinisterialOrder : Prop) : Prop :=
  applicableEdition ∧ (rightHolder ∧ onStateLand ∧ ¬ (onExplorationParcel ∧
    constructionDefinedByMinisterialOrder))

/-- Section 67. Reservation and exclusion at statutory watercourse and strip thresholds. -/
def waterpowerReservationApplies (applicableEdition watercourseMeetsNaturalForceThreshold
    watercourseOrCoveredSideStrip : Prop) : Prop :=
  applicableEdition ∧ (watercourseMeetsNaturalForceThreshold ∧ watercourseOrCoveredSideStrip)

/-- Section 68. State-domain sand or gravel use subject to third-party exclusive lease. -/
def stateSandOrGravelUseAllowed (applicableEdition explorationRightHolder forMiningActivities
    stateDomainSandOrGravel thirdPartyExclusiveSurfaceLease : Prop) : Prop :=
  applicableEdition ∧ (explorationRightHolder ∧ forMiningActivities ∧ stateDomainSandOrGravel ∧ ¬
    thirdPartyExclusiveSurfaceLease)


/-- Section 14. Registration is necessary for the covered act to affect the State. -/
def unregisteredActNotOpposableToState (applicableEdition transferOrOtherCoveredAct
    registered : Prop) : Prop :=
  applicableEdition ∧ transferOrOtherCoveredAct ∧ ¬ registered

/-- Section 38. General opening is at 09:00 on day 31 after the applicable event. -/
def generalDesignationOpeningReached (daysAfterEvent minuteOfDay : Nat) : Prop :=
  31 < daysAfterEvent ∨ (daysAfterEvent = 31 ∧ 9 * 60 ≤ minuteOfDay)

/-- Section 61. Ordinary periods, subject to distinct converted and State-right rules. -/
def ordinaryFirstTermYears : Nat := 3

def ordinaryRenewalTermYears : Nat := 2

/-- Section 65. The holder's prospective work notice and the Minister's registration notice
    use distinct triggers and opposite timing bounds. -/
def holderWorkNoticeComplies (applicableEdition noticeOtherwiseRequired recipientsNotified : Prop)
    (daysBeforeWork : Nat) : Prop :=
  (applicableEdition ∧ noticeOtherwiseRequired) → recipientsNotified ∧ 30 ≤ daysBeforeWork

def ministerRegistrationNoticeComplies (applicableEdition rightRegistered recipientsNotified :
    Prop) (daysAfterRegistration : Nat) : Prop :=
  (applicableEdition ∧ rightRegistered) → recipientsNotified ∧ daysAfterRegistration ≤ 60

/-- Section 67. Thresholds for both natural force at qualifying flow and strip width. -/
def meetsWatercourseReservationThreshold (ordinaryFlowForSixMonths : Prop)
    (naturalForceKilowatts : Nat) : Prop :=
  ordinaryFlowForSixMonths ∧ 225 ≤ naturalForceKilowatts

def statutorySideStripWidthMetres : Nat := 20

end QuebecLaw.MiningAct.Provisions001To087
