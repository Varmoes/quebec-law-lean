namespace QuebecLaw.AgriculturalLand.Provisions136To180

def groupExclusionApplications65_0_1
    (sameProject lotsInMultipleLocalMunicipalities : Prop) : Prop :=
  sameProject ∧ lotsInMultipleLocalMunicipalities

def groupInclusionAndExclusion65_0_2
    (sameProject inclusionAndExclusionApplications : Prop) : Prop :=
  sameProject ∧ inclusionAndExclusionApplications

def exclusionAdmissible65_0_3
    (planningConsistencyStatement municipalAffairsPolicyStatement adoptedCoveredSecondDraft : Prop) : Prop :=
  planningConsistencyStatement ∨ municipalAffairsPolicyStatement ∨ adoptedCoveredSecondDraft

def alternativeSiteConsideration65_1
    (appropriateAvailableAreaElsewhere demonstratedUseImpossible : Prop) : Prop :=
  appropriateAvailableAreaElsewhere ∧ ¬ demonstratedUseImpossible

def governmentAuthorization66
    (purposeOfDepartmentOrPublicBody commissionAdvice authorizationExcludesLand nonAgriculturalUse reinclusionIfProjectFails sufficientImpactReduction : Prop) : Prop :=
  (purposeOfDepartmentOrPublicBody ∧ commissionAdvice) ∧ (authorizationExcludesLand → reinclusionIfProjectFails) ∧ ((authorizationExcludesLand ∨ nonAgriculturalUse) → sufficientImpactReduction)

def governmentInclusion66_0_1
    (outsideSection66Purposes ownerConsents commissionAdvice rcmAdvice : Prop) : Prop :=
  outsideSection66Purposes ∧ ownerConsents ∧ commissionAdvice ∧ rcmAdvice

def mitigationTransfer66_1
    (implementsReferencedMeasures ministerHasAuthority qualifiedFarmLandPreservationRecipient : Prop) : Prop :=
  implementsReferencedMeasures ∧ ministerHasAuthority ∧ qualifiedFarmLandPreservationRecipient

def noticeRegistrationGate67
    (coveredDecision certifiedNotice relevantPlanAttached section586Inclusion zoningBylawInForceWithinTwoYears exclusionRequiresPlanAmendment amendmentInForceWithin36Months : Prop) : Prop :=
  coveredDecision ∧ certifiedNotice ∧ relevantPlanAttached ∧ (section586Inclusion → zoningBylawInForceWithinTwoYears) ∧ (exclusionRequiresPlanAmendment → amendmentInForceWithin36Months)

def entryRequired68
    (coveredNoticeDeposited planDepositedWhenApplicable : Prop) : Prop :=
  coveredNoticeDeposited ∧ planDepositedWhenApplicable

def decisionEffectiveness69
    (filingDateVerified : Prop) : Prop :=
  filingDateVerified

def reviewNotice69_1
    (applicationByEligiblePlanningBody noticeStatesAgreementIntent copiesToLocalMunicipalitiesAndAssociation : Prop) (daysSinceApplication : Nat) : Prop :=
  applicationByEligiblePlanningBody ∧ noticeStatesAgreementIntent ∧ copiesToLocalMunicipalitiesAndAssociation ∧ daysSinceApplication ≤ 30

def revisedZonePlan69_2
    (agreement reachedPlanAndMemorandum planAccountsForRepresentations : Prop) : Prop :=
  (agreement → reachedPlanAndMemorandum) ∧ (¬ agreement → planAccountsForRepresentations)

def revisedPlanTransmittal69_3
    (appliesAdaptedSections49To54 statementOfRepresentationsAttached : Prop) : Prop :=
  appliesAdaptedSections49To54 ∧ statementOfRepresentationsAttached

def planningAlignment69_4
    (limitsCoincide preventsUrbanizationEncroachment : Prop) : Prop :=
  limitsCoincide ∧ preventsUrbanizationEncroachment

def topsoilPermitRequirement70
    (designationDecreeInForce lotInDesignatedRegionAndProtectedArea removalOrExpansion regulationException conferredRight : Prop) : Prop :=
  designationDecreeInForce ∧ lotInDesignatedRegionAndProtectedArea ∧ removalOrExpansion ∧ ¬ regulationException ∧ ¬ conferredRight

def priorOperationContinuation71
    (alreadyRemovedForSale permitObtained : Prop) (monthsFromDecree : Nat) : Prop :=
  alreadyRemovedForSale ∧ permitObtained ∧ monthsFromDecree ≤ 6

def turfClassifiedAsTopsoilRemoval72
    (lawnTurfRemoved : Prop) : Prop :=
  lawnTurfRemoved

def permitApplicationComplete73
    (requiredDocumentsAttached feeRequired feePaid : Prop) : Prop :=
  requiredDocumentsAttached ∧ (feeRequired → feePaid)

def permitConditions74
    (restorationRequired beforeExpiryRestoration securityRequired prescribedSecurityFurnished : Prop) : Prop :=
  (restorationRequired → beforeExpiryRestoration) ∧ (securityRequired → prescribedSecurityFurnished)

def permitIssue74_1
    (validSignature paidPrescribedDuties : Prop) : Prop :=
  validSignature ∧ paidPrescribedDuties

def permitScope75
    (sameLotAsPermit : Prop) (durationYears : Nat) : Prop :=
  sameLotAsPermit ∧ durationYears ≤ 3

def permitVoid76
    (permitTransferred lotTransferred operationOrInterestsTransferred : Prop) : Prop :=
  permitTransferred ∨ lotTransferred ∨ operationOrInterestsTransferred

def adversePermitMeasure77
    (coveredOffence permitConditionBreached : Prop) : Prop :=
  coveredOffence ∨ permitConditionBreached

def earlyRevocation77_1
    (holderNotifiesPermanentCessationBeforeExpiry restorationDemonstratedUnder74 : Prop) : Prop :=
  holderNotifiesPermanentCessationBeforeExpiry ∧ restorationDemonstratedUnder74

def priorNotice78
    (writtenJ3Notice : Prop) (observationsDays : Nat) : Prop :=
  writtenJ3Notice ∧ 10 ≤ observationsDays

def reasonedPermitDecision79
    (statesReasons notifiesConcernedPerson : Prop) : Prop :=
  statesReasons ∧ notifiesConcernedPerson

def farmLandDefinition79_0_3
    (landWithinAgriculturalZone meetsPrescribedArea qualifyingLotOrContiguity : Prop) : Prop :=
  landWithinAgriculturalZone ∧ meetsPrescribedArea ∧ qualifyingLotOrContiguity

def acquisitionExemption79_0_4
    (listedPublicAcquirer qualifyingOrganizationExemptedByRegulation : Prop) : Prop :=
  listedPublicAcquirer ∨ qualifyingOrganizationExemptedByRegulation

def rcmGrouping79_0_5
    (governmentEstablishesGroups targetsPolicyDirections determinesMembership : Prop) : Prop :=
  governmentEstablishesGroups ∧ targetsPolicyDirections ∧ determinesMembership

def acquisitionAuthorizationRequired79_0_6
    (coveredAcquisition regulatoryOrPublicExemption investmentFund registeredAgriculturalOperation inCoveredMetroOrRCM areaLimitInForce areaLimitExceeded : Prop) (distanceMetres distanceLimitMetres : Nat) : Prop :=
  coveredAcquisition ∧ ¬ regulatoryOrPublicExemption ∧ (investmentFund ∨ (¬ registeredAgriculturalOperation ∧ inCoveredMetroOrRCM ∧ distanceMetres ≤ distanceLimitMetres) ∨ (areaLimitInForce ∧ areaLimitExceeded))

def nomineeAuthorizationRequired79_0_7
    (acquirerNotOtherwiseSubject actsForSubjectPerson farmLandAcquisition : Prop) : Prop :=
  acquirerNotOtherwiseSubject ∧ actsForSubjectPerson ∧ farmLandAcquisition

def extensionToOtherLand79_0_8
    (applicableProhibition lotInDesignatedAgriculturalRegionOrReservedArea : Prop) : Prop :=
  applicableProhibition ∧ lotInDesignatedAgriculturalRegionOrReservedArea

def acquisitionApplication79_0_9
    (submittedToCommission documentsAndDataProvided applicableFeesPaid intendsRegistration affidavitIncluded : Prop) : Prop :=
  submittedToCommission ∧ documentsAndDataProvided ∧ applicableFeesPaid ∧ (intendsRegistration → affidavitIncluded)

def observationsBeforeDecision79_0_10
    (opportunityForApplicantAndInterestedPersons unfavourableDecision writtenJ3PriorNotice : Prop) (observationsDays : Nat) : Prop :=
  opportunityForApplicantAndInterestedPersons ∧ (unfavourableDecision → writtenJ3PriorNotice ∧ 10 ≤ observationsDays)

def acquisitionFactors79_0_11
    (intendedUse soilCapability agriculturalPotential priceImpact regionalEconomy productsAndUnderusedLand ownershipAndSuccession territorialOccupancy : Prop) : Prop :=
  intendedUse ∧ soilCapability ∧ agriculturalPotential ∧ priceImpact ∧ regionalEconomy ∧ productsAndUnderusedLand ∧ ownershipAndSuccession ∧ territorialOccupancy


def inclusionBarred65_0_2 (sameProject exclusionNotAuthorized : Prop) : Prop :=
  sameProject ∧ exclusionNotAuthorized

inductive SiteSearchArea65_1
  | regionalCountyMunicipality | localMunicipality
  deriving DecidableEq

def defaultSiteSearchArea65_1 (inDecreedRegionalGroup : Bool) : SiteSearchArea65_1 :=
  if inDecreedRegionalGroup then .regionalCountyMunicipality else .localMunicipality

inductive RegistryAnnotation68
  | inclusion | exclusion | conditionalExclusion
  deriving DecidableEq

def decisionEffectiveDay69 (registrationApplicationFiledDay : Nat) : Nat :=
  registrationApplicationFiledDay

def agreementTargetDays69_1 : Nat := 180

def acquisitionDefinition79_0_3 (ownershipConveyance deathTransmission afterExpropriationNotice
    excludedResourceRightTransfer takingInPayment : Prop) : Prop :=
  ownershipConveyance ∧
    ¬ (deathTransmission ∨ afterExpropriationNotice ∨ excludedResourceRightTransfer ∨ takingInPayment)

def defaultFarmLandMinimumHectares79_0_3 : Nat := 4

def defaultProximityLimitMetres79_0_6 : Nat := 1000

end QuebecLaw.AgriculturalLand.Provisions136To180
