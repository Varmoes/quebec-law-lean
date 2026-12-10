namespace QuebecLaw.InformationResourcesGovernance.Provisions068To100

/-- G-1.03, s. 22.1.1. -/
def informationSecurityRegulationContentCompliant
    (verifiedEditionApplicability : Prop) (applicationTermsForSections122To124Specified coveredBreachCommunicationGroundsAndProceduresSpecified safeguardsForPersonalInformationCommunicatedAbroadSpecified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicationTermsForSections122To124Specified ∧
    coveredBreachCommunicationGroundsAndProceduresSpecified ∧ safeguardsForPersonalInformationCommunicatedAbroadSpecified)

/-- G-1.03, s. 22.2. -/
def ministerPublicBodyComplianceAuditAvailable
    (verifiedEditionApplicability : Prop) (coveredPublicBody ministerConsidersAuditAdvisable : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPublicBody ∧ ministerConsidersAuditAdvisable)

/-- G-1.03, s. 22.3. -/
def auditedBodyProductionRequired
    (verifiedEditionApplicability : Prop) (bodyUnderAudit requestedByMinisterOrDesignatedAuditor documentsOrInformationConsideredNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (bodyUnderAudit ∧
    requestedByMinisterOrDesignatedAuditor ∧ documentsOrInformationConsideredNecessary)

/-- G-1.03, s. 22.4. -/
def jointAuditCorrectiveMeasuresAvailable
    (verifiedEditionApplicability : Prop) (auditedPublicBody ministersActJointly coveredCorrectiveFollowUpOrOtherMeasure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (auditedPublicBody ∧ ministersActJointly ∧ coveredCorrectiveFollowUpOrOtherMeasure)

/-- G-1.03, s. 22.4. The ministers may recommend suspension or termination to the
authority that authorizes the project or phase. -/
def jointProjectSuspensionOrTerminationRecommendationAvailable
    (verifiedEditionApplicability bothMinistersActJointly addressedToAuthorizingAuthority
      relatesToCoveredAuditedBodyProject : Prop) : Prop :=
  verifiedEditionApplicability ∧ bothMinistersActJointly ∧ addressedToAuthorizingAuthority ∧
    relatesToCoveredAuditedBodyProject

/-- G-1.03, s. 22.4. The responsible minister’s funding power requires a Treasury Board
recommendation and concerns all or part of the amount intended for the audited body. -/
def auditedBodyFundingRetentionOrCancellationAvailable
    (verifiedEditionApplicability responsibleMinister treasuryBoardRecommended
      amountIntendedForAuditedBody : Prop) : Prop :=
  verifiedEditionApplicability ∧ responsibleMinister ∧ treasuryBoardRecommended ∧
    amountIntendedForAuditedBody

/-- G-1.03, s. 40.1. -/
def ministerialRequirementsMayVaryByEntity
    (verifiedEditionApplicability : Prop) (elementDeterminedByMinisterUnderAct differentiationByPublicBodyOrApplicableGovernmentEnterprise : Prop) : Prop :=
  verifiedEditionApplicability ∧ (elementDeterminedByMinisterUnderAct ∧
    differentiationByPublicBodyOrApplicableGovernmentEnterprise)

/-- G-1.03, s. 41. -/
def transitionalChiefInformationOfficerContinues
    (verifiedEditionApplicability : Prop) (actingAsChiefInformationOfficerOn2011June12 appointedOrReplacedUnderAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (actingAsChiefInformationOfficerOn2011June12 ∧ ¬ appointedOrReplacedUnderAct)

/-- G-1.03, s. 42. -/
def firstSectoralInformationOfficerDesignated
    (verifiedEditionApplicability : Prop) (authorityInSection11BodyOn2011June12 dutiesMainlyInformationResources : Prop) : Prop :=
  verifiedEditionApplicability ∧ (authorityInSection11BodyOn2011June12 ∧ dutiesMainlyInformationResources)

/-- G-1.03, s. 43. -/
def transitionalSpendingProgramRequirementApplies
    (verifiedEditionApplicability : Prop) (coveredPublicBody : Prop) (daysFrom2011June13ToFiscalYearStart : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredPublicBody ∧ 90 < daysFrom2011June13ToFiscalYearStart)

/-- G-1.03, s. 44. -/
def projectAuthorizationTransitionExceptionApplies
    (verifiedEditionApplicability : Prop) (qualifyingInformationResourceProject inProgressOn2011June13 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingInformationResourceProject ∧ inProgressOn2011June13)

/-- G-1.03, s. 45. -/
def priorTreasuryDecisionContinues
    (verifiedEditionApplicability : Prop) (informationResourcesDecisionUnderA601Section66Or74 consistentWithActAndItsDirectivesOrPolicies replacedBySameSubjectDecisionUnderAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (informationResourcesDecisionUnderA601Section66Or74 ∧
    consistentWithActAndItsDirectivesOrPolicies ∧ ¬ replacedBySameSubjectDecisionUnderAct)

/-- G-1.03, s. 46. -/
def priorPublicBodyInformationPolicyContinues
    (verifiedEditionApplicability : Prop) (coveredSecurityAndManagementPolicyInForceOn2011June13 consistentWithActAndItsDirectivesOrPolicies : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSecurityAndManagementPolicyInForceOn2011June13 ∧
    consistentWithActAndItsDirectivesOrPolicies)

/-- G-1.03, s. 47. -/
def statutoryInformationResourcesReviewReportCycle (verifiedEditionApplicability : Prop) (yearsAfter2016June13 : Nat) : Prop :=
  verifiedEditionApplicability ∧ (yearsAfter2016June13 % 5 = 0)

/-- G-1.03, s. 47. Elapsed days are measured from the applicable ordinary or
Assembly-resumption tabling trigger. -/
def statutoryInformationResourcesReviewTabledTimely
    (verifiedEditionApplicability reportTabledInAssembly : Prop)
    (daysSinceApplicableTablingTrigger : Nat) : Prop :=
  verifiedEditionApplicability ∧ reportTabledInAssembly ∧ daysSinceApplicableTablingTrigger ≤ 30

/-- G-1.03, s. 47.1. -/
def informationResourcesActShortTitleAllowed (verifiedEditionApplicability : Prop) (english : Bool) (title : String) : Prop :=
  verifiedEditionApplicability ∧ (title = (if english then "Act respecting information resources" else "Loi sur les ressources informationnelles"))

/-- G-1.03, s. 48. -/
def informationResourcesActMinisterResponsible
    (verifiedEditionApplicability : Prop) (ministerOfCybersecurityAndDigitalTechnology : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerOfCybersecurityAndDigitalTechnology)

end QuebecLaw.InformationResourcesGovernance.Provisions068To100
