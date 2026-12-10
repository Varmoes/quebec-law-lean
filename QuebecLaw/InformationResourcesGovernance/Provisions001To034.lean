namespace QuebecLaw.InformationResourcesGovernance.Provisions001To034

/-- Verify the provision, applicable edition and case-specific legal scope. -/
structure Context where
  sectionApplies : String → Prop

inductive ChiefInformationOfficerRole
  | governmentChiefInformationSecurityOfficer
  | governmentChiefDigitalTransformationOfficer
  | governmentDigitalDataManager

/-- Section 1. Purpose classification for information-resource governance, service quality, sharing and protection. -/
def activityWithinActObjects (c : Context) (verifiedStatutoryInformationResourcesPurpose : Prop) :
    Prop :=
  c.sectionApplies "1" ∧ verifiedStatutoryInformationResourcesPurpose

/-- Section 2. Public Administration scope includes enumerated and designated public bodies. -/
def classifiedAsPublicBody (c : Context) (verifiedEnumeratedOrGovernmentDesignatedBody : Prop) :
    Prop :=
  c.sectionApplies "2" ∧ verifiedEnumeratedOrGovernmentDesignatedBody

/-- Section 3. Statutory exclusion for Assembly-related entities and Commission de la représentation, subject to law. -/
def excludedInstitutionOutsideAct (c : Context)
    (assemblyOrAssemblyAppointeeAndPersonnelOrRepresentationCommission expressLegalApplication :
    Prop) : Prop :=
  c.sectionApplies "3" ∧ assemblyOrAssemblyAppointeeAndPersonnelOrRepresentationCommission ∧ ¬
    expressLegalApplication

/-- Section 4. Classification by Schedule 3 or two named entities. -/
def classifiedAsGovernmentEnterprise (c : Context) (financialAdministrationSchedule3Body
    caisseDeDepot constructionCommission : Prop) : Prop :=
  c.sectionApplies "4" ∧ (financialAdministrationSchedule3Body ∨ caisseDeDepot ∨
    constructionCommission)

/-- Section 5. Government exemption and separately conditioned extension of security provisions to government enterprises. -/
def governmentExemptionPowerAvailable (c : Context) (coveredBodyCategoryOrGovernmentEnterprise
    cybersecurityMinisterRecommended : Prop) : Prop :=
  c.sectionApplies "5" ∧ coveredBodyCategoryOrGovernmentEnterprise ∧
    cybersecurityMinisterRecommended

/-- Section 5.1. Public body obligation and chief executive responsibility for compliance. -/
def publicBodyGovernanceComplianceMet (c : Context) (publicBody appliesGoverningMeasures
    chiefExecutiveCommunicatesAndEnsuresPersonnelCompliance : Prop) : Prop :=
  c.sectionApplies "5.1" ∧ publicBody ∧ appliesGoverningMeasures ∧
    chiefExecutiveCommunicatesAndEnsuresPersonnelCompliance

/-- Section 6. Deputy Minister acts as chief information officer. -/
def deputyMinisterActsAsChiefInformationOfficer (c : Context)
    (deputyMinisterOfCybersecurityAndDigitalTechnology : Prop) : Prop :=
  c.sectionApplies "6" ∧ deputyMinisterOfCybersecurityAndDigitalTechnology

/-- Section 7. Governance functions and written instruction form. -/
def chiefInformationOfficerGovernanceFunctionsMet (c : Context)
    (verifiedEnumeratedGovernanceResponsibilities writtenApplicationInstructionsAsApplicable :
    Prop) : Prop :=
  c.sectionApplies "7" ∧ verifiedEnumeratedGovernanceResponsibilities ∧
    writtenApplicationInstructionsAsApplicable

/-- Section 7.1. Three additional statutory roles for chief information officer. -/
def chiefInformationOfficerHoldsAdditionalRole (c : Context) (_role : ChiefInformationOfficerRole)
    (isChiefInformationOfficer : Prop) : Prop :=
  c.sectionApplies "7.1" ∧ isChiefInformationOfficer

/-- Section 7.2. Written delegation to subordinate and express subdelegation authority. -/
def chiefInformationOfficerMayDelegate (c : Context) (writtenDelegation
    personUnderOfficersDirection functionPowerOrResponsibilityUnderAct : Prop) : Prop :=
  c.sectionApplies "7.2" ∧ writtenDelegation ∧ personUnderOfficersDirection ∧
    functionPowerOrResponsibilityUnderAct

/-- Section 8. Ordinary designation and separately authorized body-specific designation. -/
def departmentalInformationOfficerDesignationMet (c : Context) (incumbentMinisterDesignates
    managementPersonnelDirectlyReportToDeputyMinister chiefOfficerRecommended : Prop) : Prop :=
  c.sectionApplies "8" ∧ incumbentMinisterDesignates ∧
    managementPersonnelDirectlyReportToDeputyMinister ∧ chiefOfficerRecommended

/-- Section 9. Ministerial sharing agreement after chief officer consultation. -/
def sharedInformationOfficerArrangementAvailable (c : Context) (ministerConsultedChiefOfficer
    agreementWithOtherMinister appointeeDesignatedUnderSection8FirstParagraph : Prop) : Prop :=
  c.sectionApplies "9" ∧ ministerConsultedChiefOfficer ∧ agreementWithOtherMinister ∧
    appointeeDesignatedUnderSection8FirstParagraph

/-- Section 10. Network designation for attached qualifying bodies. -/
def networkInformationOfficerDesignationAvailable (c : Context)
    (designatedUnderSection8FirstParagraph attachedToSection2Paragraph4_41_Or5Body : Prop) : Prop
    :=
  c.sectionApplies "10" ∧ designatedUnderSection8FirstParagraph ∧
    attachedToSection2Paragraph4_41_Or5Body

/-- Section 10.1. Attached officer responsibilities and Minister approval of body-specific rules. -/
def informationOfficerFunctionsMet (c : Context)
    (verifiedBodyComplianceCoordinationReportingAndRelatedGovernanceDuties : Prop) : Prop :=
  c.sectionApplies "10.1" ∧ verifiedBodyComplianceCoordinationReportingAndRelatedGovernanceDuties

/-- Section 10.2. Recommendation of replacement to designating authority. -/
def chiefOfficerMayRecommendReplacement (c : Context)
    (chiefOfficerDeterminesInformationOfficerFunctionsNotExercisedUnderAct : Prop) : Prop :=
  c.sectionApplies "10.2" ∧ chiefOfficerDeterminesInformationOfficerFunctionsNotExercisedUnderAct

/-- Section 12.1. Governance committee composition and chair. -/
def governanceCommitteeCompositionComplies (c : Context) (chiefInformationOfficerChairs
    allInformationOfficersIncluded : Prop) : Prop :=
  c.sectionApplies "12.1" ∧ chiefInformationOfficerChairs ∧ allInformationOfficersIncluded

/-- Section 12.2. Legal mitigation duty and necessity-limited communication to another body. -/
def publicBodyBreachResponseRequired (c : Context) (publicBody responsibleResourceOrInformation
    knowsBreachOrApprehendsRisk : Prop) : Prop :=
  c.sectionApplies "12.2" ∧ publicBody ∧ responsibleResourceOrInformation ∧
    knowsBreachOrApprehendsRisk

/-- Section 12.3. Required communication to chief security officer, including necessary personal information. -/
def informationCommunicationRequiredWithoutDelay (c : Context) (publicBody
    governmentChiefSecurityOfficerRequested necessaryForStatutoryMitigation : Prop) : Prop :=
  c.sectionApplies "12.3" ∧ publicBody ∧ governmentChiefSecurityOfficerRequested ∧
    necessaryForStatutoryMitigation

/-- Section 12.4. Support-related use and restricted communication of qualifying information. -/
def ministerMayCommunicateSecurityInformation (c : Context) (section123Information
    coveredSupportPurpose recipientUnderApplicableStatutoryAgreement
    necessaryForStatutorySecurityPurpose : Prop) : Prop :=
  c.sectionApplies "12.4" ∧ section123Information ∧ coveredSupportPurpose ∧
    recipientUnderApplicableStatutoryAgreement ∧ necessaryForStatutorySecurityPurpose

/-- Section 12.5. Specialized administrative unit under direction of government chief security officer. -/
def specializedSecurityUnitRequirementMet (c : Context) (unitMaintainedInMinistry
    underGovernmentChiefSecurityOfficer : Prop) : Prop :=
  c.sectionApplies "12.5" ∧ unitMaintainedInMinistry ∧ underGovernmentChiefSecurityOfficer

/-- Section 12.5.1. Order-based service obligation and separate direct obligation with authorized agreement exception. -/
def bodyMustUseMinisterCybersecurityServices (c : Context) (publicBody operativeOrderRequiresUse
    hasSection8Paragraph2OfficerAndNoSpecializedUnit
    alternativeServiceUnderMinisterAuthorizedAgreement : Prop) : Prop :=
  c.sectionApplies "12.5.1" ∧ publicBody ∧ (operativeOrderRequiresUse ∨
    (hasSection8Paragraph2OfficerAndNoSpecializedUnit ∧ ¬
    alternativeServiceUnderMinisterAuthorizedAgreement))

/-- Section 12.5.2. Urgent order legal authority, documented verification in short-period branch, consultation and advance notification. -/
def urgentRemovalOrderAuthorityAvailable (c : Context) (coveredBodyBreachOrRisk
    statutorySupportPurpose immediateUrgencyOrIrreparableRisk shortPeriodUrgency
    thoroughDocumentedVerification officerConsultationBeforeOrder
    chiefExecutiveNotifiedBeforeOrder : Prop) : Prop :=
  c.sectionApplies "12.5.2" ∧ coveredBodyBreachOrRisk ∧ statutorySupportPurpose ∧
    (immediateUrgencyOrIrreparableRisk ∨ (shortPeriodUrgency ∧ thoroughDocumentedVerification)) ∧
    officerConsultationBeforeOrder ∧ chiefExecutiveNotifiedBeforeOrder

/-- Section 12.6. Minister approval of classification model and statutory governance responsibilities. -/
def governmentSecurityOfficerResponsibilitiesMet (c : Context)
    (classifiedDataModelMinisterApproved verifiesGovernanceOversightAndReportingResponsibilities :
    Prop) : Prop :=
  c.sectionApplies "12.6" ∧ classifiedDataModelMinisterApproved ∧
    verifiesGovernanceOversightAndReportingResponsibilities

/-- Section 12.7. Deputy chief security officer responsibilities for attached bodies. -/
def deputySecurityOfficerResponsibilitiesMet (c : Context) (attachedPublicBodies
    verifiedDelegatedSecurityGovernanceResponsibilities : Prop) : Prop :=
  c.sectionApplies "12.7" ∧ attachedPublicBodies ∧
    verifiedDelegatedSecurityGovernanceResponsibilities

/-- Section 12.8. Plan according to ministerial guidelines, transmission and possible required amendments. -/
def digitalTransformationPlanDutyMet (c : Context) (publicBody planFollowsMinisterGuidelines
    sentToGovernmentChiefTransformationOfficer : Prop) : Prop :=
  c.sectionApplies "12.8" ∧ publicBody ∧ planFollowsMinisterGuidelines ∧
    sentToGovernmentChiefTransformationOfficer

/-- Section 12.8.1. Annual 60-day portfolio proposal, required project priority and directive approval. -/
def priorityPortfolioProposalTimely (c : Context) (annualPortfolioProposedToGovernment : Prop)
    (daysAfterStatutoryPlanTabling : Nat) : Prop :=
  c.sectionApplies "12.8.1" ∧ annualPortfolioProposedToGovernment ∧ daysAfterStatutoryPlanTabling
    ≤ 60

/-- Section 12.8.2. Consolidated update at time chosen by Minister. -/
def priorityPortfolioProgressReportDutyMet (c : Context)
    (consolidatedPortfolioProgressPresentedToGovernment dateDeterminedByMinister : Prop) : Prop :=
  c.sectionApplies "12.8.2" ∧ consolidatedPortfolioProgressPresentedToGovernment ∧
    dateDeterminedByMinister

/-- Section 12.9. Chief digital transformation officer duties. -/
def transformationOfficerResponsibilitiesMet (c : Context)
    (verifiedDigitalTransformationAdvicePlanningSupportAndReportingDuties : Prop) : Prop :=
  c.sectionApplies "12.9" ∧ verifiedDigitalTransformationAdvicePlanningSupportAndReportingDuties

/-- Section 12.10. Strategic data definition, adjudicative and prescribed exclusions, and mobility and valorization categories. -/
def governmentDigitalDataDefinitionMet (c : Context) (heldByPublicBodyOnTechnologicalMedium
    underCourtOrAdjudicativeControl excludedByGovernmentRegulation : Prop) : Prop :=
  c.sectionApplies "12.10" ∧ heldByPublicBodyOnTechnologicalMedium ∧ ¬
    underCourtOrAdjudicativeControl ∧ ¬ excludedByGovernmentRegulation

/-- Section 12.11. Privacy, transparency and confidence constraints on chapter powers. -/
def dataGovernancePowerExerciseComplies (c : Context) (chapterPower respectsPrivacy transparent
    promotesPublicConfidenceInDataProtections : Prop) : Prop :=
  c.sectionApplies "12.11" ∧ chapterPower ∧ respectsPrivacy ∧ transparent ∧
    promotesPublicConfidenceInDataProtections

/-- Section 12.12. Data manager authority and public-body inventory reporting duty. -/
def dataManagerMayAuthorizeMobilityOrValorization (c : Context)
    (purposeSpecifiedBySection1214Order consistentWithApplicableStrategy : Prop) : Prop :=
  c.sectionApplies "12.12" ∧ purposeSpecifiedBySection1214Order ∧ consistentWithApplicableStrategy

/-- Section 5. Extension to a government enterprise requires both recommendations. -/
def governmentEnterpriseSecurityMeasuresMayExtend (c : Context)
    (governmentEnterprise cybersecurityMinisterRecommended responsibleMinisterRecommended
     coveredStatutoryMeasure : Prop) : Prop :=
  c.sectionApplies "5" ∧ governmentEnterprise ∧ cybersecurityMinisterRecommended ∧
    responsibleMinisterRecommended ∧ coveredStatutoryMeasure

def chiefInformationOfficerSubdelegationAuthorized (c : Context)
    (writtenDelegationInstrument expressSubdelegationOfSpecifiedFunction : Prop) : Prop :=
  c.sectionApplies "7.2" ∧ writtenDelegationInstrument ∧ expressSubdelegationOfSpecifiedFunction

def bodySpecificInformationOfficerDesignationMet (c : Context)
    (ministerAuthorizedAfterResponsibleMinistersRecommendation chiefExecutiveDesignates
     chiefInformationOfficerRecommended : Prop) : Prop :=
  c.sectionApplies "8" ∧ ministerAuthorizedAfterResponsibleMinistersRecommendation ∧
    chiefExecutiveDesignates ∧ chiefInformationOfficerRecommended

def bodySpecificInformationRuleMayApply (c : Context)
    (necessaryForInformationManagement consistentWithRulesOfAct approvedByMinister : Prop) : Prop :=
  c.sectionApplies "10.1" ∧ necessaryForInformationManagement ∧ consistentWithRulesOfAct ∧
    approvedByMinister

/-- Section 12.2. Communication to the other body is limited by necessity. -/
def interBodySecurityCommunicationPermitted (c : Context)
    (otherBodyResourceOrInformationMaySufferQualifyingBreach necessaryToMitigateImpactsOrRisk
     communicatedToAffectedPublicBody : Prop) : Prop :=
  c.sectionApplies "12.2" ∧ otherBodyResourceOrInformationMaySufferQualifyingBreach ∧
    necessaryToMitigateImpactsOrRisk ∧ communicatedToAffectedPublicBody

def publicBodyMustPrioritizePortfolioProject (c : Context)
    (projectIncludedInGovernmentPriorities bodyResponsible requiredAuthorizationsObtained : Prop) :
    Prop :=
  c.sectionApplies "12.8.1" ∧ projectIncludedInGovernmentPriorities ∧ bodyResponsible ∧
    requiredAuthorizationsObtained

def priorityPortfolioDirectiveBinding (c : Context)
    (governmentApproved specifiedDateReached coveredPublicBody : Prop) : Prop :=
  c.sectionApplies "12.8.1" ∧ governmentApproved ∧ specifiedDateReached ∧ coveredPublicBody

def governmentDigitalDataMobility (c : Context)
    (qualifyingGovernmentDigitalData communicationBetweenPublicBodies
     administrativeOrPublicServicePurpose : Prop) : Prop :=
  c.sectionApplies "12.10" ∧ qualifyingGovernmentDigitalData ∧
    communicationBetweenPublicBodies ∧ administrativeOrPublicServicePurpose

def governmentDigitalDataValorization (c : Context)
    (qualifyingGovernmentDigitalData developmentWithinPublicAdministration
     administrativeOrPublicServicePurpose saleOrOtherAlienation : Prop) : Prop :=
  c.sectionApplies "12.10" ∧ qualifyingGovernmentDigitalData ∧
    developmentWithinPublicAdministration ∧ administrativeOrPublicServicePurpose ∧
    ¬ saleOrOtherAlienation

def inventoryInformationReportingDutyMet (c : Context)
    (informationRequiredForInventoryConsolidation sentWithinManagerTimeAndTerms : Prop) : Prop :=
  c.sectionApplies "12.12" ∧ informationRequiredForInventoryConsolidation ∧
    sentWithinManagerTimeAndTerms

end QuebecLaw.InformationResourcesGovernance.Provisions001To034
