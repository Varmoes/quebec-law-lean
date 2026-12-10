namespace QuebecLaw.TransportAct.Provisions236To279

/-- Section 74.2. The additional fine is the difference in remuneration and tariff. -/
def additionalTariffFine (remuneration applicableTariff : Nat) : Nat :=
  (remuneration - applicableTariff) + (applicableTariff - remuneration)

/-- Sections 74.2.1–74.2.4 prescribe the same inclusive dollar range. -/
def prescribedFine (amount : Nat) : Prop := 250 ≤ amount ∧ amount ≤ 750

/-- Section 74.2. Carrier tariff offence trigger and separately modeled absolute difference for the additional fine. -/
def carrierTariffOffence
    (carrierRequiresOrAcceptsPayment : Prop) (remuneration applicableTariff : Nat) : Prop :=
  carrierRequiresOrAcceptsPayment ∧ remuneration ≠ applicableTariff

/-- Section 74.2.1. Violation of s. 48.12 carries $250–$750 fine. -/
def fineForSection48_12
    (violatesSection48_12 : Prop) (dollars : Nat) : Prop :=
  violatesSection48_12 ∧ prescribedFine dollars

/-- Section 74.2.2. Violation of s. 48.14 carries $250–$750 fine. -/
def fineForSection48_14
    (violatesSection48_14 : Prop) (dollars : Nat) : Prop :=
  violatesSection48_14 ∧ prescribedFine dollars

/-- Section 74.2.3. Violation of first paragraph of s. 48.15 carries $250–$750 fine. -/
def fineForSection48_15FirstParagraph
    (violatesFirstParagraphOfSection48_15 : Prop) (dollars : Nat) : Prop :=
  violatesFirstParagraphOfSection48_15 ∧ prescribedFine dollars

/-- Section 74.2.4. Violation of s. 48.16 carries $250–$750 fine. -/
def fineForSection48_16
    (violatesSection48_16 : Prop) (dollars : Nat) : Prop :=
  violatesSection48_16 ∧ prescribedFine dollars

/-- Section 74.3. Party liability for advice, encouragement, incitement or intentional aid without requiring principal prosecution or conviction. -/
def partyToTransportOffence
    (underlyingOffence advisesEncouragesOrIncites intentionallyAidsByActOrOmission : Prop) : Prop :=
  underlyingOffence ∧ (advisesEncouragesOrIncites ∨ intentionallyAidsByActOrOmission)

/-- Section 75.1. Services presumed remunerated in covered proceedings. -/
def remunerationPresumed
    (proceedingUnderActRegulationOrOrder serviceProvided : Prop) : Prop :=
  proceedingUnderActRegulationOrOrder ∧ serviceProvided

/-- Section 77. Corporate representative deemed party and exposed to the same penalty. -/
def corporateRepresentativeDeemedParty
    (corporateOffenceUnderActOrRegulation officerDirectorEmployeeOrAgent prescribedAuthorizedConsentedAcquiescedOrParticipated : Prop) : Prop :=
  corporateOffenceUnderActOrRegulation ∧ officerDirectorEmployeeOrAgent ∧ prescribedAuthorizedConsentedAcquiescedOrParticipated

/-- Section 77.1. Effect of timely remedy and proof following notice. -/
def statementOfOffenceVoided
    (noticeServed timelyRemedy provedToPeaceOfficer : Prop) (elapsedHours : Nat) : Prop :=
  noticeServed ∧ timelyRemedy ∧ provedToPeaceOfficer ∧ elapsedHours ≤ 72

/-- Section 80. Two legal categories of seizure during a s. 49.2 inspection. -/
def vehicleSeizureAuthorized
    (inspectionUnderSection49_2 reasonableUseOffenceAndFlightGrounds reasonableSection36OrPermitExtensionGrounds : Prop) : Prop :=
  inspectionUnderSection49_2 ∧ (reasonableUseOffenceAndFlightGrounds ∨ reasonableSection36OrPermitExtensionGrounds)

/-- Section 81. Appointment when interruption endangers specified interests, subject to labour dispute exception for navigation. -/
def administratorAppointmentAvailable
    (governmentFindsInterruptionEndangersEducationHealthOrPublicSafety labourConflict transportByNavigation : Prop) : Prop :=
  governmentFindsInterruptionEndangersEducationHealthOrPublicSafety ∧ (¬ labourConflict ∨ transportByNavigation)

/-- Section 82. Management of property dedicated to the service. -/
def administratorMayManageProperty
    (appointedUnderSection81 propertySetAsideDirectlyOrIndirectlyForService : Prop) : Prop :=
  appointedUnderSection81 ∧ propertySetAsideDirectlyOrIndirectlyForService

/-- Section 83. Contract or undertaking power to restore or maintain service. -/
def administratorMayMakeRestorationContract
    (section81Administrator considersActionUsefulOrNecessary : Prop) : Prop :=
  section81Administrator ∧ considersActionUsefulOrNecessary

/-- Section 84. Net owner charge for government-fixed remuneration and expenses after revenue offsets. -/
def administrationCostChargedToOwner
    (governmentFixedRemuneration expenses revenues : Nat) : Nat :=
  governmentFixedRemuneration + expenses - revenues

/-- Section 85. Good-faith protection against personal proceedings. -/
def administratorProtectedFromPersonalProceedings
    (actDoneInGoodFaith inExerciseOfDuties : Prop) : Prop :=
  actDoneInGoodFaith ∧ inExerciseOfDuties

/-- Section 86. Statutory bar on judicial review or injunction against administrator acting officially. -/
def reviewOrInjunctionBarApplies
    (administratorActsInOfficialCapacity ccpJudicialReviewOrInjunctionSought : Prop) : Prop :=
  administratorActsInOfficialCapacity ∧ ccpJudicialReviewOrInjunctionSought

/-- Section 87. Obstruction and lawful-order offence categories. -/
def administratorObstructionOffence
    (administratorAppointedUnderSection81 obstructionOfAssignedPowerOrDuty failsToObeyLawfulOrder : Prop) : Prop :=
  administratorAppointedUnderSection81 ∧ (obstructionOfAssignedPowerOrDuty ∨ failsToObeyLawfulOrder)

/-- Section 88. Revocation following Minister’s report on readiness and willingness. -/
def governmentMayRevokeAppointment
    (section81Appointment ministerReportAttestsOwnerReadyAndWilling : Prop) : Prop :=
  section81Appointment ∧ ministerReportAttestsOwnerReadyAndWilling

/-- Section 88.1. Motorist classification based on SAAQ passenger vehicle registration. -/
def isMotoristForContribution
    (passengerVehicleRegistrationInPersonsNameBySAAQ : Prop) : Prop :=
  passengerVehicleRegistrationInPersonsNameBySAAQ

/-- Section 88.2. Contribution liability uses registered address and Schedule A. -/
def motoristContributionDue
    (motorist addressOnSAAQRegisterInScheduleARegion : Prop) : Prop :=
  motorist ∧ addressOnSAAQRegisterInScheduleARegion

/-- Section 88.3. Government fixes contribution amount by regulation. -/
def governmentMaySetContributionByRegulation
    (instrumentIsGovernmentRegulation : Prop) : Prop :=
  instrumentIsGovernmentRegulation

/-- Section 88.4. Collected amounts remitted to Consolidated Revenue Fund and credited to transport fund. -/
def saaqMustRemitContribution
    (contributionCollectedBySAAQ : Prop) : Prop :=
  contributionCollectedBySAAQ

/-- Section 88.5. Ministerial payment conditions follow consultation. -/
def paymentConditionsSetAfterConsultation
    (ministerSetsConditions transitAuthoritiesConsulted : Prop) : Prop :=
  ministerSetsConditions ∧ transitAuthoritiesConsulted

/-- Section 88.6. Territorial grouping and since-last-payment contribution window. -/
def territorialApportionmentUsesContributionProportion
    (sumsAndContributionsFromSameInterval statutoryCommunityRegionOrSaintJerome : Prop) : Prop :=
  sumsAndContributionsFromSameInterval ∧ statutoryCommunityRegionOrSaintJerome

/-- Section 88.10. Government authorization and project conditions for a Caisse agreement. -/
def agreementAuthorizationRequirements
    (governmentAuthorizes meetsGovernmentConditions newSharedTransportInfrastructure : Prop) : Prop :=
  governmentAuthorizes ∧ meetsGovernmentConditions ∧ newSharedTransportInfrastructure

/-- Section 88.11. Bar on acquisition by expropriation without Government authorization. -/
def specifiedBodyExpropriationBarApplies
    (infrastructureUnderSection88_10 actorIsCoveredPublicBody governmentAuthorizes : Prop) : Prop :=
  infrastructureUnderSection88_10 ∧ actorIsCoveredPublicBody ∧ ¬ governmentAuthorizes

/-- Section 88.11.1. Caisse or designee may exercise M-28, s. 9 powers for construction. -/
def mayExerciseRoadWorksPowers
    (forConstructionOfSharedInfrastructure actorIsCaisseOrDesignated : Prop) : Prop :=
  forConstructionOfSharedInfrastructure ∧ actorIsCaisseOrDesignated

/-- Section 88.12. Pre-completion prohibition against transferring site rights, titles or interests. -/
def precompletionSiteTransferProhibited
    (caisseTransferOfSiteRights section88_10Infrastructure constructionCompleted : Prop) : Prop :=
  caisseTransferOfSiteRights ∧ section88_10Infrastructure ∧ ¬ constructionCompleted

/-- Section 88.13. Operating terms bind a later buyer. -/
def operatingTermsBindPurchaser
    (operatingTermsInSection88_10Agreement subsequentPurchaser : Prop) : Prop :=
  operatingTermsInSection88_10Agreement ∧ subsequentPurchaser

/-- Section 88.14. Default exclusion of A-33.3, R-25.01 and S-30.01. -/
def threeTransitActsExcluded
    (infrastructureUnderSection88_10 contraryProvision : Prop) : Prop :=
  infrastructureUnderSection88_10 ∧ ¬ contraryProvision

/-- Section 88.14.1. Authority to apply the division to qualifying projects and sponsors. -/
def governmentMayApplyDivisionToNewProject
    (eligibleProjectSponsor newSharedTransitInfrastructure treasuryBoardCriteriaMet : Prop) : Prop :=
  eligibleProjectSponsor ∧ newSharedTransitInfrastructure ∧ treasuryBoardCriteriaMet

/-- Section 88.15. Extension of Caisse references to specified wholly owned subsidiaries. -/
def caisseReferenceIncludesSubsidiary
    (whollyOwnedUnderCaisseAct referencedByListedProvision : Prop) : Prop :=
  whollyOwnedUnderCaisseAct ∧ referencedByListedProvision

/-- Section 89. Continues historical orders or decisions until duly repealed or replaced. -/
def priorBoardInstrumentContinues
    (underFormerTransportationBoardAct replacedOrRepealedByCompetentAuthority : Prop) : Prop :=
  underFormerTransportationBoardAct ∧ ¬ replacedOrRepealedByCompetentAuthority

/-- Section 90. Minister administers the Act. -/
def ministerResponsibleForAdministration
    (actorIsResponsibleMinister : Prop) : Prop :=
  actorIsResponsibleMinister

end QuebecLaw.TransportAct.Provisions236To279
