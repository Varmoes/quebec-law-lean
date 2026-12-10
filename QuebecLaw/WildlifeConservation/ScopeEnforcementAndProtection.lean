namespace QuebecLaw.WildlifeConservation.ScopeEnforcementAndProtection

/-- Section 1. Core animal definition, including captivity-independent classification. -/
def wildlifeAnimal
    (listedVertebrate wildPropagatingGroup selectivelyBredLine readilyDistinguishableFromWild : Prop) : Prop :=
  listedVertebrate ∧ wildPropagatingGroup ∧ (¬ selectivelyBredLine ∨ ¬ readilyDistinguishableFromWild)

/-- Section 1.1. Protected and listed species extension, with species deeming separately. -/
def invertebrateAnimalExtension
    (invertebrate excludingAquaticMolluscAndCrustacean threatenedVulnerableOrListedSpecies : Prop) : Prop :=
  invertebrate ∧ excludingAquaticMolluscAndCrustacean ∧ threatenedVulnerableOrListedSpecies

/-- Section 1.2. Domicile and 183 days in prior year or prescribed alternative. -/
def resident
    (days : Nat) (domiciledInQuebec prescribedConditions : Prop) : Prop :=
   (domiciledInQuebec ∧ 183 ≤ days) ∨ prescribedConditions

/-- Section 1.3. Right to lawful activity without statutory precedence over other territorial uses. -/
def lawfulActivityRight
    (huntingFishingOrTrappingInAccordanceWithLaw : Prop) : Prop :=
  huntingFishingOrTrappingInAccordanceWithLaw

/-- Section 1.4. No knowing hindrance of lawful activity or preparation. -/
def knowingHindranceProhibited
    (knowing hindrance lawfulActivityOrPreparation : Prop) : Prop :=
  knowing ∧ hindrance ∧ lawfulActivityOrPreparation

/-- Section 3. Public Service Act appointment to enforce Act. -/
def wildlifeEnforcementAppointment
    (appointedUnderPublicServiceAct enforcementRole : Prop) : Prop :=
  appointedUnderPublicServiceAct ∧ enforcementRole

/-- Section 5. Special enforcement duties for listed instruments and designated provisions. -/
def officerSpecialEnforcementDuty
    (officerOrImmediateSuperior coveredProvision : Prop) : Prop :=
  officerOrImmediateSuperior ∧ coveredProvision

/-- Section 6. Peace-officer status when performing §5 duties. -/
def wildlifePeaceOfficer
    (officerOrImmediateSuperior exercisingSectionFiveDuties : Prop) : Prop :=
  officerOrImmediateSuperior ∧ exercisingSectionFiveDuties

/-- Section 7. Ex officio officers, including qualifying adjacent jurisdiction officers under orders. -/
def exOfficioWildlifeOfficer
    (sureteMember rcmpMember immediateSuperior adjacentJurisdictionWildlifeEnforcer principalFunction actingUnderSectionThreeOfficerOrders : Prop) : Prop :=
  sureteMember ∨ rcmpMember ∨ immediateSuperior ∨ (adjacentJurisdictionWildlifeEnforcer ∧ principalFunction ∧ actingUnderSectionThreeOfficerOrders)

/-- Section 8. Minister sets role, area, scope and considers qualification factors. -/
def assistantOrWardenAppointmentCompliant
    (ministerAppoints considersRelevantTraining knowledgeInterestAndSupervision specifiesEnforcementProvisions specifiesPlace : Prop) : Prop :=
  ministerAppoints ∧ considersRelevantTraining ∧ knowledgeInterestAndSupervision ∧ specifiesEnforcementProvisions ∧ specifiesPlace

/-- Section 8.1. Official identification and applicable capacity evidence upon request. -/
def identificationCompliant
    (coveredOfficialInFunctions requested identifies certificateApplicable showsMinisterialCertificateOrAuthorization : Prop) : Prop :=
   (coveredOfficialInFunctions ∧ requested) → (identifies ∧ (certificateApplicable → showsMinisterialCertificateOrAuthorization))

/-- Section 11. Government can authorize Minister to expropriate necessary immovable or right. -/
def expropriationAuthorizationAvailable
    (immovableOrRealRight necessaryForWildlifeConservationManagementOrHabitat : Prop) : Prop :=
  immovableOrRealRight ∧ necessaryForWildlifeConservationManagementOrHabitat

/-- Section 11.1. Voluntary acquisition for wildlife or habitat after lands minister consultation. -/
def voluntaryPropertyAcquisitionAvailable
    (agreementGiftLegacyOrGrant immovableOrImmovableRealRight necessaryForWildlifeOrHabitat consultationsComplete : Prop) : Prop :=
  agreementGiftLegacyOrGrant ∧ immovableOrImmovableRealRight ∧ necessaryForWildlifeOrHabitat ∧ consultationsComplete

/-- Section 12. Bars knowing false information. Separate abusive conduct route below. -/
def falseInformationProhibited
    (knowinglyFalse givenToCoveredRecipientInFunctions : Prop) : Prop :=
  knowinglyFalse ∧ givenToCoveredRecipientInFunctions

/-- Section 13. Private-land entry/passage authority in exercise of role. -/
def privateLandPassageAuthorized
    (officerAssistantOrWarden exercisingFunctions : Prop) : Prop :=
  officerAssistantOrWarden ∧ exercisingFunctions

/-- Section 13.1. Legal threshold for non-dwelling inspection and separate narrow dwelling gate. -/
def statutoryInspectionGate
    (officerOrAssistant reasonableTime nonDwellingWithinCoveredClass reasonToBelieveCoveredThingOrRecordPresent : Prop) : Prop :=
  officerOrAssistant ∧ reasonableTime ∧ nonDwellingWithinCoveredClass ∧ reasonToBelieveCoveredThingOrRecordPresent

/-- Section 13.1.0.1. Statutory information demand with required service and reasonable deadline. -/
def writtenInformationDemandAuthorized
    (officerOrAssistant requestByRegisteredMailOrPersonalService relevantToActOrRegulations reasonableTimeSpecified : Prop) : Prop :=
  officerOrAssistant ∧ requestByRegisteredMailOrPersonalService ∧ relevantToActOrRegulations ∧ reasonableTimeSpecified

/-- Section 13.1.1. Registration notice obligation and fourteen-day offence gate. -/
def registrationNoticeNoncompliance
    (validNoticeReceived periodOfFourteenDaysExpired appliedForRegistration providedProofToOfficer : Prop) : Prop :=
  validNoticeReceived ∧ periodOfFourteenDaysExpired ∧ ¬ (appliedForRegistration ∧ providedProofToOfficer)

/-- Section 13.2. Warden may demand covered documents other than hunting or trapping licence. -/
def wardenDocumentDemandAllowed
    (areaWarden requiredUnderAssignedLegislation huntingOrTrappingLicence : Prop) : Prop :=
  areaWarden ∧ requiredUnderAssignedLegislation ∧ ¬ huntingOrTrappingLicence

/-- Section 14. Legal gate for entry to identify a person. -/
def identificationEntryAuthorized
    (officer unorganizedTerritory notPermanentResidence reasonableGroundsOfAssignedOffence : Prop) : Prop :=
  officer ∧ unorganizedTerritory ∧ notPermanentResidence ∧ reasonableGroundsOfAssignedOffence

/-- Section 15. Warrant exception tied to statutory danger or loss grounds. -/
def warrantExceptionGate
    (officer unorganizedTerritory dwelling warrantDelayRisksStatutoryHarmOrLoss : Prop) : Prop :=
  officer ∧ unorganizedTerritory ∧ dwelling ∧ warrantDelayRisksStatutoryHarmOrLoss

/-- Section 15.1. Three geographic categories for §§14–15. -/
def unorganizedTerritory
    (outsideLocalMunicipality eeyouIstcheeOutsideQualifyingLocality coteNordOutsideQualifyingLocalMunicipalityAndLocality : Prop) : Prop :=
  outsideLocalMunicipality ∨ eeyouIstcheeOutsideQualifyingLocality ∨ coteNordOutsideQualifyingLocalMunicipalityAndLocality

/-- Section 16. Seizure authority for specified things. Other officer-only routes and assistant transfer modeled separately. -/
def protectedPropertySeizureAuthorized
    (officerOrAssistant eligibleAnimalFishInvertebrateByproductPeltOrPlant reasonToBelieveOffenceConcernsThingOrItWasUsed : Prop) : Prop :=
  officerOrAssistant ∧ eligibleAnimalFishInvertebrateByproductPeltOrPlant ∧ reasonToBelieveOffenceConcernsThingOrItWasUsed

/-- Section 17. Officer promptly reports covered seizure in writing to Minister. -/
def seizureReportRequired
    (seizureByOfficerOrAssistantUnderAssignedLaw : Prop) : Prop :=
  seizureByOfficerOrAssistantUnderAssignedLaw

/-- Section 18. Officer custody default and judicial override, with transfer and custodian protection below. -/
def officerCustodyContinues
    (seizedByOrDeliveredToOfficer disposalConfiscationSaleOrReturn occurredJudicialCustodyOverride : Prop) : Prop :=
  seizedByOrDeliveredToOfficer ∧ ¬ disposalConfiscationSaleOrReturn ∧ ¬ occurredJudicialCustodyOverride

/-- Section 18.0.1. Owner may abandon listed seized thing to State with authorization. -/
def seizedPropertyMayBeAbandonedToState
    (owner qualifyingSeizedProperty officerAuthorized : Prop) : Prop :=
  owner ∧ qualifyingSeizedProperty ∧ officerAuthorized

/-- Section 18.1. Disposal of qualifying seized property plus possible indemnity. -/
def perishableDisposalAllowed
    (officer seizedPerishableOrRapidlyDepreciatingProperty prescribedManner : Prop) : Prop :=
  officer ∧ seizedPerishableOrRapidlyDepreciatingProperty ∧ prescribedManner

/-- Section 18.2. Owner’s preferential return application, clear-day and notice requirements. -/
def ownerReturnApplicationAvailable
    (clearNoticeDays : Nat) (owner liveEligibleSpecimenSeizedWhileWithAnother servedCustodyOfficer applicationToAuthorizedJudge : Prop) : Prop :=
  owner ∧ liveEligibleSpecimenSeizedWhileWithAnother ∧ servedCustodyOfficer ∧ 3 ≤ clearNoticeDays ∧ applicationToAuthorizedJudge

/-- Section 19. Return on request after 120 days without charge, subject to extension. -/
def seizedPropertyReturnRequired
    (daysFromSeizure : Nat) (entitledRequester noChargeWithinPeriod validExtension : Prop) : Prop :=
  120 ≤ daysFromSeizure ∧ entitledRequester ∧ noChargeWithinPeriod ∧ ¬ validExtension

/-- Section 20. Ten days for live specimens and sixty days otherwise when owner unknown. -/
def unknownOwnerConfiscation
    (daysFromSeizure : Nat) (statutorySeizure ownerUnknown liveEligibleSpecimen : Prop) : Prop :=
  statutorySeizure ∧ ownerUnknown ∧ ((liveEligibleSpecimen ∧ 10 ≤ daysFromSeizure) ∨ (¬ liveEligibleSpecimen ∧ 60 ≤ daysFromSeizure))

/-- Section 20.1. Officer must apply for confiscation on offence service. Notice and judicial dispositions modeled below. -/
def liveSeizureConfiscationApplicationRequired
    (statementOfOffenceServed liveEligibleSpecimenStillUnderSeizure : Prop) : Prop :=
  statementOfOffenceServed ∧ liveEligibleSpecimenStillUnderSeizure

/-- Section 20.2. Care expenses, interest, statements, review, reimbursement and default. -/
def seizureCareExpensesChargeable
    (coveredLiveSeizure isSeizedPartyOrOwner proceedingsInstitutedAgainstThatPerson : Prop) : Prop :=
  coveredLiveSeizure ∧ isSeizedPartyOrOwner ∧ proceedingsInstitutedAgainstThatPerson

/-- Section 21. Non-defendant’s ownership claim for seized property. -/
def thirdPartyOwnershipClaimAvailable
    (owner notSection20OneOwner notDefendant duringProceedingsBeforeFinalJudgment rightAlleged titleProved : Prop) : Prop :=
  owner ∧ notSection20OneOwner ∧ notDefendant ∧ duringProceedingsBeforeFinalJudgment ∧ rightAlleged ∧ titleProved

/-- Section 22. Limits use of official identifiers. -/
def insigniaUseProhibited
    (usesOfficialUniformBadgeOrMarkedVehicle officerAssistantOrWarden ministerAuthorized : Prop) : Prop :=
  usesOfficialUniformBadgeOrMarkedVehicle ∧ ¬ (officerAssistantOrWarden ∨ ministerAuthorized)

/-- Section 23. Legal authority for covered official wildlife activities. -/
def officialWildlifeActivityAuthorized
    (coveredOfficial ministerialConditionsWhereApplicable statutoryPurpose : Prop) : Prop :=
  coveredOfficial ∧ ministerialConditionsWhereApplicable ∧ statutoryPurpose

/-- Section 23.1. Mandatory prompt report of specified welfare concerns. -/
def animalWelfareReportRequired
    (veterinarianOrAgrologist reasonableGroundsAbuseMistreatmentOrDistress : Prop) : Prop :=
  veterinarianOrAgrologist ∧ reasonableGroundsAbuseMistreatmentOrDistress

/-- Section 23.2. Good-faith immunity for statutory investigative or control acts/omissions. -/
def investigativeImmunityApplies
    (coveredOfficerOrOtherPerson goodFaith withinInvestigationOrControlFunctions : Prop) : Prop :=
  coveredOfficerOrOtherPerson ∧ goodFaith ∧ withinInvestigationOrControlFunctions

/-- Section 23.3. Good-faith immunity for statutory purposes and terms. -/
def officialPurposeImmunityApplies
    (ministryOfficerOrSection8Person goodFaith withinFunctions ministerialConditionsMet coveredResearchOrConservationPurpose : Prop) : Prop :=
  ministryOfficerOrSection8Person ∧ goodFaith ∧ withinFunctions ∧ ministerialConditionsMet ∧ coveredResearchOrConservationPurpose

/-- Section 24.0.2. Consistent interpretation with Indigenous consultation duty and separate consultation where warranted. -/
def separateConsultationRequired
    (circumstancesWarrant : Prop) : Prop :=
  circumstancesWarrant

/-- Section 24.1. Agreements with band-council represented communities prevail to extent of compliance on covered matters. -/
def communityAgreementPrevails
    (agreementWithinAuthorizedScope appliesToCommunityUndertakingOrPerson incompatibleActOrRegulatoryProvision compliesWithAgreement : Prop) : Prop :=
  agreementWithinAuthorizedScope ∧ appliesToCommunityUndertakingOrPerson ∧ incompatibleActOrRegulatoryProvision ∧ compliesWithAgreement

/-- Section 24.2. Draft adaptations for Chapters III, IV and VI require Gazette notice and community submission. -/
def communityDraftAdaptationCompliant
    (gazetteNoticePublished statesExpiryOfSixtyDays submittedToConcernedCommunitiesWithinSamePeriod : Prop) : Prop :=
  gazetteNoticePublished ∧ statesExpiryOfSixtyDays ∧ submittedToConcernedCommunitiesWithinSamePeriod

/-- Section 24.3. Copies of enumerated orders, plans, decisions and notices sent electronically. -/
def communityNoticeTransmissionCompliant
    (coveredEffectiveDocument electronicallySentToConcernedCommunities sentWithinReasonableTimeAfterEffect : Prop) : Prop :=
  coveredEffectiveDocument → (electronicallySentToConcernedCommunities ∧ sentWithinReasonableTimeAfterEffect)

/-- Section 25. Possession triggers rebuttable Québec origin presumption. -/
def quebecOriginPresumed
    (qualifyingWildlifeOrDerivativeFoundInPossession provesOtherwise : Prop) : Prop :=
  qualifyingWildlifeOrDerivativeFoundInPossession ∧ ¬ provesOtherwise

/-- Section 26. Protection for dams, eggs, nests and dens, with statutory derogations. -/
def habitatDisturbanceProhibited
    (disturbsDestroysOrDamagesCoveredSiteOrEggs unavoidableDamageToPropertyUnderPossessionCareOrMaintenance ministerAuthorized section67RegulatoryException : Prop) : Prop :=
  disturbsDestroysOrDamagesCoveredSiteOrEggs ∧ ¬ (unavoidableDamageToPropertyUnderPossessionCareOrMaintenance ∨ ministerAuthorized ∨ section67RegulatoryException)

/-- Section 26.1. Narrow legal exception to section 26 for licence holder in prescribed conditions. -/
def licensedHabitatException
    (trappingLicence authorizedPeriod regulatoryConditionsMet actionAndPurposeWithinSection26One : Prop) : Prop :=
  trappingLicence ∧ authorizedPeriod ∧ regulatoryConditionsMet ∧ actionAndPurposeWithinSection26One

/-- Section 27. Bars specified motorized interference with wildlife. -/
def motorizedInterferenceProhibited
    (coveredVehicleAircraftOrMotorBoat pursuesMutilatesOrDeliberatelyKillsAnimal : Prop) : Prop :=
  coveredVehicleAircraftOrMotorBoat ∧ pursuesMutilatesOrDeliberatelyKillsAnimal

/-- Section 27.1. Bars aircraft use to locate or direct animals for hunting. -/
def aircraftHuntingAssistanceProhibited
    (usesAircraft locatesOrDrivesAnimalForHunting : Prop) : Prop :=
  usesAircraft ∧ locatesOrDrivesAnimalForHunting

/-- Section 28. Protects big game in winter yard subject to regulation. -/
def yardInterferenceProhibited
    (huntsOrDisturbsBigGame inYard regulationException : Prop) : Prop :=
  huntsOrDisturbsBigGame ∧ inYard ∧ ¬ regulationException

/-- Sections 1 and 1.1. Selected legal definitions and deeming routes. -/
def animalIncludesParts (animalClassified contextPermits : Prop) : Prop :=
  animalClassified ∧ contextPermits

def vehicle (motorizedLandTransportCapableOfTransportHaulOrPush
    permanentlyImmobilizedResidence exclusivelyOnRails : Prop) : Prop :=
  motorizedLandTransportCapableOfTransportHaulOrPush ∧
    ¬ permanentlyImmobilizedResidence ∧ ¬ exclusivelyOnRails

def yard (bigGameWinterHabitat blackOrPolarBear : Prop) : Prop :=
  bigGameWinterHabitat ∧ ¬ blackOrPolarBear

def protectedPopulationDeemedSpecies (threatenedOrVulnerableAnimalOrFish
    isolatedPopulationStrainOrVariety : Prop) : Prop :=
  threatenedOrVulnerableAnimalOrFish ∧ isolatedPopulationStrainOrVariety

/-- Section 5. Population education and conservation are statutory responsibilities. -/
def officerEducationAndConservationDuty (wildlifeOfficerOrImmediateSuperior : Prop) : Prop :=
  wildlifeOfficerOrImmediateSuperior

/-- Section 8. Separate limits on powers under the Code of Penal Procedure. -/
def codePowerBarForAssistantOrWarden (assistantOrWarden chaptersTwoOrThreePower article72Power :
    Prop) : Prop :=
  assistantOrWarden ∧ chaptersTwoOrThreePower ∧ ¬ article72Power

/-- Section 11.1. Return land by notice when its statutory purpose ends. -/
def acquiredLandReturnRequired (landObtainedUnderSection11One noLongerNeeded : Prop) : Prop :=
  landObtainedUnderSection11One ∧ noLongerNeeded

/-- Section 12. Purposeful abuse of covered officials in their duties is prohibited. -/
def purposefulAbuseProhibited (purposelyInsultsHarassesIntimidatesOrHinders
    coveredOfficialDischargingDuties : Prop) : Prop :=
  purposelyInsultsHarassesIntimidatesOrHinders ∧ coveredOfficialDischargingDuties

/-- Section 13.1. Limited legal basis for nonconsensual entry into a dwelling. -/
def dwellingInspectionException (eligibleOfficial reasonToBelieveSpecifiedRisk
    reasonToBelieveLicensableAnimalOrInvertebratePresent : Prop) : Prop :=
  eligibleOfficial ∧ reasonToBelieveSpecifiedRisk ∧
    reasonToBelieveLicensableAnimalOrInvertebratePresent

/-- Section 16. Additional seizure grounds available to an officer. -/
def officerAdditionalSeizureAuthorized (officer reasonableProbableGroundsOfListedThingUsedInOffence
    reasonableProbableGroundsThingProvesOffence : Prop) : Prop :=
  officer ∧ (reasonableProbableGroundsOfListedThingUsedInOffence ∨
    reasonableProbableGroundsThingProvesOffence)

def assistantTransferRequired (assistantSeizedUnderFirstParagraph : Prop) : Prop :=
  assistantSeizedUnderFirstParagraph

/-- Section 18. Custody assignment, prohibitions and good-faith protection. -/
def custodyMayBeEntrusted (listedSeizedProperty custodyGivenToThirdPartyOnAgreedTerms
    custodyAssignedToSeizedPartyOnOfficerTerms : Prop) : Prop :=
  listedSeizedProperty ∧
    (custodyGivenToThirdPartyOnAgreedTerms ∨ custodyAssignedToSeizedPartyOnOfficerTerms)

def custodialDeteriorationOrAlienationProhibited (custodyEntrusted deterioratesOrAlienates : Prop) :
    Prop :=
  custodyEntrusted ∧ deterioratesOrAlienates

def thirdPartyCustodyImmunity (thirdPartyCustody goodFaithDuringCustody : Prop) : Prop :=
  thirdPartyCustody ∧ goodFaithDuringCustody

/-- Sections 18.1 and 18.2. Monetary and judicial consequences after seizure. -/
def disposedPropertyIndemnityDue (officerDisposedOfQualifyingProperty noCauseForConfiscation
    entitledPersonRequested : Prop) : Prop :=
  officerDisposedOfQualifyingProperty ∧ noCauseForConfiscation ∧ entitledPersonRequested

def livePropertyReturnAllowed (judgeConsideredAllApplicableFactors careExpensesPaid : Prop) :
    Prop :=
  judgeConsideredAllApplicableFactors ∧ careExpensesPaid

/-- Section 20.1. Three clear days' notice for the seized party and known owners. -/
def confiscationNoticeCompliant (clearDays : Nat) (servedSeizedParty servedAllKnownOwners : Prop) :
    Prop :=
  3 ≤ clearDays ∧ servedSeizedParty ∧ servedAllKnownOwners

inductive NonConfiscationOrder where
  | sale | returnToSeizedPartyOrOwner | continuedSeizure

def alternativeDispositionAllowed (confiscationRefused : Prop) (_order : NonConfiscationOrder) :
    Prop :=
  confiscationRefused

/-- Section 20.2. Statement service and application for review each have a thirty-day period. -/
def careExpenseStatementTimely (daysAfterSeizurePeriodEnds : Nat) : Prop :=
  daysAfterSeizurePeriodEnds ≤ 30

def careExpenseReviewTimely (daysAfterStatementReceipt : Nat) : Prop :=
  daysAfterStatementReceipt ≤ 30

def careExpenseReimbursementRequired (careExpensesPaid noProceedingAgainstPayer : Prop) : Prop :=
  careExpensesPaid ∧ noProceedingAgainstPayer

def careExpenseDefaultConfiscationAllowed (ownerBreachedJudicialPaymentConditions
    ownerDidNotPayWithinThirtyDaysAfterStatementReceipt : Prop) : Prop :=
  ownerBreachedJudicialPaymentConditions ∨ ownerDidNotPayWithinThirtyDaysAfterStatementReceipt

/-- Section 23. Abstract statutory safety/welfare status and official reporting. -/
def officialInterventionCase (seriousInjury possibleDisease specifiedSeriousConservationOrSafetyRisk :
    Prop) : Prop :=
  seriousInjury ∨ possibleDisease ∨ specifiedSeriousConservationOrSafetyRisk

def officialInterventionReportingCompliant (coveredReportingActor actedUnderSection23
    reportedWithoutDelay officerRequiresDelivery delivered : Prop) : Prop :=
  (coveredReportingActor ∧ actedUnderSection23) →
    reportedWithoutDelay ∧ (officerRequiresDelivery → delivered)

def officialInterventionImmunity (coveredActor actedInGoodFaithUnder23 : Prop) : Prop :=
  coveredActor ∧ actedInGoodFaithUnder23

/-- Section 23.1. Clinical findings are inputs. Neither professional secrecy nor confidentiality
displaces the reporting obligation. -/
def seriousRiskReportRequired (veterinarianOrAgrologist suspectedConditionMeetsSeriousRiskThreshold :
    Prop) : Prop :=
  veterinarianOrAgrologist ∧ suspectedConditionMeetsSeriousRiskThreshold

def qualifiedReportingImmunity (informationGivenUnderSection23One goodFaith : Prop) : Prop :=
  informationGivenUnderSection23One ∧ goodFaith

/-- Section 24.1. Assembly tabling deadline uses signature or resumption as applicable. -/
def agreementPublicationCompliant (daysFromApplicableTablingTrigger : Nat)
    (tabledInAssembly publishedInGazette : Prop) : Prop :=
  daysFromApplicableTablingTrigger ≤ 15 ∧ tabledInAssembly ∧ publishedInGazette

end QuebecLaw.WildlifeConservation.ScopeEnforcementAndProtection
