namespace QuebecLaw.HealthInformation.GovernanceCertificationAndProtection

/-- Section 87. Models expiry and qualifying anniversary report triggers. -/
def authorizationReportDue
    (atExpiry termLongerThanOneYear anniversary : Prop) : Prop :=
  atExpiry ∨ (termLongerThanOneYear ∧ anniversary)

/-- Section 88. Models the authority to regulate communication methods and procedure. -/
def ministerMayRegulateCommunication
    (ministerialRegulation procedureOrMeansUnderSubdivision : Prop) : Prop :=
  ministerialRegulation ∧ procedureOrMeansUnderSubdivision

/-- Section 89. Models the required register contents. -/
def authorizationRegisterComplies
    (allAuthorizedCommunications identities informationAndSources purposes
    termConditionsAndSecurity processingTimes : Prop) : Prop :=
  allAuthorizedCommunications ∧ identities ∧ informationAndSources ∧ purposes ∧
    termConditionsAndSecurity ∧ processingTimes

/-- Section 90. Models three commenced examples of ministerial regulatory subject matter. -/
def operativeGovernanceRuleTopic
    (bodyResponsibilities retentionAndDestruction technologyMaintenanceAndEvaluation : Prop) :
    Prop :=
  bodyResponsibilities ∨ retentionAndDestruction ∨ technologyMaintenanceAndEvaluation

/-- Section 91. Models annual researcher request reporting. -/
def researchReportComplies
    (publishedAnnually onDepartmentWebsite basedOn53And61Reports acceptedAndRefusedCounts
    processingTimes : Prop) : Prop :=
  publishedAnnually ∧ onDepartmentWebsite ∧ basedOn53And61Reports ∧ acceptedAndRefusedCounts ∧
    processingTimes

/-- Section 92. Models certification authority for a product or service covered by regulation. -/
def mayCertifyCoveredTechnology
    (coveredByRegulation ministerOrAuthorizedDelegate : Prop) : Prop :=
  coveredByRegulation ∧ ministerOrAuthorizedDelegate

/-- Section 93. Models prohibition where the regulation requires certification. -/
def noncertifiedTechnologyAcquisitionOrUseProhibited
    (regulationRequiresCertification acquiredOrUsedByBody certified : Prop) : Prop :=
  regulationRequiresCertification ∧ acquiredOrUsedByBody ∧ ¬ certified

/-- Section 94. Models the ongoing supplier duty during the contract. -/
def supplierOngoingCertificationDuty
    (certifiedTechnologySuppliedUnderBodyContract contractStillInTerm : Prop) : Prop :=
  certifiedTechnologySuppliedUnderBodyContract ∧ contractStillInTerm

/-- Section 95. Models the demand trigger even where documents were previously supplied. -/
def formalCertificationDemandTriggersCompliance
    (properDesignation appropriatelyNotified concernsVerification reasonableTimeSpecified
    eligibleSupplierOrBody : Prop) : Prop :=
  properDesignation ∧ appropriatelyNotified ∧ concernsVerification ∧ reasonableTimeSpecified ∧
    eligibleSupplierOrBody

/-- Section 96. Models the statutory publication requirement. -/
def certifiedTechnologyListPublicationComplies
    (containsCertifiedProductsAndServices publishedOnDepartmentWebsite : Prop) : Prop :=
  containsCertifiedProductsAndServices ∧ publishedOnDepartmentWebsite

/-- Section 97. Models the governance and approval gates for special rules. -/
def specialRulesComeIntoForce
    (networkOfficerDefinedRules consistentWithGovernanceRules cybersecurityMinisterApproved :
    Prop) : Prop :=
  networkOfficerDefinedRules ∧ consistentWithGovernanceRules ∧ cybersecurityMinisterApproved

/-- Section 98. Models the enforceable verification demand. -/
def formalSpecialRulesDemandTriggersCompliance
    (networkOfficerOrDelegate appropriatelyNotified concernsVerification reasonableTimeSpecified
    demandedOfBody : Prop) : Prop :=
  networkOfficerOrDelegate ∧ appropriatelyNotified ∧ concernsVerification ∧
    reasonableTimeSpecified ∧ demandedOfBody

/-- Section 99. Models protection and data quality obligations. -/
def informationProtectionObligationsMet
    (reasonableSecurityMeasures current accurate completeForRelevantPurposes : Prop) : Prop :=
  reasonableSecurityMeasures ∧ current ∧ accurate ∧ completeForRelevantPurposes

/-- Section 100. Models delegation hierarchy and autonomy. -/
def writtenDelegationComplies
    (written seniorOfficerOrDirector availablePreferredDelegate
    personnelOrPractisingProfessional autonomous : Prop) : Prop :=
  written ∧ autonomous ∧ (seniorOfficerOrDirector ∨ (¬ availablePreferredDelegate ∧
    personnelOrPractisingProfessional))

/-- Section 101. Models the default shared officer for qualifying bodies. -/
def sharedProtectionOfficerDefault
    (section4_1_4Body agreementWithAnotherBody agreementDisplacesDefault : Prop) : Prop :=
  section4_1_4Body ∧ agreementWithAnotherBody ∧ ¬ agreementDisplacesDefault

/-- Section 102. Models agency notice and public availability. -/
def protectionOfficerDetailsPublicationComplies
    (sentToMinister sentToCommission publishedOnWebsite noWebsite anotherAppropriatePublicMeans
    : Prop) : Prop :=
  sentToMinister ∧ sentToCommission ∧ (publishedOnWebsite ∨ (noWebsite ∧
    anotherAppropriatePublicMeans))

/-- Section 104. Models when the highest default setting is mandatory. -/
def highestPrivacyDefaultsRequired
    (collectsInOfferingTechnology privacySettingsPresent browserCookieSetting : Prop) : Prop :=
  collectsInOfferingTechnology ∧ privacySettingsPresent ∧ ¬ browserCookieSetting

/-- Section 105. Models internal communication and public accessibility. -/
def governancePolicyMustBeShared
    (knownToPersonnelAndProfessionals websitePublication alternativePublicMeans noWebsite :
    Prop) : Prop :=
  knownToPersonnelAndProfessionals ∧ (websitePublication ∨ (noWebsite ∧ alternativePublicMeans))

/-- Section 106. Models the assessment trigger and certification substitution. -/
def assessmentDutySatisfied
    (coveredTechnologyProject involvesHeldInformation performedProportionateAssessment
    certifiedAndAssessedDuringCertification : Prop) : Prop :=
  (coveredTechnologyProject ∧ involvesHeldInformation) → (performedProportionateAssessment ∨
    certifiedAndAssessedDuringCertification)

/-- Section 107. Models the register and public availability. -/
def technologyRegisterDutyComplies
    (recordsAllTechnologyUsed publishedOnWebsite noWebsite anotherAppropriatePublicMeans : Prop)
    : Prop :=
  recordsAllTechnologyUsed ∧ (publishedOnWebsite ∨ (noWebsite ∧ anotherAppropriatePublicMeans))

/-- Section 108. Models the two notification duties and the limited investigation exception. -/
def incidentNotificationsRequired
    (riskOfSeriousInjury noticeWouldHamperQualifyingInvestigation : Prop)
    (notifyMinisterAndCommission notifyPersonConcerned : Prop) : Prop :=
  (riskOfSeriousInjury → notifyMinisterAndCommission) ∧ ((riskOfSeriousInjury ∧ ¬
    noticeWouldHamperQualifyingInvestigation) → notifyPersonConcerned)

/-- Section 109. Models the required considerations and consultation. -/
def injuryRiskAssessmentComplies
    (sensitivityConsidered anticipatedConsequencesConsidered likelihoodOfHarmfulUseConsidered
    protectionOfficerConsulted : Prop) : Prop :=
  sensitivityConsidered ∧ anticipatedConsequencesConsidered ∧ likelihoodOfHarmfulUseConsidered ∧
    protectionOfficerConsulted

/-- Section 110. Models maintenance and transmission on request. -/
def incidentRegisterObligationsComply
    (registerMaintained requestedByMinisterOrCommission copySent : Prop) : Prop :=
  registerMaintained ∧ (requestedByMinisterOrCommission → copySent)

/-- Section 111. Models the two permissible dispositions of information after expiry. -/
def preservationEndDutyComplies
    (applicablePreservationPeriodEnded destroyed qualifyingAnonymization : Prop) : Prop :=
  applicablePreservationPeriodEnded → destroyed ∨ qualifyingAnonymization

/-- Section 112. Models who may exercise the chapter powers. -/
def mayExerciseChapterOversightPowers
    (chair viceChairResponsibleForOversight memberAssignedToOversight : Prop) : Prop :=
  chair ∨ viceChairResponsibleForOversight ∨ memberAssignedToOversight

/-- Section 113. Models authority to act alone under the listed sections. -/
def singleMemberMayExerciseListedPower
    (commissionMember powerUnderListedSections : Prop) : Prop :=
  commissionMember ∧ powerUnderListedSections

/-- Section 114. Models the agreement gate for coordinating investigations. -/
def commissionMayCoordinateInvestigation
    (partnerLegallyAuthorizedToInvestigatePersonalInformation coordinationPurpose : Prop) : Prop
    :=
  partnerLegallyAuthorizedToInvestigatePersonalInformation ∧ coordinationPurpose

/-- Section 115. Models inspector authorization under oversight powers. -/
def commissionMayAuthorizeInspector
    (exercisesOversight verificationOfStatuteOrRegulationCompliance : Prop) : Prop :=
  exercisesOversight ∧ verificationOfStatuteOrRegulationCompliance

end QuebecLaw.HealthInformation.GovernanceCertificationAndProtection
