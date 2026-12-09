namespace QuebecLaw.ConstructionLabour

inductive Section19Text where
  | french
  | english

/-- Categorical predicates are supplied from the governing definitions and work records. -/
inductive ConstructionScopeExclusion where
  | agriculturalOperation
  | agriculturalGreenhouse (qualifyingRegularEmployee : Bool)
  | maintenanceOrRepair (directlyHiredByNonprofessionalEmployer permanentOrTemporaryReplacement : Bool)
  | municipalInfrastructure (municipalOrMetropolitanCommunityEmployee : Bool)
  | directlyRelatedMineConstruction (miningUndertakingEmployee : Bool)
  | tailingsFacility
  | directlyRelatedForestryConstruction (forestryUndertakingEmployee : Bool)
  | forestRoad (coveredByRegulation regulatoryConditionsMet : Bool)
  | powerTransmissionLine (hydroQuebecEmployee : Bool)
  | publicSectorMaintenanceRenovationRepairOrAlteration
      (coveredEmployer directlyHired permanentOrTemporaryReplacement : Bool)
  | occupiedDwellingWorkOrAccessoryGarageOrShed (naturalPerson ownAccount
      personalAndStrictlyNonprofit : Bool)
  | specifiedSingleFamilyDwellingWork (singleFamily detached performerQualifies : Bool)
  | bulkTransport (registeredHeavyVehicleOperator onlyTruckEntered qualifyingDriver : Bool)
  | pavementMarkingOnRoad
  | originalArtProductionRestorationOrIntegration
      (regularEmployeeOfProfessionalEmployer recognizedArtistOrRestorerMember : Bool)
  | volunteerWork (coveredByRegulation regulatoryConditionsMet : Bool)

def section19ExclusionApplies (sourceText : Section19Text) (exclusion : ConstructionScopeExclusion) :
    Bool :=
  match exclusion with
  | .agriculturalOperation | .tailingsFacility | .pavementMarkingOnRoad => true
  | .agriculturalGreenhouse qualifies | .municipalInfrastructure qualifies |
      .directlyRelatedMineConstruction qualifies | .directlyRelatedForestryConstruction qualifies |
      .powerTransmissionLine qualifies => qualifies
  | .maintenanceOrRepair directlyHired permanentOrReplacement =>
      directlyHired && permanentOrReplacement
  | .forestRoad covered conditions | .volunteerWork covered conditions => covered && conditions
  | .publicSectorMaintenanceRenovationRepairOrAlteration covered directlyHired permanentOrReplacement =>
      covered && directlyHired && permanentOrReplacement
  | .occupiedDwellingWorkOrAccessoryGarageOrShed naturalPerson ownAccount nonprofit =>
      naturalPerson && ownAccount && nonprofit
  | .specifiedSingleFamilyDwellingWork singleFamily detached performerQualifies =>
      singleFamily && performerQualifies && match sourceText with
      | .french => detached
      | .english => true
  | .bulkTransport registered onlyTruck qualifyingDriver => registered && onlyTruck && qualifyingDriver
  | .originalArtProductionRestorationOrIntegration regularEmployee qualifiedMember =>
      !regularEmployee && qualifiedMember

def section19ActApplies (sourceText : Section19Text) (constructionIndustryEmployerOrEmployee : Bool)
    (applicableWorkCategories : List ConstructionScopeExclusion) : Bool :=
  constructionIndustryEmployerOrEmployee &&
    !(applicableWorkCategories.any (section19ExclusionApplies sourceText))

def section19RestorerRecognitionRequiresCultureMinisterConsultation : Bool := true

def section19RecognizedRestorersAssociationNameMustBePublished : Bool := true

def section19IndependentContractorDeemedEmployer : Bool := true

inductive IndependentConstructionContractorCategory where
  | heavyEquipment
  | excavationAndEarthwork
  | other

def section19EquipmentOrExcavationContractor (category : IndependentConstructionContractorCategory) :
    Bool :=
  match category with
  | .heavyEquipment | .excavationAndEarthwork => true
  | .other => false

def section19ContractorHiringAllowed (category : IndependentConstructionContractorCategory)
    (professionalEmployer workIsMaintenanceRepairOrMinorRenovation : Bool) : Bool :=
  section19EquipmentOrExcavationContractor category ||
    (!professionalEmployer && workIsMaintenanceRepairOrMinorRenovation)

def section19SimultaneousSameSiteLimitMet (professionalEmployer : Bool)
    (maintenanceRepairAndMinorRenovationContractors : List IndependentConstructionContractorCategory) :
    Bool :=
  professionalEmployer ||
    decide ((maintenanceRepairAndMinorRenovationContractors.filter
      (fun category => !section19EquipmentOrExcavationContractor category)).length ≤ 1)

def section19ContractorHourlyRemunerationDemandMeetsFloor
    (amountDemanded similarEmployeeCashPay similarEmployeePecuniaryBenefitsExcludingComplementaryPlan :
      Nat) : Bool :=
  decide (similarEmployeeCashPay + similarEmployeePecuniaryBenefitsExcludingComplementaryPlan ≤
    amountDemanded)

def section19ConstructionContractorAttestationComplies
    (membershipAttestationInPossession : Bool) : Bool :=
  membershipAttestationInPossession

inductive ConstructionRepresentativeQualification where
  | directorOfLegalPerson
  | legalPersonShareholder (votingShares : Nat)
  | partnerOfPartnership
  | other

def section19_1MayPersonallyRepresentForConstruction
    (qualification : ConstructionRepresentativeQualification)
    (designatedWithCommission designationRegulationComplied
      onlyDesignatedRepresentative employedByDesignatingEntity : Bool) : Bool :=
  designatedWithCommission && designationRegulationComplied && onlyDesignatedRepresentative &&
    !employedByDesignatingEntity && match qualification with
    | .directorOfLegalPerson | .partnerOfPartnership => true
    | .legalPersonShareholder votingShares => decide (0 < votingShares)
    | .other => false

def section19_1DeemedEmployee (personallyWorksForEntity designatedRepresentative : Bool) : Bool :=
  personallyWorksForEntity && !designatedRepresentative

def section19_1RepresentativeDeemedEmployerForSections85_5And85_6 : Bool := true

inductive ConstructionWorkerCapacity where
  | employer
  | employee
  | independentContractor
  | section19_1DesignatedRepresentative

def section19_2ConstructionWorkCapacityAllowed (capacity : Option ConstructionWorkerCapacity) :
    Bool :=
  capacity.isSome

def section20RegulatoryAuthority (caseWithinSection1ParagraphFSecondParagraph : Bool) : Bool :=
  caseWithinSection1ParagraphFSecondParagraph

def section20_1KahnawakeAgreementEligible (governmentAndCouncilRepresentedMohawks
    subjectWithinAct providesSpecialPlan requiresSimilarStandards : Bool) : Bool :=
  governmentAndCouncilRepresentedMohawks && subjectWithinAct && providesSpecialPlan &&
    requiresSimilarStandards

def section20_2AgreementOverridesConflict
    (qualifyingAgreement conflictingStatutoryProvision agreementProvidesOtherwise : Bool) : Bool :=
  qualifyingAgreement && conflictingStatutoryProvision && !agreementProvidesOtherwise

def section20_3ImplementingRegulationAuthorized
    (measureNecessary priorConcurrenceOfCouncilRepresentedMohawks : Bool) : Bool :=
  measureNecessary && priorConcurrenceOfCouncilRepresentedMohawks

inductive KahnawakeAssemblyTablingClock where
  | fromSignature (days : Nat)
  | fromResumption (days : Nat)

def section20_4TablingTimely (clock : KahnawakeAssemblyTablingClock) : Bool :=
  match clock with
  | .fromSignature days | .fromResumption days => decide (days ≤ 30)

def section20_4CommitteeMustExamine
    (section20_1AgreementOrSection20_3Regulation : Bool) : Bool :=
  section20_1AgreementOrSection20_3Regulation

def section20_5InitialPostingComplies
    (labourMinistry executiveCouncilMinistry commission : Bool) (postingDay effectiveDay : Nat) :
    Bool :=
  labourMinistry && executiveCouncilMinistry && commission && decide (postingDay ≤ effectiveDay)

def section20_5MinimumYearsPostedAfterCessation : Nat := 5

def section20_6CommissionMayMakeAdministrativeAgreement
    (withMohawkCouncil facilitatesSection20_1Agreement : Bool) : Bool :=
  withMohawkCouncil && facilitatesSection20_1Agreement

inductive ConstructionInterpretationSource where
  | section1ParagraphsVThroughY
  | section19
  | section20Regulation

def section21InterpretationReferralRequired (_source : ConstructionInterpretationSource)
    (interpretationOrApplicationDifficulty : Bool) : Bool :=
  interpretationOrApplicationDifficulty

def section21TribunalHearsJurisdictionConflict
    (tradeOrOccupationConflict applicationByInterestedParty : Bool) : Bool :=
  tradeOrOccupationConflict && applicationByInterestedParty

def section21DecisionBindsForWorkAssignment
    (partyOrEmployeeAssociationPartyToConflict similarWork : Bool) : Bool :=
  partyOrEmployeeAssociationPartyToConflict && similarWork

def section21NoticeRequirementMet (copyOfOriginatingPleadingValidlySentToCommission : Bool) :
    Bool :=
  copyOfOriginatingPleadingValidlySentToCommission

end QuebecLaw.ConstructionLabour
