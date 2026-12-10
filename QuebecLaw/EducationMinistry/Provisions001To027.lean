/-! Partial models for M-15 archive positions 1–27. -/

namespace QuebecLaw.EducationMinistry.Provisions001To027

/-- Section 1. Minister directs and administers department. -/
def ministerDirectsEducationDepartment (applies : Prop) (actorIsStatutorilyDesignatedMinister : Prop) : Prop :=
  applies ∧ (actorIsStatutorilyDesignatedMinister)

/-- Section 1.1. Fields in statutory text. -/
def functionWithinStatutoryFields (applies : Prop) (preschool elementary secondary recreation sports : Prop) : Prop :=
  applies ∧ (preschool ∨ elementary ∨ secondary ∨ recreation ∨ sports)

/-- Section 1.2. Policy development, proposal and implementation. -/
def policyFunctionsMet (applies : Prop) (withinMinisterCompetence devised proposedToGovernment coordinatedImplementation : Prop) : Prop :=
  applies ∧ (withinMinisterCompetence ∧ devised ∧ proposedToGovernment ∧ coordinatedImplementation)

/-- Section 1.3. Ministerial assistance subject to available authorized sums and terms. -/
def financialAssistancePower (applies : Prop) (forMinisterialDuties availableAppropriation ministerialConditionsMet : Prop) : Prop :=
  applies ∧ (forMinisterialDuties ∧ availableAppropriation ∧ ministerialConditionsMet)

/-- Section 2. Information collection for selection support under paragraph 8. -/
def internationalStudentInformationCollectionWithinDuty (applies : Prop) (necessaryForSelectionSupport takesEducationNetworkAndImmigrationGuidelinesIntoAccount : Prop) : Prop :=
  applies ∧ (necessaryForSelectionSupport ∧ takesEducationNetworkAndImmigrationGuidelinesIntoAccount)

/-- Section 2.1. Regulation for required collection and communication by covered bodies. -/
def internationalStudentRegulationAuthority (applies : Prop) (ministerialRegulation section6Body informationForSection2Paragraph8 : Prop) : Prop :=
  applies ∧ (ministerialRegulation ∧ section6Body ∧ informationForSection2Paragraph8)

/-- Section 3. Minister may commission useful or necessary studies or investigations. -/
def studyOrInvestigationMayBeCommissioned (applies : Prop) (ministerConsidersUsefulOrNecessary departmentActivities designatedPersonBodyOrCommittee : Prop) : Prop :=
  applies ∧ (ministerConsidersUsefulOrNecessary ∧ departmentActivities ∧ designatedPersonBodyOrCommittee)

/-- Section 3.1. Own portfolio or another minister's request permits paid distance education. -/
def paidDistanceEducationPermitted (applies : Prop) (paid distanceEducation ministerCompetence otherMinisterCompetence otherMinisterRequested : Prop) : Prop :=
  applies ∧ (paid ∧ distanceEducation ∧ (ministerCompetence ∨ (otherMinisterCompetence ∧ otherMinisterRequested)))

/-- Section 3.2. Sharing encouraged where educational pathways or efficiency would benefit. -/
def resourceSharingEncouraged (applies : Prop) (betweenEducationAndHigherEducationMinister supportsPathwaysOrResourceEfficiency : Prop) : Prop :=
  applies ∧ (betweenEducationAndHigherEducationMinister ∧ supportsPathwaysOrResourceEfficiency)

/-- Section 4. Annual ministerial report deadline using fiscal-year or resumption interval. -/
def ministerialReportTabledTimely (applies : Prop) (tabledInNationalAssembly annualDepartmentActivityReport assemblySitting : Prop) (monthsAfterYearEnd daysAfterResumption : Nat) : Prop :=
  applies ∧ (tabledInNationalAssembly ∧ annualDepartmentActivityReport ∧ ((assemblySitting ∧ monthsAfterYearEnd ≤ 6) ∨ (¬ assemblySitting ∧ daysAfterResumption ≤ 30)))

/-- Section 5. Expropriation authority and private institution exclusion. -/
def educationExpropriationAuthority (applies : Prop) (authorizedByGovernment conditionsMet forActPurposes propertyAtDisposalOfPrivateInstitution : Prop) : Prop :=
  applies ∧ (authorizedByGovernment ∧ conditionsMet ∧ forActPurposes ∧ ¬ propertyAtDisposalOfPrivateInstitution)

/-- Section 5.1. Listed departments must disclose request-specific necessary non-personal information. -/
def departmentMustCommunicateNonPersonalInformation (applies : Prop) (listedDepartment holdsRelatedInformation ministerRequested nonPersonal necessaryForSection2Duty : Prop) : Prop :=
  applies ∧ (listedDepartment ∧ holdsRelatedInformation ∧ ministerRequested ∧ nonPersonal ∧ necessaryForSection2Duty)

/-- Section 6. Five statutory classes for information management division. -/
def coveredEducationBody (applies : Prop) (schoolServiceCentre indigenousEducationActSchoolBoard coveredPrivateInstitution internationalAgreementProgram governmentAuthorizedSection5Institution : Prop) : Prop :=
  applies ∧ (schoolServiceCentre ∨ indigenousEducationActSchoolBoard ∨ coveredPrivateInstitution ∨ internationalAgreementProgram ∨ governmentAuthorizedSection5Institution)

/-- Section 6.1. Personal use limited to delegated authorization or responsibility for system. -/
def ministerMayUseHostedPersonalInformation (applies : Prop) (designatedSystem hostedPersonalInformation authorizedByDelegatedManager relatesToSystemResponsibility : Prop) : Prop :=
  applies ∧ (designatedSystem ∧ hostedPersonalInformation ∧ (authorizedByDelegatedManager ∨ relatesToSystemResponsibility))

/-- Section 6.2. Required system use with supplied conditions, plus mandatory non-directly identifying form when feasible. -/
def requiredSystemUseGate (applies : Prop) (designatedBody necessaryHeldInFunctions ministerialTermsMet : Prop) : Prop :=
  applies ∧ (designatedBody ∧ necessaryHeldInFunctions ∧ ministerialTermsMet)

/-- Section 6.2. Required system use with supplied conditions, plus mandatory non-directly identifying form when feasible. -/
def formWithoutDirectIdentificationRequired (applies : Prop) (coveredUseOrCommunication feasibleWithoutDirectIdentification : Prop) : Prop :=
  applies ∧ (coveredUseOrCommunication ∧ feasibleWithoutDirectIdentification)

/-- Section 6.3. Written agreement, and external audit after three years or on request. -/
def delegatedSystemManagementNeedsWrittenAgreement (applies : Prop) (delegatedOperationsWholeOrPart : Prop) : Prop :=
  applies ∧ (delegatedOperationsWholeOrPart)

/-- Section 6.3. Written agreement, and external audit after three years or on request. -/
def externalAuditRequired (applies : Prop) (coveredAgreement threeYearAnniversary ministerRequests : Prop) : Prop :=
  applies ∧ (coveredAgreement ∧ (threeYearAnniversary ∨ ministerRequests))

/-- Section 6.4. Assessment and Commission transmission before designation. -/
def systemDesignationPrivacyPrerequisiteMet (applies : Prop) (privacyAssessmentConducted assessmentSentToCommission completedBeforeDesignation : Prop) : Prop :=
  applies ∧ (privacyAssessmentConducted ∧ assessmentSentToCommission ∧ completedBeforeDesignation)

/-- Section 6.5. Governance rules, statutory framework and copy to Commission. -/
def hostedInformationGovernanceRulesCompliant (applies : Prop) (rulesDefined requiredFrameworkProvided copySentToCommission : Prop) : Prop :=
  applies ∧ (rulesDefined ∧ requiredFrameworkProvided ∧ copySentToCommission)

/-- Section 6.6. Compliance with appropriately notified demand, including repeat requests. -/
def formalDemandComplianceRequired (applies : Prop) (operationsManager formalDemandAppropriatelyNotified materialEnablesVerification reasonableSpecifiedTime : Prop) : Prop :=
  applies ∧ (operationsManager ∧ formalDemandAppropriatelyNotified ∧ materialEnablesVerification ∧ reasonableSpecifiedTime)

/-- Section 6.7. Delegated manager has section 6.8 authorization responsibility. -/
def actorResponsibleForAuthorizations (applies : Prop) (designatedGovernmentDigitalDataManagerForMinistry : Prop) : Prop :=
  applies ∧ (designatedGovernmentDigitalDataManagerForMinistry)

/-- Section 6.8. Written request and required necessity, purpose and safeguards. -/
def ministerApplicationMeetsRequirements (applies : Prop) (writtenToManager coveredPersonalInformation specifiedPurposes shownNecessaryForEducationStatutoryFunctions setsOutSecurityMeasures : Prop) : Prop :=
  applies ∧ (writtenToManager ∧ coveredPersonalInformation ∧ specifiedPurposes ∧ shownNecessaryForEducationStatutoryFunctions ∧ setsOutSecurityMeasures)

/-- Section 6.9. Authorization criteria, form restriction and written reasons. -/
def managerGrantRequirementsMet (applies : Prop) (section68CriteriaMet measuresSuitable feasibleWithoutDirectIdentification formRestrictionIncluded writtenReasons : Prop) : Prop :=
  applies ∧ (section68CriteriaMet ∧ measuresSuitable ∧ (feasibleWithoutDirectIdentification → formRestrictionIncluded) ∧ writtenReasons)

/-- Section 6.10. Covered body must send authorized information to Minister. -/
def bodyMustCommunicate (applies : Prop) (bodyHoldsInformation coveredByManagerAuthorization : Prop) : Prop :=
  applies ∧ (bodyHoldsInformation ∧ coveredByManagerAuthorization)

/-- Section 6.11. Upon request, identity of accessor, user or recipient and date and time. -/
def individualEntitledToAccessMetadata (applies : Prop) (requested concernsRequester hostedInformation wasAccessedUsedOrCommunicated : Prop) : Prop :=
  applies ∧ (requested ∧ concernsRequester ∧ hostedInformation ∧ wasAccessedUsedOrCommunicated)

/-- Section 6.12. Immediate discretionary revocation grounds. -/
def managerMayRevoke (applies : Prop) (existingAuthorization reasonableBeliefNoncompliantUse reasonableBeliefMeasuresOrConditionsNotMet reasonableBeliefProtectionCompromised : Prop) : Prop :=
  applies ∧ (existingAuthorization ∧ (reasonableBeliefNoncompliantUse ∨ reasonableBeliefMeasuresOrConditionsNotMet ∨ reasonableBeliefProtectionCompromised))

/-- Section 6.13. Expiry report and annual anniversary report for terms exceeding one year. -/
def ministryReportDue (applies : Prop) (authorizationExpires yearAnniversary termExceedsOneYear : Prop) : Prop :=
  applies ∧ (authorizationExpires ∨ (termExceedsOneYear ∧ yearAnniversary))

/-- Section 6.14. Register, compliant content and current publication. -/
def authorizationRegisterRequirements (applies : Prop) (managerKeepsRegister contentsCompliant ministerPublishesAndUpdates : Prop) : Prop :=
  applies ∧ (managerKeepsRegister ∧ contentsCompliant ∧ ministerPublishesAndUpdates)

end QuebecLaw.EducationMinistry.Provisions001To027
