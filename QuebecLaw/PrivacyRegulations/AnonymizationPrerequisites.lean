namespace QuebecLaw.PrivacyRegulations.AnonymizationPrerequisites

inductive OrganizationKind where
  | publicBody
  | enterpriseOperator
  | professionalOrder
  | other
  deriving DecidableEq

/-- Section 1. A professional order is covered to the extent provided by the Professional Code. -/
def organizationInScope (coveredByAccessAct coveredByPrivateSectorAct
    professionalCodeProvides : Prop) : OrganizationKind → Prop
  | .publicBody => coveredByAccessAct
  | .enterpriseOperator => coveredByPrivateSectorAct
  | .professionalOrder => professionalCodeProvides
  | .other => False

/-- Section 2. The statutory criteria describe inability to single out, link, or infer. -/
structure Criteria where
  canSingleOutPersonInDataset : Prop
  canLinkDatasetsAboutSamePerson : Prop
  canInferPersonalInformationFromOtherAvailableInformation : Prop

def Criteria.individualizationMet (c : Criteria) : Prop := ¬ c.canSingleOutPersonInDataset

def Criteria.correlationMet (c : Criteria) : Prop := ¬ c.canLinkDatasetsAboutSamePerson

def Criteria.inferenceMet (c : Criteria) : Prop :=
  ¬ c.canInferPersonalInformationFromOtherAvailableInformation

/-- Section 3. Select the parent statute that governs the proposed use. -/
inductive GoverningRule where
  | accessActSection73
  | privateSectorActSection23
  deriving DecidableEq

def purposeConforms (accessActSection73Met privateSectorActSection23Met : Prop) :
    GoverningRule → Prop
  | .accessActSection73 => accessActSection73Met
  | .privateSectorActSection23 => privateSectorActSection23Met

def initialPurposeCompliant (purposesEstablishedBeforeProcess applicableParentRuleMet : Prop) :
    Prop :=
  purposesEstablishedBeforeProcess ∧ applicableParentRuleMet

def changedPurposeCompliant (purposeDiffersFromInitiallyEstablished
    confirmedComplianceBeforeUse : Prop) : Prop :=
  purposeDiffersFromInitiallyEstablished → confirmedComplianceBeforeUse

/-- Section 4. The process takes place under competent supervision. -/
def supervisionCompliant (competentPersonSupervisesProcess : Prop) : Prop :=
  competentPersonSupervisesProcess

/-- Section 5. The preliminary assessment follows removal at the start of the process. -/
def preliminaryProcessCompliant (allDirectIdentifiersRemovedAtOutset
    preliminaryAssessmentPerformedAfterRemoval consideredIndividualization
    consideredCorrelation consideredInference consideredRiskFromOtherReasonablyAvailableInformation :
    Prop) : Prop :=
  allDirectIdentifiersRemovedAtOutset ∧ preliminaryAssessmentPerformedAfterRemoval ∧
    consideredIndividualization ∧ consideredCorrelation ∧ consideredInference ∧
    consideredRiskFromOtherReasonablyAvailableInformation

end QuebecLaw.PrivacyRegulations.AnonymizationPrerequisites
