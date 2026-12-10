namespace QuebecLaw.Securities.RegistrationAndSupervision

/-- Section 148. Dealer, adviser and investment fund manager must register in corresponding capacity. -/
def regulatedActivityRegistrationRequired
    (actingAsDealerAdviserOrInvestmentFundManager : Prop) : Prop :=
  actingAsDealerAdviserOrInvestmentFundManager

/-- Section 148.1. Authority may require candidate securities activities through subsidiary. -/
def subsidiaryRequirementAvailable
    (candidateOrCandidateClass securitiesActivities : Prop) : Prop :=
  candidateOrCandidateClass ∧ securitiesActivities

/-- Section 148.2. Imports D-9.2 §§77(1) and 81(2) with modifications. -/
def distributionActRulesApply
    (registeredMutualFundOrScholarshipPlanDealer : Prop) : Prop :=
  registeredMutualFundOrScholarshipPlanDealer

/-- Section 148.3. Permits noncash deposit receipt through representative and requires remittance to represented institution. -/
def depositReceiptPermitted
    (registeredMutualFundOrScholarshipPlanDealer throughRepresentative authorizedDepositInstitutionOrCDICMemberBank onBehalfOfInstitution cashDeposit : Prop) : Prop :=
  registeredMutualFundOrScholarshipPlanDealer ∧ throughRepresentative ∧ authorizedDepositInstitutionOrCDICMemberBank ∧ onBehalfOfInstitution ∧ ¬ cashDeposit

/-- Section 149. Natural person dealing/advising for regulated person must be registered as that person's representative; separate officer requirements below. -/
def actingForRegistrantRepresentationAllowed
    (naturalPerson dealingOrAdvisingForPersonSubjectTo148 registeredAsThatPersonsRepresentative : Prop) : Prop :=
  (naturalPerson ∧ dealingOrAdvisingForPersonSubjectTo148) → registeredAsThatPersonsRepresentative

/-- Section 149.1. Conditional distribution of nonqualifying, nonexempt cooperative shares by specified representatives. -/
def cooperativeShareDistributionPermitted
    (mutualFundOrScholarshipDealerRepresentative qualifyingCooperativeIssuer qualifyingShare exemptFromTitlesTwoToEight regulatoryConditionsMet : Prop) : Prop :=
  mutualFundOrScholarshipDealerRepresentative ∧ qualifyingCooperativeIssuer ∧ ¬ qualifyingShare ∧ ¬ exemptFromTitlesTwoToEight ∧ regulatoryConditionsMet

/-- Section 150. Regulation establishes registration categories, entry conditions, duration and activity rules. -/
def registrationRulesEstablishedByRegulation
    (categoriesConditionsDurationActivityRulesPrescribed : Prop) : Prop :=
  categoriesConditionsDurationActivityRulesPrescribed

/-- Section 151. Grant on verified conditions and Authority findings; may impose limitations or conditions, including duration. -/
def registrationGrantRequired
    (regulatoryConditionsVerified competenceAndIntegrityProtectInvestors solvent legalPerson adequateResourcesForViability : Prop) : Prop :=
  regulatoryConditionsVerified ∧ competenceAndIntegrityProtectInvestors ∧ solvent ∧ (legalPerson → adequateResourcesForViability)

/-- Section 151.0.1. Discretionary sanctions for five individual grounds; special representative suspension below. -/
def individualRegistrationInterventionAvailable
    (representativeComplianceOfficerOrUltimateDesignatedPerson assignmentOrReceivingOrder qualifyingConviction tutorshipOrProtectionMandate otherRegulatorSanction failsRegistrationCondition : Prop) : Prop :=
  representativeComplianceOfficerOrUltimateDesignatedPerson ∧ (assignmentOrReceivingOrder ∨ qualifyingConviction ∨ tutorshipOrProtectionMandate ∨ otherRegulatorSanction ∨ failsRegistrationCondition)

/-- Section 151.1. Inspection jurisdiction to verify registered dealer/adviser compliance. -/
def registeredDealerOrAdviserInspectionAvailable
    (registeredDealerOrAdviser verifiesActRegulationOrPolicyCompliance : Prop) : Prop :=
  registeredDealerOrAdviser ∧ verifiesActRegulationOrPolicyCompliance

/-- Section 151.1.1. Fund/participant inspection and separate contingency-fund route, with adapted §§151.2–151.4. -/
def expandedInspectionAvailable
    (fundOrDepositaryTrusteeManagerOrPrescribedParticipant verifiesComplianceOrDelegatedPowers contingencyFundUnder168Point1 verifiesBrokerObligations : Prop) : Prop :=
  (fundOrDepositaryTrusteeManagerOrPrescribedParticipant ∧ verifiesComplianceOrDelegatedPowers) ∨ (contingencyFundUnder168Point1 ∧ verifiesBrokerObligations)

/-- Section 151.2. Inspector justifies status when asked. -/
def inspectorCredentialsDutyMet
    (credentialJustificationRequested demonstratedInspectorStatus : Prop) : Prop :=
  credentialJustificationRequested → demonstratedInspectorStatus

/-- Section 151.3. Entry during normal hours, copying and requesting activity-related evidence. -/
def inspectionEntryAvailable
    (inspector dealerOrAdviserEstablishment normalBusinessHours : Prop) : Prop :=
  inspector ∧ dealerOrAdviserEstablishment ∧ normalBusinessHours

/-- Section 151.4. Provides inspector access to relevant books and records. -/
def dealerOrAdviserDocumentAccessDutyMet
    (dealerOrAdviser grantedAccessToAllRecordsRelatingToActivities : Prop) : Prop :=
  dealerOrAdviser → grantedAccessToAllRecordsRelatingToActivities

/-- Section 151.5. Authority may order an audit or review at dealer/adviser/manager expense and prompt delivery. -/
def auditOrderCompliance
    (coveredOrder commissionedRequiredAuditOrReview paysExpense deliveredToAuthorityAsSoonAsPracticable : Prop) : Prop :=
  coveredOrder → commissionedRequiredAuditOrReview ∧ paysExpense ∧ deliveredToAuthorityAsSoonAsPracticable

/-- Section 152. Tribunal may revoke, suspend, condition or restrict on noncompliance or public-interest grounds. -/
def tribunalRegistrationInterventionAvailable
    (registrant tribunalFindsNoncomplianceOrPublicInterest : Prop) : Prop :=
  registrant ∧ tribunalFindsNoncomplianceOrPublicInterest

/-- Section 152.0.1. Authority restriction/condition/suspension and additional repeat-offence revocation for covered registrants. -/
def authorityBusinessRegistrationInterventionAvailable
    (coveredRegistrant conditionNoLongerMet specifiedSection168Violation altersAuthorizedDeclaredActivities prescribedFilingFailure : Prop) : Prop :=
  coveredRegistrant ∧ (conditionNoLongerMet ∨ specifiedSection168Violation ∨ altersAuthorizedDeclaredActivities ∨ prescribedFilingFailure)

/-- Section 152.1. Dealer insurance failure triggers suspension or discretionary revocation on recurrence. Separate nonemployee representative remedy. -/
def dealerInsuranceSuspensionRequired
    (mutualFundOrScholarshipPlanDealer dealerFailsPrescribedLiabilityInsurance : Prop) : Prop :=
  mutualFundOrScholarshipPlanDealer ∧ dealerFailsPrescribedLiabilityInsurance

/-- Section 153. Apply to surrender, and Authority accepts where clients and investors are sufficiently protected; prior-act jurisdiction retained. -/
def surrenderApplicationRequired
    (registrant intendsToCeaseBusiness : Prop) : Prop :=
  registrant ∧ intendsToCeaseBusiness

/-- Section 158. Maintain records prescribed by regulation. -/
def prescribedRecordsDutyMet
    (dealerAdviserOrInvestmentFundManager keepsRequiredBooksRecordsAndDocuments : Prop) : Prop :=
  dealerAdviserOrInvestmentFundManager → keepsRequiredBooksRecordsAndDocuments

/-- Section 159. Prescribed notification and timing after change in registration information; necessary preapproval/no-objection conditions below. -/
def registrationChangeNoticeDutyMet
    (changeInInformationAndPrescribedCase notifiedAuthorityWithinPrescribedPeriod : Prop) : Prop :=
  changeInInformationAndPrescribedCase → notifiedAuthorityWithinPrescribedPeriod

/-- Section 159.0.1. Authority designates natural persons subject to disclosure and prescribed documents. -/
def authorityMaySpecifyDisclosingPersons
    (subjectIsDealerAdviserOrInvestmentFundManager requirementSpecifiedByRegulation : Prop) : Prop :=
  subjectIsDealerAdviserOrInvestmentFundManager ∧ requirementSpecifiedByRegulation

/-- Section 159.1. Manager provides fund disclosure required by Act or regulations. -/
def investmentFundDisclosureDutyMet
    (investmentFundManager fundDisclosureRequired providedDisclosure : Prop) : Prop :=
  (investmentFundManager ∧ fundDisclosureRequired) → providedDisclosure

/-- Section 159.2. Manager operates within powers and complies with constituting instruments and law. -/
def investmentFundManagerGovernanceCompliant
    (compliesWithConstitutingDocument compliesWithBylaws compliesWithLaw actsWithinConferredPowers : Prop) : Prop :=
  compliesWithConstitutingDocument ∧ compliesWithBylaws ∧ compliesWithLaw ∧ actsWithinConferredPowers

/-- Section 148.3. Accepted noncash funds go to the represented financial institution. -/
def depositRemittanceCompliant (acceptedUnderSection148Point3 depositedWithRepresentedInstitution :
    Prop) : Prop :=
  acceptedUnderSection148Point3 → depositedWithRepresentedInstitution

/-- Section 149. Chief compliance officers and ultimate designated persons need role registration. -/
def officerRegistrationDutyMet (coveredOfficerForRegisteredPerson registeredForRole : Prop) : Prop :=
  coveredOfficerForRegisteredPerson → registeredForRole

/-- Section 151.0.1. An additional representative suspension route for prescribed failures. -/
def fundDealerRepresentativeSuspensionAvailable (specifiedRepresentative
    insuranceFailure compulsoryProfessionalDevelopmentFailure : Prop) : Prop :=
  specifiedRepresentative ∧ (insuranceFailure ∨ compulsoryProfessionalDevelopmentFailure)

/-- Section 151.3. Inspectors may demand relevant information and copy activity records. -/
def inspectionEvidencePowerAvailable (inspector relevantDealerOrAdviserActivityMaterial :
    Prop) : Prop :=
  inspector ∧ relevantDealerOrAdviserActivityMaterial

/-- Section 152.0.1. Revocation additionally requires a subsequent offence. -/
def businessRegistrationRevocationAvailable (qualifyingViolation notFirstOffence : Prop) : Prop :=
  qualifyingViolation ∧ notFirstOffence

/-- Section 152.1. An uncovered nonemployee representative permits dealer suspension. -/
def representativeInsuranceInterventionAvailable (mutualFundOrScholarshipDealer
    nonemployeeRepresentative uninsuredAsPrescribed : Prop) : Prop :=
  mutualFundOrScholarshipDealer ∧ nonemployeeRepresentative ∧ uninsuredAsPrescribed

def insuranceRevocationAvailable (qualifyingDealerOrRepresentativeFailure notFirstOffence :
    Prop) : Prop :=
  qualifyingDealerOrRepresentativeFailure ∧ notFirstOffence

/-- Section 153. Acceptance is required when the Authority finds sufficient protection. -/
def surrenderAcceptanceRequired (surrenderApplication authorityFindsClientsAndInvestorsProtected :
    Prop) : Prop :=
  surrenderApplication ∧ authorityFindsClientsAndInvestorsProtected

/-- Section 159. A covered change requires approval or non-objection per the regulation. -/
def registrationChangeMayProceed (changeRequiresAuthorityClearance
    agreedOrDidNotObjectWithinPrescribedTimeAndForm : Prop) : Prop :=
  changeRequiresAuthorityClearance → agreedOrDidNotObjectWithinPrescribedTimeAndForm

end QuebecLaw.Securities.RegistrationAndSupervision
