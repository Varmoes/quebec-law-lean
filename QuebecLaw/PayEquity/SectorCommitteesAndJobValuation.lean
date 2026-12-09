namespace QuebecLaw.PayEquity.SectorCommitteesAndJobValuation

inductive SectorSponsor where
  | jointSectorAssociation
  | employersAndEmployeesAssociations
  | parityCommittee
  | otherGroup (recognizedByCommission : Bool)

/-- Section 44: a qualifying sponsor may form a committee with Commission approval. -/
def mayFormSectorCommittee (sponsor : SectorSponsor) (approvedByCommission : Prop) : Prop :=
  approvedByCommission ∧ match sponsor with
  | .otherGroup recognized => recognized = true
  | _ => True

/-- Section 45: representation is equal and the Commission owes assistance. -/
def equalRepresentation (employerRepresentatives employeeRepresentatives : Nat) : Prop :=
  employerRepresentatives = employeeRepresentatives

def commissionMustAssist (isSectorCommittee : Prop) : Prop := isSectorCommittee

inductive EnterpriseActor where
  | committee | employer
  deriving DecidableEq

def responsibleEnterpriseActor (committeeExists : Bool) : EnterpriseActor :=
  if committeeExists then .committee else .employer

structure SectorPlanWork where
  identifiesMajorPredominantlyFemaleAndMaleClasses : Prop
  describesValuationMethodAndTools : Prop
  developsValuationProcedure : Prop
  allDevelopedElementsNondiscriminatory : Prop

/-- Section 46: sector committees support the enterprise actor through three required elements. -/
def compliantSectorPlanWork (facts : SectorPlanWork) : Prop :=
  facts.identifiesMajorPredominantlyFemaleAndMaleClasses ∧
    facts.describesValuationMethodAndTools ∧ facts.developsValuationProcedure ∧
    facts.allDevelopedElementsNondiscriminatory

def mayDevelopAdditionalElement (relatesToPayEquityPlan nondiscriminatory : Prop) : Prop :=
  relatesToPayEquityPlan ∧ nondiscriminatory

/-- Section 46.1: sector-developed elements may be submitted, and approval bars remedies before the Commission. -/
def maySubmitSectorElementForApproval (developedUnderSection46 : Prop) : Prop :=
  developedUnderSection46

def remedyBeforeCommissionBarred (developedUnderSection46 approvedByCommission : Prop) : Prop :=
  developedUnderSection46 ∧ approvedByCommission

/-- Section 46.2: send documents to the applicable recipients and identify approved elements. -/
def compliantSectorDocumentTransmission
    (enterpriseCommitteeExists sentToCommittee sentToEmployer sentToApplicableSection32Associations
    anyElementsApproved noticeIdentifiesApprovedElements : Prop) : Prop :=
  (enterpriseCommitteeExists → sentToCommittee) ∧
    (¬enterpriseCommitteeExists → sentToEmployer ∧ sentToApplicableSection32Associations) ∧
    (anyElementsApproved → noticeIdentifiesApprovedElements)

/-- Section 47: permitted uses in the sector leave other plan requirements applicable. -/
def sectorElementsMayBeUsed
    (developedUnderSection46 enterpriseWithinSector forAdjustment forPlan : Prop) : Prop :=
  developedUnderSection46 ∧ enterpriseWithinSector ∧ (forAdjustment ∨ forPlan)

def completedPlanUsingSectorElements (allOtherActRequirementsMet : Prop) : Prop :=
  allOtherActRequirementsMet

/-- Section 48: the requesting party depends on whether there is an enterprise committee. -/
def commissionMustFurnishApprovedDocuments
    (developedUnderSection46 approvedByCommission committeeExists
    committeeRequest employerRequest section32AssociationRequest : Prop) : Prop :=
  developedUnderSection46 ∧ approvedByCommission ∧
    ((committeeExists ∧ committeeRequest) ∨
      (¬committeeExists ∧ (employerRequest ∨ section32AssociationRequest)))

structure PayEquityPlanContents where
  femaleAndMaleClassesIdentified : Prop
  methodAndToolsDescribed : Prop
  valuationProcedureDeveloped : Prop
  classesValued : Prop
  classesCompared : Prop
  compensationDifferencesEstimated : Prop
  requiredAdjustmentsDetermined : Prop
  paymentTermsIncluded : Prop

/-- Section 50: required identification, method, procedures, comparison and payment terms. -/
def completePlanContents (facts : PayEquityPlanContents) : Prop :=
  facts.femaleAndMaleClassesIdentified ∧ facts.methodAndToolsDescribed ∧
    facts.valuationProcedureDeveloped ∧ facts.classesValued ∧ facts.classesCompared ∧
    facts.compensationDifferencesEstimated ∧ facts.requiredAdjustmentsDetermined ∧
    facts.paymentTermsIncluded

/-- Section 51: the employer must ensure neutrality of elements and their application. -/
def employerEnsuresPlanNeutrality (allElementsNondiscriminatory applicationNondiscriminatory : Prop) :
    Prop :=
  allElementsNondiscriminatory ∧ applicationNondiscriminatory

/-- Section 52: use all predominantly male enterprise classes when a plan lacks any and multiple plans exist. -/
def enterpriseWideComparisonRequired (numberOfPlans : Nat) (planIdentifiesMaleClass : Prop) :
    Prop :=
  1 < numberOfPlans ∧ ¬planIdentifiesMaleClass

/-- Section 53: classification belongs to the committee, or to the employer in its absence. -/
def classIdentificationActor := responsibleEnterpriseActor

/-- Section 54: the common features required when grouping occupied positions. -/
def mustGroupPositions (occupiedByEmployees similarDutiesOrResponsibilities similarQualifications
    commonRateOrScale : Prop) : Prop :=
  occupiedByEmployees ∧ similarDutiesOrResponsibilities ∧ similarQualifications ∧ commonRateOrScale

def eligibleClassSize (positions : Nat) : Prop := 0 < positions

inductive CompensationBasis where
  | fixedRate (amount : Nat)
  | scale (maximum : Nat)

def classRemuneration : CompensationBasis → Nat
  | .fixedRate rate => rate
  | .scale maximum => maximum

/-- Section 55: inclusive 60% test on a nonempty job class. -/
def meetsSixtyPercent (membersOfConsideredSex total : Nat) : Prop :=
  0 < total ∧ membersOfConsideredSex ≤ total ∧ 60 * total ≤ 100 * membersOfConsideredSex

def mayClassifyAsPredominant (stereotypicallyAssociated representationGapSignificant
    historicalRepresentationShowsPredominance : Prop) (membersOfConsideredSex total : Nat) :
    Prop :=
  stereotypicallyAssociated ∨ meetsSixtyPercent membersOfConsideredSex total ∨
    representationGapSignificant ∨ historicalRepresentationShowsPredominance

/-- Section 56: cross-class comparison and visibility of traits of both groups. -/
def compliantComparisonMethod (allowsComparison highlightsFemaleClassTraits highlightsMaleClassTraits :
    Prop) : Prop :=
  allowsComparison ∧ highlightsFemaleClassTraits ∧ highlightsMaleClassTraits

/-- Section 57: four factors are required for each job class. -/
def accountsForRequiredFactors (qualifications responsibilities effort workingConditions : Prop) :
    Prop :=
  qualifications ∧ responsibilities ∧ effort ∧ workingConditions

/-- Sections 58–60 assign all three evaluation responsibilities to the same enterprise actor. -/
def valuationToolsAndProcedureActor := responsibleEnterpriseActor

def jobClassValuationActor := responsibleEnterpriseActor

def compensationComparisonActor := responsibleEnterpriseActor

def compliantValuationPreparation (toolsSelected procedureDevised : Prop) : Prop :=
  toolsSelected ∧ procedureDevised

def compliantClassValuation (allPredominantClassesValued selectedMethodUsed : Prop) : Prop :=
  allPredominantClassesValued ∧ selectedMethodUsed

def compliantCompensationComparison (comparesPredominantlyFemaleAndMaleClasses
    toEstimateCompensationDifferences : Prop) : Prop :=
  comparesPredominantlyFemaleAndMaleClasses ∧ toEstimateCompensationDifferences

end QuebecLaw.PayEquity.SectorCommitteesAndJobValuation
