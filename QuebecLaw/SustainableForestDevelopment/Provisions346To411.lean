namespace QuebecLaw.SustainableForestDevelopment.Provisions346To411

inductive TimberGroup
  | firSpruceJackPineLarch
  | allOtherSpeciesCombined

def reductionThreshold : TimberGroup → Nat
  | .firSpruceJackPineLarch => 100000
  | .allOtherSpeciesCombined => 25000

def preservedFormerProvisions : List String :=
  ["27", "28", "28.1", "28.2", "180", "181 paragraph 1",
    "186.3 paragraph 1", "186.3 paragraph 2", "186.4 paragraph 1", "186.5 paragraph 1"]

/-- Section 336. Cancellation of qualifying agreements from April 1, 2013. -/
def legacyManagementAgreementCancelled
    (legacyAgreementUnderSection36Or84_1 inForceApril1_2013 : Prop) (date : Nat) : Prop :=
  legacyAgreementUnderSection36Or84_1 ∧ inForceApril1_2013 ∧ 20130401 ≤ date

/-- Section 337. Cancellation does not itself give a right to an indemnity. -/
def agreementCancellationDoesNotGiveIndemnity
    (cancellationUnderSection336 : Prop) : Prop :=
  cancellationUnderSection336

/-- Section 338. Written application and royalty payment by the two historical deadlines. -/
def legacyHolderEntitledToTimberGuarantee
    (holdsTimberSupplyAndManagementAgreement appliedInWriting paidRequiredRoyalty : Prop) (applicationDate paymentDate : Nat) : Prop :=
  holdsTimberSupplyAndManagementAgreement ∧ appliedInWriting ∧ paidRequiredRoyalty ∧ applicationDate < 20120101 ∧ paymentDate < 20130401

/-- Section 339. No increased allocation in a unit found unsatisfactory. -/
def revisedAllocationIncreaseBarred
    (ministerFindsDevelopmentActivitiesUnsatisfactory : Prop) : Prop :=
  ministerFindsDevelopmentActivitiesUnsatisfactory

/-- Section 340. Reduction only on the portion exceeding 100,000 or 25,000 cubic metres according to group. -/
def revisedVolumeSubjectToReduction
    (group : TimberGroup) (revisedCubicMetres : Nat) : Prop :=
  reductionThreshold group < revisedCubicMetres

/-- Section 341. Statutory purposes for setting aside sufficient volume. -/
def reserveVolumePurposesMet
    (sufficientForMarketAndValuation sufficientForSocioeconomicProjects : Prop) : Prop :=
  sufficientForMarketAndValuation ∧ sufficientForSocioeconomicProjects

/-- Section 342. Terms, annual volumes and regional historic-supply consideration. -/
def guaranteeSpecificationComplies
    (annualVolumeBySpeciesAndRegionSpecified conditionsSpecified historicSupplyLocationsConsidered : Prop) : Prop :=
  annualVolumeBySpeciesAndRegionSpecified ∧ conditionsSpecified ∧ historicSupplyLocationsConsidered

/-- Section 343. April 1, 2013 effective date, with separate publication obligations. -/
def guaranteeInForceFromTransitionDate
    (date : Nat) : Prop :=
  20130401 ≤ date

/-- Section 344. Transition permit entitlement unless written waiver before April 1, 2013. -/
def managementAgreementHolderEntitledToPermit
    (holderOfQualifyingManagementAgreement waivedInWritingBeforeApril1_2013 : Prop) : Prop :=
  holderOfQualifyingManagementAgreement ∧ ¬ waivedInWritingBeforeApril1_2013

/-- Section 345. Opportunity for observations and listed factors in revised volumes. -/
def permitVolumeRevisionProcedureComplies
    (gaveOpportunityToSubmitObservations consideredSection339Factors4To6 : Prop) : Prop :=
  gaveOpportunityToSubmitObservations ∧ consideredSection339Factors4To6

/-- Section 346. Offer of local forest delegation instead of all or part of permit by statutory deadline. -/
def localForestSubstitutionOfferTimely
    (permitHolderOfferedPartialOrTotalReplacement : Prop) (date : Nat) : Prop :=
  permitHolderOfferedPartialOrTotalReplacement ∧ date < 20150331

/-- Section 346.1. Cross-referenced local forest identification, proximity consideration and delegation authority. -/
def localForestDecisionProceduralConditions
    (identificationUnderM25_2 ministerConsideredProximity delegationUnderM25_2 : Prop) : Prop :=
  identificationUnderM25_2 ∧ ministerConsideredProximity ∧ delegationUnderM25_2

/-- Section 347. April 1, 2013 cancellation of certain forest management contracts. -/
def legacySection102ContractCancelled
    (contractUnderSection102 inForceApril1_2013 : Prop) (date : Nat) : Prop :=
  contractUnderSection102 ∧ inForceApril1_2013 ∧ 20130401 ≤ date

/-- Section 348. Historical priority request for delegated management. -/
def priorityDelegationRequestAvailable
    (formerContractHolder requestsManagementOfFormerArea : Prop) (date : Nat) : Prop :=
  formerContractHolder ∧ requestsManagementOfFormerArea ∧ date < 20120101

/-- Section 349. Cancellation of auxiliary guarantees and reservation agreements. -/
def specifiedSupplyOrReservationAgreementCancelled
    (agreementUnderSection95_1Or170_1 inForceApril1_2013 : Prop) (date : Nat) : Prop :=
  agreementUnderSection95_1Or170_1 ∧ inForceApril1_2013 ∧ 20130401 ≤ date

/-- Section 350. Continues qualifying pending permit applications under new Act. -/
def pendingPermitApplicationContinuesUnderAct
    (filedUnderFormerActBeforeApril1_2013 applicationPending activityAfterMarch31_2013 : Prop) : Prop :=
  filedUnderFormerActBeforeApril1_2013 ∧ applicationPending ∧ activityAfterMarch31_2013

/-- Section 351. Deeming of qualifying sugar bush permits. -/
def sugarBushPermitDeemedUnderAct
    (issuedUnderFormerSection13 inForceApril1_2013 : Prop) : Prop :=
  issuedUnderFormerSection13 ∧ inForceApril1_2013

/-- Section 352. Deeming of plant operating permit and carryover of associated register. -/
def plantPermitAndRegisterCarriedOver
    (permitUnderFormerSection165 inForceApril1_2013 : Prop) : Prop :=
  permitUnderFormerSection165 ∧ inForceApril1_2013

/-- Section 353. Continues cancellation or suspension proceedings under Act. -/
def permitCancellationOrSuspensionContinues
    (pendingCancellationOrSuspension coveredSugarBushOrProcessingPlantPermit : Prop) : Prop :=
  pendingCancellationOrSuspension ∧ coveredSugarBushOrProcessingPlantPermit

/-- Section 354. Former northern limit and management unit boundaries apply. -/
def historicalForestBoundaryCarriedOver
    (ministerEstablishedLimitOrUnitBoundariesUnderFormerAct : Prop) : Prop :=
  ministerEstablishedLimitOrUnitBoundariesUnderFormerAct

/-- Section 355. Qualifying designations carried over. -/
def formerLandDesignationDeemedUnderAct
    (qualifyingForestStationForestEcosystemOrRefugeUnderFormerAct : Prop) : Prop :=
  qualifyingForestStationForestEcosystemOrRefugeUnderFormerAct

/-- Section 356. Deems specified agencies and protection organizations under Act. -/
def formerAgencyOrProtectionOrganizationContinues
    (agencyEstablishedOrOrganizationCertifiedUnderSpecifiedFormerActProvisions : Prop) : Prop :=
  agencyEstablishedOrOrganizationCertifiedUnderSpecifiedFormerActProvisions

/-- Section 357. Prior forest producer certificate recognized. -/
def formerProducerCertificateDeemedUnderAct
    (issuedUnderFormerSection120 : Prop) : Prop :=
  issuedUnderFormerSection120

/-- Section 358. Continues orders under former s. 25.1. -/
def formerMinisterialOrderDeemedUnderAct
    (ministerialOrderUnderFormerSection25_1 : Prop) : Prop :=
  ministerialOrderUnderFormerSection25_1

/-- Section 360. Chief forester continues on same terms for unexpired term. -/
def chiefForesterContinuesInOffice
    (inOfficeApril1_2013 termUnexpired replacedOrReappointed : Prop) : Prop :=
  inOfficeApril1_2013 ∧ termUnexpired ∧ ¬ replacedOrReappointed

/-- Section 361. Carries over authorization for corresponding function. -/
def formerAuthorizedPersonDeemedAuthorized
    (personDesignatedOrAuthorizedUnderFormerAct correspondingFunction : Prop) : Prop :=
  personDesignatedOrAuthorizedUnderFormerAct ∧ correspondingFunction

/-- Section 362. Other consistent regulations continue, while F-4.1 r. 2 and r. 9 repealed. -/
def otherFormerRegulationContinues
    (adoptedUnderFormerAct consistentWithNewAct replacedOrRepealed : Prop) (number : Nat) : Prop :=
  adoptedUnderFormerAct ∧ consistentWithNewAct ∧ ¬ replacedOrRepealed ∧ number ≠ 2 ∧ number ≠ 9

/-- Section 363. Deeming for r. 3 and applicable portions of r. 12 from April 1, 2013. -/
def specifiedRegulationDeemedMinisterial
    (isFormerR3 isApplicablePartOfFormerR12 : Prop) (date : Nat) : Prop :=
  20130401 ≤ date ∧ (isFormerR3 ∨ isApplicablePartOfFormerR12)

/-- Section 364. Ordinary substitution to this Act or corresponding provision. -/
def formerActReferenceSubstituted
    (otherInstrumentReferencesFormerAct contextIndicatesOtherwise : Prop) : Prop :=
  otherInstrumentReferencesFormerAct ∧ ¬ contextIndicatesOtherwise

/-- Section 365. Proceeding remains governed by former Act. -/
def formerProceedingContinuesUnderFormerAct
    (proceedingInstitutedUnderForestAct : Prop) : Prop :=
  proceedingInstitutedUnderForestAct

/-- Section 366. Special regulation following unsuccessful negotiations and 45-day submission for opinion. -/
def creeAgreementTransitionalRegulationConditions
    (supportsCreeAgreement governmentAndCreesFailedToAgreeDuringNegotiations submittedToCommunityAndBoard : Prop) (date daysBeforeMaking : Nat) : Prop :=
  20130101 < date ∧ supportsCreeAgreement ∧ governmentAndCreesFailedToAgreeDuringNegotiations ∧ submittedToCommunityAndBoard ∧ 45 ≤ daysBeforeMaking

/-- Section 367. Ministerial responsibility for administration. -/
def resourceMinisterResponsible
    (actorIsMinisterOfNaturalResourcesAndWildlife : Prop) : Prop :=
  actorIsMinisterOfNaturalResourcesAndWildlife

/-- Section 368. Minister may make written general or specific delegations. -/
def writtenDelegationPermitted
    (delegationInWriting qualifiesAsDepartmentPersonnelOrPosition powerWithinCoveredActs : Prop) : Prop :=
  delegationInWriting ∧ qualifiesAsDepartmentPersonnelOrPosition ∧ powerWithinCoveredActs

/-- Section 369. Mandate ends no later than March 31, 2012. -/
def provisionalCommitteeMandateWithinLimit
    (date : Nat) : Prop :=
  date ≤ 20120331

/-- Section 370. Act governs forest development after March 31, 2013. -/
def forestDevelopmentGovernedAfterTransition
    (date : Nat) : Prop :=
  20130331 < date

/-- Section 371. Exact former statutory provisions tied to continuation of r. 7. -/
def namedFormerRuleContinues
    (provision : String) (regulationR7RepealedOrReplaced : Prop) : Prop :=
  provision ∈ preservedFormerProvisions ∧ ¬ regulationR7RepealedOrReplaced

/-- Order in Council 473-2017, sections 166 and 167, replaced former r. 7
    on April 1, 2018. The input date is a validated YYYYMMDD date. -/
def namedFormerRuleContinuesBeforeReplacement (provision : String) (date : Nat) : Prop :=
  namedFormerRuleContinues provision (20180401 ≤ date)

/-- Section 371, third paragraph. The former r. 7 standard must apply to the
    activity and address permit holders without specifying a permit type. -/
def formerStandardExtendsToAuthorizedPerson
    (formerStandardApplies standardAddressesPermitHoldersWithoutSpecifyingType
      personHoldsPermit personOtherwiseAuthorized : Prop) : Prop :=
  formerStandardApplies ∧ standardAddressesPermitHoldersWithoutSpecifyingType ∧
    ¬ personHoldsPermit ∧ personOtherwiseAuthorized

end QuebecLaw.SustainableForestDevelopment.Provisions346To411
