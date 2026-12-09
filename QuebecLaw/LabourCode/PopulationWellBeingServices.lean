namespace QuebecLaw.LabourCode

inductive PopulationWellBeingLabourRelationsSector where
  | governmentDepartmentAgencyOrBody (staffAppointedUnderPublicServiceAct : Bool)
  | institutionUnderSection111_2Paragraph2
  | other

def section111_22_2ChapterApplies : PopulationWellBeingLabourRelationsSector → Bool
  | .governmentDepartmentAgencyOrBody underPublicServiceAct => !underPublicServiceAct
  | .institutionUnderSection111_2Paragraph2 => false
  | .other => true

inductive PopulationSecurityInterest where
  | social
  | economic
  | environmental

def section111_22_3QualifyingService (_interest : PopulationSecurityInterest)
    (minimallyRequiredToPreventDisproportionateImpactOnPopulation : Bool) : Bool :=
  minimallyRequiredToPreventDisproportionateImpactOnPopulation

def section111_22_4GovernmentMayDesignate
    (certifiedAssociation employer beforeCollectiveAgreementOrEquivalentFiled : Bool) : Bool :=
  certifiedAssociation && employer && beforeCollectiveAgreementOrEquivalentFiled

def section111_22_4OrderEffective
    (governmentDesignationOrderMade collectiveAgreementOrEquivalentFiled : Bool) : Bool :=
  governmentDesignationOrderMade && !collectiveAgreementOrEquivalentFiled

def section111_22_4OrderNotificationComplete (partiesNotified tribunalNotified : Bool) : Bool :=
  partiesNotified && tribunalNotified

def section111_22_5RequestAvailable
    (applicationByDesignatedParty designationOrderEffective rightToStrikeOrLockoutAcquired : Bool) :
    Bool :=
  applicationByDesignatedParty && designationOrderEffective && rightToStrikeOrLockoutAcquired

def section111_22_5TribunalMayOrderMaintenance
    (qualifyingRequest partiesGivenOpportunityToSubmitViews : Bool) : Bool :=
  qualifyingRequest && partiesGivenOpportunityToSubmitViews

def section111_22_6DecisionApplies
    (maintenanceDecisionMade currentStageIsTheNegotiationStageCoveredByDecision : Bool) : Bool :=
  maintenanceDecisionMade && currentStageIsTheNegotiationStageCoveredByDecision

def section111_22_7NegotiationWithinWindow
    (partiesNotifiedOfMaintenanceDecision : Bool) (clearWorkingDaysAfterNotice : Nat) : Bool :=
  partiesNotifiedOfMaintenanceDecision && decide (clearWorkingDaysAfterNotice ≤ 7)

inductive PopulationWellBeingEducationOrChildcareEmployer where
  | schoolServiceCentre
  | schoolBoard
  | college
  | childcareCentre

def section111_22_7NegotiationParametersMayBeUsed
    (_employer : PopulationWellBeingEducationOrChildcareEmployer)
    (certifiedAssociationIsNegotiating agreedByAssociationOrItsGroup
      agreedByEmployerOrItsRepresentative : Bool) : Bool :=
  certifiedAssociationIsNegotiating && agreedByAssociationOrItsGroup &&
    agreedByEmployerOrItsRepresentative

def section111_22_7AgreementForApprovalComplies
    (agreementReached forwardedToTribunalForApprovalWithoutDelay : Bool) : Bool :=
  agreementReached && forwardedToTribunalForApprovalWithoutDelay

inductive NegotiationAssistantDesignationInitiative where
  | tribunalInitiative
  | requestOfEitherParty

def section111_22_7TribunalMayDesignateNegotiationAssistant
    (_initiative : NegotiationAssistantDesignationInitiative) : Bool := true

def section111_22_8SufficiencyAssessmentRequired (tribunalReceivedAgreement : Bool) : Bool :=
  tribunalReceivedAgreement

def section111_22_8AttendanceRequired (tribunalConvenedParties : Bool) : Bool :=
  tribunalConvenedParties

def section111_22_8TribunalMustDetermineServicesAndManner
    (tribunalReceivedAgreement tribunalFoundServicesInsufficient : Bool) : Bool :=
  tribunalReceivedAgreement && tribunalFoundServicesInsufficient

end QuebecLaw.LabourCode
