namespace QuebecLaw.ProfessionalCode.GovernmentRegulationAndRadiology

/-- Section 183. Government may adopt regulation or amendment after qualifying Office recommendation and board failure to adopt. -/
def governmentSubstitutionAvailable
    (officeRecommendationUnderSection12 boardFailedToAdopt : Prop) : Prop :=
  officeRecommendationUnderSection12 ∧ boardFailedToAdopt

/-- Section 183.1. Government may list designations or name-associated expressions liable to mislead about membership or reserved activities. -/
def misleadingDesignationListAvailable
    (titleAbbreviationInitialOrNameAssociatedWords useByNonMember couldSuggestMembershipOrReservedPractice : Prop) : Prop :=
  titleAbbreviationInitialOrNameAssociatedWords ∧ useByNonMember ∧ couldSuggestMembershipOrReservedPractice

/-- Section 183.2. Government may prescribe when consensual risk-sharing contract clauses avoid prohibited professional liability limitation. -/
def riskSharingClauseException
    (consensualRiskSharing conditionsOfApplicableGovernmentRegulationMet : Prop) : Prop :=
  consensualRiskSharing ∧ conditionsOfApplicableGovernmentRegulationMet

/-- Section 184.1. Government may make a standard compulsory and specify whether the reference includes later amendments. -/
def governmentStandardCompulsory
    (authorizedRegulation governmentOrBodyStandard amendment referenceIncludesAmendments : Prop) : Prop :=
  authorizedRegulation ∧ governmentOrBodyStandard ∧ (amendment → referenceIncludesAmendments)

/-- Section 184.2. Tribunal procedural regulations serving the listed provisions must be submitted to Government. -/
def tribunalRegulationProcedureSatisfied
    (tribunalDeemsNecessaryForListedSections submittedToGovernment : Prop) : Prop :=
  tribunalDeemsNecessaryForListedSections ∧ submittedToGovernment

/-- Section 184.3. Office may regulate disciplinary procedure after consulting the Bureau and Council. -/
def disciplinaryProcedureRegulationGate
    (disciplinaryComplaintOrRequest bureauConsulted interprofessionalCouncilConsulted : Prop) : Prop :=
  disciplinaryComplaintOrRequest ∧ bureauConsulted ∧ interprofessionalCouncilConsulted

/-- Section 185. A professional practising radiology on living beings needs a permit unless within a lawful statutory exception. -/
def radiologyPermitRuleSatisfied
    (professionalPractisesOnLivingBeings exceptedProfessionActingLawfully holdsSection186Permit : Prop) : Prop :=
  professionalPractisesOnLivingBeings → (exceptedProfessionActingLawfully ∨ holdsSection186Permit)

/-- Section 186. Office sets permit standards by regulation with expert and profession-representative assistance. -/
def radiologyStandardsProcedureSatisfied
    (setsIssueAndHoldingStandardsByRegulation obtainsExpertAssistance includesInterestedProfessionRepresentatives : Prop) : Prop :=
  setsIssueAndHoldingStandardsByRegulation ∧ obtainsExpertAssistance ∧ includesInterestedProfessionRepresentatives

/-- Section 187. Order board issues permit to applicant member who meets Office standards. -/
def orderMustIssueRadiologyPermit
    (appliedToOwnOrderBoard fulfillsOfficeStandards : Prop) : Prop :=
  appliedToOwnOrderBoard ∧ fulfillsOfficeStandards

end QuebecLaw.ProfessionalCode.GovernmentRegulationAndRadiology
