namespace QuebecLaw.HistoricalBuildingEnergy.Provisions001To028

/-- E-1.1 s. 1. Building definition by use, heating or cooling, and farm exclusion. -/
def coveredBuilding (qualifyingUse conditionedOrIntended farmAnimalOrStorageBuilding : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingUse ∧ conditionedOrIntended ∧ ¬
    farmAnimalOrStorageBuilding)

/-- E-1.1 s. 2. Construction or addition start cutoff, owner-builder and regulation exclusions. -/
def projectWithinAct (coveredBuildingOrAddition workBeganAfterAugust1_1983
    exclusivePersonalFamilyUse ownerPerformsOuterShell regulatoryExclusion : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredBuildingOrAddition ∧ workBeganAfterAugust1_1983 ∧ ¬
    (exclusivePersonalFamilyUse ∧ ownerPerformsOuterShell) ∧ ¬ regulatoryExclusion)

/-- E-1.1 s. 3. Government, departments and State mandatary agencies bound. -/
def publicEntityBound (government governmentDepartment stateMandataryAgency : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (government ∨ governmentDepartment ∨ stateMandataryAgency)

/-- E-1.1 s. 4. Statutory designation. -/
def statutoryMinisterNamed (ministerOfLabour : Prop) (verifiedHistoricalApplicability : Prop) :
    Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfLabour)

/-- E-1.1 s. 5. Delegation to a requesting municipality that applies a building by-law, for covered
    non-public buildings, effective on publication. -/
def municipalDelegationInEffect (municipalityRequested appliesLocalBuildingBylaw nonPublicBuilding
    coveredByDelegation writtenDecision publishedInGazette : Prop) (verifiedHistoricalApplicability
    : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalityRequested ∧ appliesLocalBuildingBylaw ∧
    nonPublicBuilding ∧ coveredByDelegation ∧ writtenDecision ∧ publishedInGazette)

/-- E-1.1 s. 6. Public building inspector route. -/
def publicBuildingInspector (appointedUnderS3 publicBuilding : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointedUnderS3 ∧ publicBuilding)

/-- E-1.1 s. 7. By-law supervisor route and delegation coverage. -/
def delegatedMunicipalInspector (localBuildingBylawSupervisor delegationInEffect
    buildingCoveredByDelegation : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (localBuildingBylawSupervisor ∧ delegationInEffect ∧
    buildingCoveredByDelegation)

/-- E-1.1 s. 8. Residual inspector route. -/
def residualBuildingInspector (appointedUnderI13_01 publicInspectorRoute municipalInspectorRoute :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointedUnderI13_01 ∧ ¬ publicInspectorRoute ∧ ¬
    municipalInspectorRoute)

/-- E-1.1 s. 9. Conforming plans and written certificates by retained architect or engineer. -/
def professionalCertificationComplies (preparedConformingPlans certifiedPlansToOwnerBeforeWork
    supervisedWork certifiedWorkToOwnerWithin30Days : Prop) (verifiedHistoricalApplicability :
    Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (preparedConformingPlans ∧ certifiedPlansToOwnerBeforeWork ∧
    (supervisedWork → certifiedWorkToOwnerWithin30Days))

/-- E-1.1 s. 10. Contractor conformity and different written certificates to the owner by delivery,
    according to professional involvement. -/
def contractorCertificationComplies (conformingWork professionalPreparedPlans
    professionalSupervised certifiedRegulatoryConformityByDelivery
    certifiedPlansConformityByDelivery : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (conformingWork ∧ (¬ professionalPreparedPlans →
    certifiedRegulatoryConformityByDelivery) ∧ (professionalPreparedPlans ∧ ¬
    professionalSupervised → certifiedPlansConformityByDelivery))

/-- E-1.1 s. 11. New public building owner duties. -/
def newPublicBuildingOwnerComplies (regulatoryCompliance requiredCertificates inspectionRequest
    producedCertificates : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (regulatoryCompliance ∧ requiredCertificates ∧
    (inspectionRequest → producedCertificates))

/-- E-1.1 s. 12. Inspector copy request within two years after delivery. -/
def certificateCopyRequired (personUnderSection9Or10 nonPublicBuilding inspectorRequested
    withinTwoYearsAfterDelivery : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (personUnderSection9Or10 ∧ nonPublicBuilding ∧
    inspectorRequested ∧ withinTwoYearsAfterDelivery)

/-- E-1.1 s. 13. Residential exception to sections 9 and 10 where permitted by regulation. -/
def alternateResidentialSpecificationsAvailable (naturalPerson
    constructionForExclusiveResidentialUse regulationPermits : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (naturalPerson ∧ constructionForExclusiveResidentialUse ∧
    regulationPermits)

/-- E-1.1 s. 14. Regulatory conformity condition for delegated municipal permit issuance. -/
def delegatedMunicipalPermitConformityRequired (municipalityDelegated bylawProvidesBuildingPermits
    : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalityDelegated ∧ bylawProvidesBuildingPermits)

/-- E-1.1 s. 15. Prescribed contents and copy duty for persons under sections 9–11. -/
def plansAndSpecificationsDutiesComply (regulationRequiresInformation prescribedInformationIncluded
    coveredPersonReceivedInspectorRequest suppliedPlansAndSpecifications : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((regulationRequiresInformation →
    prescribedInformationIncluded) ∧ (coveredPersonReceivedInspectorRequest →
    suppliedPlansAndSpecifications))

/-- E-1.1 s. 16. Draft publication, 45-day period and effective publication or later date. -/
def regulationPublicationProcedure (draftPublishedWithNotice prescribed45DayPeriodElapsed
    applicableAdoptionPublicationCompleted laterFixedDateReachedIfAny : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (draftPublishedWithNotice ∧ prescribed45DayPeriodElapsed ∧
    applicableAdoptionPublicationCompleted ∧ laterFixedDateReachedIfAny)

/-- E-1.1 s. 17. Archived joint recommendation requirement. -/
def recommendationsForRegulation (naturalResourcesAndWildlifeRecommended labourRecommended : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (naturalResourcesAndWildlifeRecommended ∧ labourRecommended)

/-- E-1.1 s. 18. Discretionary alternative standards or measures. -/
def alternativeMeasuresAuthorizationAvailable (energyConservationAtLeastEquivalent
    demonstratedToMinister ministerialConditionsSatisfied : Prop) (verifiedHistoricalApplicability
    : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (energyConservationAtLeastEquivalent ∧ demonstratedToMinister ∧
    ministerialConditionsSatisfied)

/-- E-1.1 s. 19. Statutory floor for municipal by-laws. -/
def municipalEnergyBylawMeetsFloor (municipalStandardsAtLeastRegulatory : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalStandardsAtLeastRegulatory)

/-- E-1.1 s. 20. Prohibited interference. -/
def inspectionInterference (hinderedInspector misledByConcealmentOrFalseDeclaration
    refusedLawfullyRequiredMaterial concealedOrDestroyedRelevantDocument : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (hinderedInspector ∨ misledByConcealmentOrFalseDeclaration ∨
    refusedLawfullyRequiredMaterial ∨ concealedOrDestroyedRelevantDocument)

/-- E-1.1 s. 21. First and later conviction ranges. -/
def contraventionFine (dollars : Nat) (repeatConviction : Bool) (contravenedActOrRegulation : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (contravenedActOrRegulation ∧ (if repeatConviction then 700 ≤
    dollars ∧ dollars ≤ 4250 else 325 ≤ dollars ∧ dollars ≤ 700))

/-- E-1.1 s. 22. Bar before specified corrective period expires. -/
def correctionPeriodBarsProceedings (inspectorIdentifiedNonconformity
    fixedCorrectionTimeStillRunning : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorIdentifiedNonconformity ∧
    fixedCorrectionTimeStillRunning)

/-- E-1.1 s. 23. Municipal institution of penal proceedings. -/
def municipalPenalProceedingsAuthorized (delegatedMunicipality section7Applies coveredOffence :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (delegatedMunicipality ∧ section7Applies ∧ coveredOffence)

/-- E-1.1 s. 24. Both limitation periods. -/
def penalProceedingWithinTime (withinOneYearOfProsecutorKnowledge noMoreThanFiveYearsFromCommission
    : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinOneYearOfProsecutorKnowledge ∧
    noMoreThanFiveYearsFromCommission)

end QuebecLaw.HistoricalBuildingEnergy.Provisions001To028
