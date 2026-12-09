namespace QuebecLaw.OccupationalHealthAndSafety

def section1DefaultDefinitionsApply (contextIndicatesDifferentMeaning : Bool) : Bool :=
  !contextIndicatesDifferentMeaning

inductive Section1CrossReferencedTerm where
  | accident
  | administrativeLabourTribunal
  | certifiedAssociation
  | commission
  | fund
  | healthAndSafetyCommittee
  | healthAndSafetyRepresentative
  | inspector
  | jobSiteCommittee
  | minister
  | occupationalDisease
  | publicHealthDirector
  | regulation
  | sectorBasedAssociation
  deriving Repr, DecidableEq

def section1DefinitionReferences : Section1CrossReferencedTerm → List String
  | .accident | .occupationalDisease => ["A-3.001"]
  | .administrativeLabourTribunal => ["T-15.1"]
  | .certifiedAssociation => ["C-27"]
  | .commission => ["S-2.1 s. 137"]
  | .fund => ["S-2.1 s. 136.1"]
  | .healthAndSafetyCommittee => ["S-2.1 ss. 68, 68.1, 68.2, 82"]
  | .healthAndSafetyRepresentative => ["S-2.1 ss. 87, 87.1, 88, 88.1"]
  | .inspector => ["S-2.1 s. 177"]
  | .jobSiteCommittee => ["S-2.1 s. 204"]
  | .minister => ["S-2.1 s. 336"]
  | .publicHealthDirector => ["G-1.021", "S-4.2", "S-5"]
  | .regulation => ["S-2.1"]
  | .sectorBasedAssociation => ["S-2.1 ss. 98, 99"]

inductive Section1AgreementBasis where
  | individualWorkContract
  | collectiveAgreementUnderC_27OrR_20
  | otherWorkingConditionsAgreement
  | governmentRegulationGivingEffectToAgreement
  | other
  deriving Repr, DecidableEq

def section1IsAgreement (basis : Section1AgreementBasis) : Bool :=
  basis != .other

def section1IsDecree (underR_20Section1ParagraphH adoptedUnderD_2 : Bool) : Bool :=
  underR_20Section1ParagraphH || adoptedUnderD_2

inductive Section1ConstructionSiteBasis where
  | enumeratedBuildingOrCivilEngineeringWorkPerformedOnSite
  | preparatoryLandClearingOrEarthMoving
  | otherWorkDeterminedByRegulation
  | employerLodgingEatingOrRecreationForConstructionWorkers
  | other
  deriving Repr, DecidableEq

def section1IsConstructionSite (basis : Section1ConstructionSiteBasis) : Bool :=
  basis != .other

inductive Section1ContaminantKind where
  | solidLiquidOrGaseousMatter
  | microorganism
  | soundVibrationRadiationHeatOrOdor
  | combinationOfListedKinds
  | other
  deriving Repr, DecidableEq

def section1IsContaminant (kind : Section1ContaminantKind)
    (generatedByEnumeratedSource likelyToAlterWorkerHealthOrSafety : Bool) : Bool :=
  kind != .other && generatedByEnumeratedSource && likelyToAlterWorkerHealthOrSafety

def section1IsDangerousSubstance (substanceCharacteristicsDangerousToWorker hazardousProduct : Bool) :
    Bool :=
  substanceCharacteristicsDangerousToWorker || hazardousProduct

def section1IsHazardousProduct (productMixtureMaterialOrSubstanceGovernedBySubdivision5
    determinedByRegulationUnderAct : Bool) : Bool :=
  productMixtureMaterialOrSubstanceGovernedBySubdivision5 && determinedByRegulationUnderAct

def section1IsEmployer (engagesWorkersServicesUnderEmploymentOrApprenticeshipContract
    educationalInstitutionResponsibleForStudentsShadowingOrTraining : Bool) : Bool :=
  engagesWorkersServicesUnderEmploymentOrApprenticeshipContract ||
    educationalInstitutionResponsibleForStudentsShadowingOrTraining

def section1IsEmployersAssociation (qualifyingEmployerOrGroupOrganization
    economicInterestsAndCollectiveAgreementAssistanceObjects : Bool) : Bool :=
  qualifyingEmployerOrGroupOrganization && economicInterestsAndCollectiveAgreementAssistanceObjects

def section1IsEstablishment (qualifyingGroupedInstallationsOrStatutoryInclusion constructionSite
    privateLodgingFacilities : Bool) : Bool :=
  qualifyingGroupedInstallationsOrStatutoryInclusion && !constructionSite && !privateLodgingFacilities

inductive Section1OccupationalHealthRole where
  | occupationalHealthPhysician
  | nurse
  | ergonomist
  | occupationalHygienist
  | otherOccupationalHealthFunction
  | unrelated
  deriving Repr, DecidableEq

def section1IsOccupationalHealthProvider (role : Section1OccupationalHealthRole)
    (withinAuthorizedServiceOfferUnder109_1 : Bool) : Bool :=
  role != .unrelated && withinAuthorizedServiceOfferUnder109_1

def section1IsPrincipalContractor (onConstructionSite responsibleForAllWork : Bool) : Bool :=
  onConstructionSite && responsibleForAllWork

def section1IsRadiation (transmissionOfEnergyInParticlesOrElectromagneticWaves
    _producesIonsOnInteraction : Bool) : Bool :=
  transmissionOfEnergyInParticlesOrElectromagneticWaves

def section1IsSexualViolence (violenceTargetingSexualityOrDiversity otherUnwantedSexuallyConnotedMisconduct
    _repeated : Bool) : Bool :=
  violenceTargetingSexualityOrDiversity || otherUnwantedSexuallyConnotedMisconduct

def section1IsUnionAssociation (qualifyingWorkerGroupOrFederation
    memberEconomicSocialEducationalAndCollectiveBargainingObjects : Bool) : Bool :=
  qualifyingWorkerGroupOrFederation && memberEconomicSocialEducationalAndCollectiveBargainingObjects

inductive Section1WorkerRole where
  | ordinary
  | managerSuperintendentForemanOrEmployerAgent
  | directorOrOfficer (actsInRelationToOwnEmployer
      designatedByWorkersOrCertifiedAssociation : Bool)
  deriving Repr, DecidableEq

def section1IsWorker (performsWorkUnderEmploymentOrApprenticeshipContract
    studentUnderEducationalInstitutionResponsibilityInQualifyingPlacement : Bool)
    (role : Section1WorkerRole) : Bool :=
  (performsWorkUnderEmploymentOrApprenticeshipContract ||
    studentUnderEducationalInstitutionResponsibilityInQualifyingPlacement) &&
    match role with
    | .ordinary => true
    | .managerSuperintendentForemanOrEmployerAgent => false
    | .directorOrOfficer acts designated => acts && designated

def section1IsWorkplace (personMustBePresentByReasonOrInCourseOfWork : Bool) : Bool :=
  personMustBePresentByReasonOrInCourseOfWork

inductive Section2Participant where
  | worker
  | workersAssociation
  | employer
  | employersAssociation
  deriving Repr, DecidableEq

def section2Participants : List Section2Participant :=
  [.worker, .workersAssociation, .employer, .employersAssociation]

def section2ObjectMet (workerDangersToHealthSafetyPhysicalAndMentalWellBeingEliminatedAtSource :
    Bool) : Bool :=
  workerDangersToHealthSafetyPhysicalAndMentalWellBeingEliminatedAtSource

def section3SourceEliminationDutyCompliant (protectiveEquipmentProvidedAsNeeded
    reducedEliminationEffortBecauseOfEquipment : Bool) : Bool :=
  !protectiveEquipmentProvidedAsNeeded || !reducedEliminationEffortBecauseOfEquipment

def section4AgreementOrDecreeTermAbsolutelyNull (derogatesFromAct
    moreFavourableForWorkersHealthSafetyOrWellBeing qualifyingBeneficiary : Bool) : Bool :=
  derogatesFromAct && !(moreFavourableForWorkersHealthSafetyOrWellBeing && qualifyingBeneficiary)

inductive Section5ProtectedRightSource where
  | collectiveAgreement
  | act
  | regulation
  | decree
  | orderInCouncilOrOtherOrder
  deriving Repr, DecidableEq

def section5ConstructionBarApplies (_source : Section5ProtectedRightSource)
    (limitsRightOfWorkerOrCertifiedAssociation : Bool) : Bool :=
  limitsRightOfWorkerOrCertifiedAssociation

def section5_1TeleworkProvisionApplies (teleworkerOrEmployer
    incompatibleProvision : Bool) : Bool :=
  teleworkerOrEmployer && !incompatibleProvision

inductive Section6Entity where
  | government
  | department
  | stateMandataryAgency
  | other
  deriving Repr, DecidableEq

def section6GovernmentCoverage (entity : Section6Entity) : Bool :=
  entity != .other

structure Section7SelfEmployedWork where
  selfEmployedNaturalPerson : Bool
  forAnotherPerson : Bool
  withoutAssistanceOfWorkers : Bool
  workplaceWhereWorkersPresent : Bool
  deriving Repr

def section7WorkerAndSpecifiedEmployerObligationsApply (work : Section7SelfEmployedWork) : Bool :=
  work.selfEmployedNaturalPerson && work.forAnotherPerson &&
    work.withoutAssistanceOfWorkers && work.workplaceWhereWorkersPresent

inductive Section7EmployerObligationSubject where
  | products
  | processes
  | equipment
  | materials
  | contaminants
  | dangerousSubstances
  deriving Repr, DecidableEq

def section7EmployerObligationSubjects : List Section7EmployerObligationSubject :=
  [.products, .processes, .equipment, .materials, .contaminants, .dangerousSubstances]

inductive Section8Actor where
  | employer
  | personContemplatedByWorkerDefinitionParagraph1Or2
  | other
  deriving Repr, DecidableEq

def section8WorkerObligationsApply (actor : Section8Actor) (worksAtWorkplace : Bool) : Bool :=
  actor != .other && worksAtWorkplace

inductive Section8_0_1ExcludedProvision where
  | chapterVIII_1
  | section167
  | section170
  | section172
  | section173
  | other
  deriving Repr, DecidableEq

def section8_0_1NonApplication (labourStandardsOrPayEquityAct : Bool)
    (provision : Section8_0_1ExcludedProvision) : Bool :=
  labourStandardsOrPayEquityAct && provision != .other

def section8_1OccupationalHealthRulesPrevail (inconsistentOffHighwayVehicleActOrRegulation : Bool) :
    Bool :=
  inconsistentOffHighwayVehicleActOrRegulation

def section8_2SpecialPlanAgreementConditions (subjectWithinAct governmentalAgreementWithMohawksOfKahnawake
    representedByMohawkCouncil providesSpecialPlan similarStandardsEnsured : Bool) : Bool :=
  subjectWithinAct && governmentalAgreementWithMohawksOfKahnawake && representedByMohawkCouncil &&
    providesSpecialPlan && similarStandardsEnsured

def section8_3AgreementPrevails (agreementUnder8_2 conflictingActProvision
    agreementProvidesOtherwise : Bool) : Bool :=
  agreementUnder8_2 && conflictingActProvision && !agreementProvidesOtherwise

def section8_4GovernmentMayRegulate (measureNecessaryToCarryOutDivision
    priorConcurrenceThroughMohawkCouncilOfKahnawake : Bool) : Bool :=
  measureNecessaryToCarryOutDivision && priorConcurrenceThroughMohawkCouncilOfKahnawake

inductive Section8_5TablingTrigger where
  | signatureWhileAssemblySitting
  | resumptionIfNotSitting
  deriving Repr, DecidableEq

def section8_5TablingTimely (_trigger : Section8_5TablingTrigger) (daysAfterTrigger : Nat) :
    Bool :=
  decide (daysAfterTrigger ≤ 30)

def section8_5CommitteeMustExamine (agreementUnder8_2OrRegulationUnder8_4FirstParagraph : Bool) :
    Bool :=
  agreementUnder8_2OrRegulationUnder8_4FirstParagraph

def section8_6PostingCompliant (postedOnAllThreeRequiredWebsitesByEntryIntoForce
    ceasedToHaveEffect remainedPostedFiveYearsAfterCessation : Bool) : Bool :=
  postedOnAllThreeRequiredWebsitesByEntryIntoForce &&
    (!ceasedToHaveEffect || remainedPostedFiveYearsAfterCessation)

def section8_7CommissionMayEnterAdministrativeAgreement (withMohawkCouncilOfKahnawake
    facilitatesAgreementUnder8_2 : Bool) : Bool :=
  withMohawkCouncilOfKahnawake && facilitatesAgreementUnder8_2

end QuebecLaw.OccupationalHealthAndSafety
