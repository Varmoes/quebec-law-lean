namespace QuebecLaw.ExecutiveCouncil.Provisions001To041

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Prime Minister presides over Ministère du Conseil exécutif. -/
def primeMinisterPresidesOverDepartment (c : Context) (holdsOfficeOfPrimeMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holdsOfficeOfPrimeMinister)

/-- Section 1.1. Secretary General is ex officio Deputy Minister. -/
def secretaryGeneralIsDeputyMinister (c : Context) (isSecretaryGeneralOfExecutiveCouncil : Prop) : Prop :=
  c.applicableEditionVerified ∧ (isSecretaryGeneralOfExecutiveCouncil)

/-- Section 1.2. Deputy administration and separately assigned duties. -/
def deputyMinisterFunctionWithinScope (c : Context) (administersUnderPrimeMinisterDirection assignedByGovernmentOrPrimeMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (administersUnderPrimeMinisterDirection ∨ assignedByGovernmentOrPrimeMinister)

/-- Section 1.3. Deputy has Prime Minister's authority when discharging duties. -/
def deputyExercisesPrimeMinisterAuthority (c : Context) (withinDischargeOfDeputyDuties : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinDischargeOfDeputyDuties)

/-- Section 1.4. Written delegation or subdelegation subject to stated conditions, extent and period. -/
def delegatedAuthorityComplies (c : Context) (inWriting withinConditions withinExtent withinPeriod : Prop) : Prop :=
  c.applicableEditionVerified ∧ (inWriting ∧ withinConditions ∧ withinExtent ∧ withinPeriod)

/-- Section 1.5. Staff appointed under Public Service Act for necessary functions. -/
def staffAppointmentComplies (c : Context) (neededForPrimeMinisterDuties appointedUnderPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (neededForPrimeMinisterDuties ∧ appointedUnderPublicServiceAct)

/-- Section 2. Authorized-signature prerequisite for attribution or binding effect. -/
def departmentDocumentSignaturePrerequisiteMet (c : Context) (primeMinisterOrDeputySigned functionarySigned withinPublishedRegulatoryExtent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (primeMinisterOrDeputySigned ∨ (functionarySigned ∧ withinPublishedRegulatoryExtent))

/-- Section 3. Certified department record copy authentic and equivalent to original. -/
def departmentRecordCopyAuthenticated (c : Context) (copyFromDepartmentRecords certifiedTrueBySection2Signatory : Prop) : Prop :=
  c.applicableEditionVerified ∧ (copyFromDepartmentRecords ∧ certifiedTrueBySection2Signatory)

/-- Section 3.0.1. Public office holders subject to prescribed ethics standards. -/
def regulatedEthicsStandardsApply (c : Context) (qualifiesAsPublicOfficeHolder : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifiesAsPublicOfficeHolder)

/-- Section 3.0.2. Ethics standards may vary among regulated classes. -/
def ethicsRegulationsMayDifferentiate (c : Context) (madeUnderSection3_0_1 rulesDifferByCoveredClass : Prop) : Prop :=
  c.applicableEditionVerified ∧ (madeUnderSection3_0_1 ∧ rulesDifferByCoveredClass)

/-- Section 3.0.3. Ethics code duty for specified agency members and for covered external appointees. -/
def governmentAgencyEthicsCodeRequired (c : Context) (governmentAgency excludedFromSection3_0_1SecondParagraphSubparagraph1 requestedExternalAppointment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentAgency ∧ (excludedFromSection3_0_1SecondParagraphSubparagraph1 ∨ requestedExternalAppointment))

/-- Section 3.0.4. Boards of listed educational, health and related institutions must establish applicable ethics codes. -/
def listedInstitutionBoardEthicsCodeRequired (c : Context) (bodyWithinListedCategories memberOfBoardOrActingEntity : Prop) : Prop :=
  c.applicableEditionVerified ∧ (bodyWithinListedCategories ∧ memberOfBoardOrActingEntity)

/-- Section 3.0.5. Protection against prosecution for good-faith performance of assigned ethics functions. -/
def goodFaithEthicsFunctionProtected (c : Context) (chargedWithEthicsInquiryOrEnforcement actWithinFunctions goodFaith : Prop) : Prop :=
  c.applicableEditionVerified ∧ (chargedWithEthicsInquiryOrEnforcement ∧ actWithinFunctions ∧ goodFaith)

/-- Section 3.0.6. Beneficiary of noncompliance owes value of benefit to State. -/
def benefitValueOwedToState (c : Context) (benefitArisesFromNoncompliance : Prop) (benefitValue amountOwed : Nat) : Prop :=
  c.applicableEditionVerified ∧ (benefitArisesFromNoncompliance ∧ amountOwed = benefitValue)

/-- Section 3.1. Prime Minister or properly designated minister is responsible for division. -/
def intergovernmentalDivisionAdministratorEligible (c : Context) (primeMinister governmentDesignatedSection9Minister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (primeMinister ∨ governmentDesignatedSection9Minister)

/-- Section 3.2. Minister develops, proposes and implements policy on Canadian intergovernmental affairs. -/
def intergovernmentalPolicyFunctionsSatisfied (c : Context) (policyDeveloped proposedToGovernment implemented : Prop) : Prop :=
  c.applicableEditionVerified ∧ (policyDeveloped ∧ proposedToGovernment ∧ implemented)

/-- Section 3.3. Coordinated promotion of Québec interests and development. -/
def intergovernmentalPromotionDutySatisfied (c : Context) (agreementWithDepartmentsAndAgencies promotesQuebecInterestsAndDevelopment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (agreementWithDepartmentsAndAgencies ∧ promotesQuebecInterestsAndDevelopment)

/-- Section 3.4. Minister responsible for official intergovernmental communications. -/
def officialCommunicationDutyApplies (c : Context) (communicationBetweenQuebecAndAnotherGovernmentInCanada : Prop) : Prop :=
  c.applicableEditionVerified ∧ (communicationBetweenQuebecAndAnotherGovernmentInCanada)

/-- Section 3.5. Minister safeguards jurisdiction and institutional integrity in intergovernmental affairs. -/
def constitutionalSafeguardDutySatisfied (c : Context) (respectsQuebecJurisdiction maintainsInstitutionalIntegrity : Prop) : Prop :=
  c.applicableEditionVerified ∧ (respectsQuebecJurisdiction ∧ maintainsInstitutionalIntegrity)

/-- Section 3.5.1. Minister identifies and assesses potentially consequential policies with affected departments and agencies. -/
def externalPolicyAssessmentDutySatisfied (c : Context) (identifiesPotentiallyImpactfulFederalOrProvincialPolicies assessesInCooperation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (identifiesPotentiallyImpactfulFederalOrProvincialPolicies ∧ assessesInCooperation)

/-- Section 3.6. Interdepartmental cooperation for covered policies implemented elsewhere in Canada. -/
def outsideQuebecPolicyCooperationDutyApplies (c : Context) (implementationInCanadaOutsideQuebec listedPolicySector underOtherDepartmentsResponsibility : Prop) : Prop :=
  c.applicableEditionVerified ∧ (implementationInCanadaOutsideQuebec ∧ listedPolicySector ∧ underOtherDepartmentsResponsibility)

/-- Section 3.6.2. Agreement classification by parties. -/
def canadianIntergovernmentalAgreementClassified (c : Context) (quebecPartyWithinStatutoryClass otherCanadianGovernmentPartyOrFederalPublicAgency : Prop) : Prop :=
  c.applicableEditionVerified ∧ (quebecPartyWithinStatutoryClass ∧ otherCanadianGovernmentPartyOrFederalPublicAgency)

/-- Section 3.7. Ministerial oversight of negotiation and implementation absent government exception. -/
def agreementOversightDutyApplies (c : Context) (canadianIntergovernmentalAgreement contraryGovernmentProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (canadianIntergovernmentalAgreement ∧ ¬ contraryGovernmentProvision)

/-- Section 3.8. Government approval and ministerial or duly authorized signature required. -/
def agreementApprovalAndSignaturePrerequisitesMet (c : Context) (governmentApproved ministerSigned signatoryAuthorizedInWritingWithinScope signedOnMinistersBehalf : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentApproved ∧ (ministerSigned ∨ (signatoryAuthorizedInWritingWithinScope ∧ signedOnMinistersBehalf)))

/-- Section 3.9. Other authorized person's signature continues to be required absent government order. -/
def otherStatutorySignatureRequired (c : Context) (otherPersonMayConcludeAgreementByLaw governmentOrdersOtherwise : Prop) : Prop :=
  c.applicableEditionVerified ∧ (otherPersonMayConcludeAgreementByLaw ∧ ¬ governmentOrdersOtherwise)

/-- Section 3.10. Government may authorize minister as sole substitute signatory. -/
def ministerMaySignAlone (c : Context) (otherPersonEmpoweredByLaw governmentAuthorizesMinisterAsSoleSignatory : Prop) : Prop :=
  c.applicableEditionVerified ∧ (otherPersonEmpoweredByLaw ∧ governmentAuthorizesMinisterAsSoleSignatory)

/-- Section 3.11. Government prior authorization and compliance with conditions unless expressly otherwise provided. -/
def municipalOrSchoolAgreementAuthorizationGate (c : Context) (coveredMunicipalOrSchoolAgreement expressStatutoryException priorGovernmentAuthorization imposedConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredMunicipalOrSchoolAgreement ∧ (expressStatutoryException ∨ (priorGovernmentAuthorization ∧ imposedConditionsMet)))

/-- Section 3.12. Prior written ministerial authorization and conditions for covered public agency agreement. -/
def publicAgencyAgreementAuthorizationGate (c : Context) (coveredPublicAgencyAgreement priorWrittenMinisterAuthorization imposedConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredPublicAgencyAgreement ∧ priorWrittenMinisterAuthorization ∧ imposedConditionsMet)

/-- Section 3.12.1. Prior authorization before covered body permits or tolerates being affected by third-party agreement. -/
def coveredThirdPartyAgreementAuthorizationGate (c : Context) (coveredThirdPartyAgreement coveredAgencyOrBodyAffected authorizationFromRequiredAuthorityInRequiredForm imposedConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredThirdPartyAgreement ∧ coveredAgencyOrBodyAffected ∧ authorizationFromRequiredAuthorityInRequiredForm ∧ imposedConditionsMet)

/-- Section 3.13. Government may exempt designated agreement, part or class subject to conditions. -/
def governmentExemptionApplies (c : Context) (governmentExemptedAgreementOrClass withinExtentAndConditions : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentExemptedAgreementOrClass ∧ withinExtentAndConditions)

/-- Section 3.14. Minister directs Québec representation in Canada. -/
def ministerDirectsQuebecRepresentation (c : Context) (quebecRepresentationInCanada : Prop) : Prop :=
  c.applicableEditionVerified ∧ (quebecRepresentationInCanada)

/-- Section 3.15. Minister may establish outside-Québec Canadian offices with government approval. -/
def officeEstablishmentAllowed (c : Context) (officeInCanadaOutsideQuebec governmentApproved : Prop) : Prop :=
  c.applicableEditionVerified ∧ (officeInCanadaOutsideQuebec ∧ governmentApproved)

/-- Section 3.16. Restricted authority and consultation for external office assignments. -/
def externalOfficeAssignmentAuthorized (c : Context) (officeInCanadaOutsideQuebec assignedByMinisterDeputyOrDesignatedAssociate consultedConcernedMinisterIfAny : Prop) : Prop :=
  c.applicableEditionVerified ∧ (officeInCanadaOutsideQuebec ∧ assignedByMinisterDeputyOrDesignatedAssociate ∧ consultedConcernedMinisterIfAny)

/-- Section 3.17. Authorization and finance recommendation before offering required property or real right as security. -/
def externalOfficePropertySecurityAuthorized (c : Context) (propertyOrRealRightNeededForCoveredExternalOffice governmentAuthorized financeMinisterRecommended : Prop) : Prop :=
  c.applicableEditionVerified ∧ (propertyOrRealRightNeededForCoveredExternalOffice ∧ governmentAuthorized ∧ financeMinisterRecommended)

/-- Section 3.18. Head of post manages staff under designated authority. -/
def headOfPostManagementComplies (c : Context) (underDeputyOrDesignatedAssociateAuthority supervisesAndManagesOfficePersonnel : Prop) : Prop :=
  c.applicableEditionVerified ∧ (underDeputyOrDesignatedAssociateAuthority ∧ supervisesAndManagesOfficePersonnel)

/-- Section 3.20. Treasury Board determines external assignment conditions after consultation. -/
def externalEmploymentConditionsProcessComplies (c : Context) (classAssignedInCanadaOutsideQuebec treasuryBoardDetermination ministerConsulted : Prop) : Prop :=
  c.applicableEditionVerified ∧ (classAssignedInCanadaOutsideQuebec ∧ treasuryBoardDetermination ∧ ministerConsulted)

/-- Section 3.21. Express ministerially authorized mandate to speak for government. -/
def governmentPositionMayBeTaken (c : Context) (coveredCanadianIntergovernmentalMeetingOrMission expressMandateUnderMinisterAuthority : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredCanadianIntergovernmentalMeetingOrMission ∧ expressMandateUnderMinisterAuthority)

/-- Section 3.22. Minister's cooperative program development and implementation under intergovernmental framework. -/
def cooperationProgramWithinScope (c : Context) (agreementWithOtherGovernmentInCanada coordinatedWithInterestedDepartments sectorExchangesLikelyToPromoteQuebecCulturalAndEconomicDevelopmentAndInfluence : Prop) : Prop :=
  c.applicableEditionVerified ∧ (agreementWithOtherGovernmentInCanada ∧ coordinatedWithInterestedDepartments ∧ sectorExchangesLikelyToPromoteQuebecCulturalAndEconomicDevelopmentAndInfluence)

end QuebecLaw.ExecutiveCouncil.Provisions001To041
