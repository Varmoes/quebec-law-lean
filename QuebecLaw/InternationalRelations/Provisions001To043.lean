namespace QuebecLaw.InternationalRelations.Provisions001To043

/-- Verify the applicable edition, commencement and case-specific legal scope. -/
structure Context where
  sectionApplies : String → Prop

inductive ReportTablingTrigger
  | fiscalYearEnd (elapsedMonths : Nat)
  | nextSessionOpeningOrResumption (elapsedDays : Nat)

def reportTriggerTimely : ReportTablingTrigger → Prop
  | .fiscalYearEnd months => months ≤ 6
  | .nextSessionOpeningOrResumption days => days ≤ 30

/-- Section 1. The ministry is under the Minister appointed under the Executive Power Act. -/
def ministryUnderMinisterDirection (c : Context) (ministerAppointedUnderExecutivePowerAct : Prop)
    : Prop :=
  c.sectionApplies "1" ∧ ministerAppointedUnderExecutivePowerAct

/-- Section 2. Government appoints Deputy Minister under Public Service Act. -/
def deputyMinisterAppointmentComplies (c : Context) (governmentAppointed
    inAccordanceWithPublicServiceAct : Prop) : Prop :=
  c.sectionApplies "2" ∧ governmentAppointed ∧ inAccordanceWithPublicServiceAct

/-- Section 3. Department administration and assigned duties. -/
def deputyMinisterAdministrationRequirementsMet (c : Context) (administersUnderMinistersDirection
    performsAssignedGovernmentOrMinisterialDuties : Prop) : Prop :=
  c.sectionApplies "3" ∧ administersUnderMinistersDirection ∧
    performsAssignedGovernmentOrMinisterialDuties

/-- Section 4. Deputy Minister has Minister’s authority in assigned duties. -/
def deputyMinisterExercisesMinisterialAuthority (c : Context) (actingInDischargeOfDuties : Prop) :
    Prop :=
  c.sectionApplies "4" ∧ actingInDischargeOfDuties

/-- Section 5. Written delegations and specified identified subdelegations. -/
def deputyMinisterDelegationFormalitiesMet (c : Context) (written
    statutoryDutiesWithinSpecifiedScope publicServantOrGovernmentEmployee : Prop) : Prop :=
  c.sectionApplies "5" ∧ written ∧ statutoryDutiesWithinSpecifiedScope ∧
    publicServantOrGovernmentEmployee

/-- Section 6. Staff appointment and determination of duties. -/
def ministryStaffingRequirementsMet (c : Context) (staffAppointedUnderPublicServiceAct
    ministerDeterminesDutiesNotOtherwiseFixed : Prop) : Prop :=
  c.sectionApplies "6" ∧ staffAppointedUnderPublicServiceAct ∧
    ministerDeterminesDutiesNotOtherwiseFixed

/-- Section 7. Binding signatures and authentication of departmental documents. -/
def documentMayBindMinister (c : Context) (ministerOrDeputySigned staffOrGovernmentEmployeeSigned
    withinGovernmentDeterminedScope : Prop) : Prop :=
  c.sectionApplies "7" ∧ (ministerOrDeputySigned ∨ (staffOrGovernmentEmployeeSigned ∧
    withinGovernmentDeterminedScope))

/-- Section 8. Government permission for facsimile and countersignature requirement. -/
def signatureFacsimileAuthentic (c : Context) (governmentPermittedForDocument
    countersignedByMinisterAuthorizedPerson : Prop) : Prop :=
  c.sectionApplies "8" ∧ governmentPermittedForDocument ∧ countersignedByMinisterAuthorizedPerson

/-- Section 9. Authenticity of document or copy with authorized signature or certification. -/
def departmentalDocumentAuthentic (c : Context) (emanatesFromDepartmentOrFormsPartOfRecords
    signedOrCertifiedTrueBySection7Person : Prop) : Prop :=
  c.sectionApplies "9" ∧ emanatesFromDepartmentOrFormsPartOfRecords ∧
    signedOrCertifiedTrueBySection7Person

/-- Section 10. Six-month annual report deadline or 30 days after next opening or resumption. -/
def annualActivitiesReportTabledOnTime (c : Context) (tabledInNationalAssembly : Prop) (trigger :
    ReportTablingTrigger) : Prop :=
  c.sectionApplies "10" ∧ tabledInNationalAssembly ∧ reportTriggerTimely trigger

/-- Section 11. Foreign activities, diplomatic functions and depositary registry duties. -/
def ministerialInternationalRelationsDutiesMet (c : Context)
    (foreignActivitiesDirectedWithDomesticCoordination advisersAndRepresentationFunctionsMet
    statutoryDepositAndRegistryDutiesMet : Prop) : Prop :=
  c.sectionApplies "11" ∧ foreignActivitiesDirectedWithDomesticCoordination ∧
    advisersAndRepresentationFunctionsMet ∧ statutoryDepositAndRegistryDutiesMet

/-- Section 11.1. International policy, coordinated multi-year plan and approval submission. -/
def internationalPolicyAndDeploymentDutiesMet (c : Context)
    (policyAndMultiyearPlanDevelopedWithDepartments policyProposedAndImplemented
    planWithTargetsAndMeansSubmittedForGovernmentApproval : Prop) : Prop :=
  c.sectionApplies "11.1" ∧ policyAndMultiyearPlanDevelopedWithDepartments ∧
    policyProposedAndImplemented ∧ planWithTargetsAndMeansSubmittedForGovernmentApproval

/-- Section 12. Minister responsible for foreign activities and missions, with interministerial arrangements. -/
def ministerResponsibleForForeignActivity (c : Context)
    (governmentDepartmentOrAgencyForeignActivity : Prop) : Prop :=
  c.sectionApplies "12" ∧ governmentDepartmentOrAgencyForeignActivity

/-- Section 12.1. Youth international mobility mandate. -/
def youthMobilityDutyMet (c : Context) (promotesYouthInternationalMobility : Prop) : Prop :=
  c.sectionApplies "12.1" ∧ promotesYouthInternationalMobility

/-- Section 13. International research and ongoing monitoring informs departments and agencies. -/
def internationalMonitoringDutyMet (c : Context)
    (researchAnalysisAndOngoingMonitoringForDepartmentsAndAgencies : Prop) : Prop :=
  c.sectionApplies "13" ∧ researchAnalysisAndOngoingMonitoringForDepartmentsAndAgencies

/-- Section 14. Official communications remit with foreign governments and international organizations. -/
def ministerConductsOfficialCommunications (c : Context)
    (officialCommunicationsWithCoveredForeignGovernmentAgencyOrInternationalBody : Prop) : Prop :=
  c.sectionApplies "14" ∧
    officialCommunicationsWithCoveredForeignGovernmentAgencyOrInternationalBody

/-- Section 15. International relations must respect Québec’s constitutional jurisdiction. -/
def constitutionalJurisdictionSafeguardMet (c : Context) (internationalRelationsConducted
    respectingQuebecConstitutionalJurisdiction : Prop) : Prop :=
  c.sectionApplies "15" ∧ internationalRelationsConducted ∧
    respectingQuebecConstitutionalJurisdiction

/-- Section 16. Québec participation in federal policy or programs on foreign soil. -/
def federalProgramParticipationWithinRemit (c : Context)
    (foreignImplementationOfFederalPolicyOrProgram impactsQuebecDevelopment : Prop) : Prop :=
  c.sectionApplies "16" ∧ foreignImplementationOfFederalPolicyOrProgram ∧ impactsQuebecDevelopment

/-- Section 18. Government committee formation, chair and functions. -/
def internationalRelationsCommitteeMayBeFormed (c : Context) (governmentFormsCommittee
    chairedByInternationalRelationsMinister : Prop) : Prop :=
  c.sectionApplies "18" ∧ governmentFormsCommittee ∧ chairedByInternationalRelationsMinister

/-- Section 18.1. International trade liaison coordination and committee membership. -/
def internationalTradeLiaisonRequirementsMet (c : Context) (coordinatingRelevantActivities
    liaisonAndCoordinationMechanismsEstablished statutoryCoreMembersAndCoChairs : Prop) : Prop :=
  c.sectionApplies "18.1" ∧ coordinatingRelevantActivities ∧
    liaisonAndCoordinationMechanismsEstablished ∧ statutoryCoreMembersAndCoChairs

/-- Section 18.2. Exercise of powers consistently with Economy Minister’s international trade remit. -/
def tradeFunctionsCoordinationMet (c : Context)
    (ministerialPowersExercisedConsistentlyWithEconomyMinisterTradeFunctions : Prop) : Prop :=
  c.sectionApplies "18.2" ∧
    ministerialPowersExercisedConsistentlyWithEconomyMinisterTradeFunctions

/-- Section 19. International agreement by parties, irrespective of label, and administering Minister’s roles. -/
def agreementWithinStatutoryDefinition (c : Context) (quebecGovernmentOrItsDepartmentOrAgencyParty
    foreignGovernmentDepartmentInternationalOrganizationOrAgencyParty : Prop) : Prop :=
  c.sectionApplies "19" ∧ quebecGovernmentOrItsDepartmentOrAgencyParty ∧
    foreignGovernmentDepartmentInternationalOrganizationOrAgencyParty

/-- Section 20. Signature and executive approval, with additional rules for important agreements. -/
def ordinaryInternationalAgreementFormalitiesMet (c : Context) (ordinaryAgreement
    signedByPrimeMinisterOrMinisterOrWrittenDelegate priorGovernmentApprovalOrEndorsement : Prop)
    : Prop :=
  c.sectionApplies "20" ∧ ordinaryAgreement ∧ signedByPrimeMinisterOrMinisterOrWrittenDelegate ∧
    priorGovernmentApprovalOrEndorsement

/-- Section 21. Other empowered person’s signature survives except statutory or Government exception. -/
def additionalSignatureRequired (c : Context) (lawEmpowersOtherPerson section22Exception
    governmentDecidedOtherwise : Prop) : Prop :=
  c.sectionApplies "21" ∧ lawEmpowersOtherPerson ∧ ¬ section22Exception ∧ ¬
    governmentDecidedOtherwise

/-- Section 22. Prime Minister and specified Minister sole-signature routes. -/
def soleSignatureAvailable (c : Context) (lawEmpowersAnotherPerson primeMinisterSigns
    ministerSigns multisectoralCooperation governmentAuthorized : Prop) : Prop :=
  c.sectionApplies "22" ∧ lawEmpowersAnotherPerson ∧ (primeMinisterSigns ∨ (ministerSigns ∧
    (multisectoralCooperation ∨ governmentAuthorized)))

/-- Section 22.1. Government order for Québec to be bound, assent to Canada’s consent or termination. -/
def quebecAccordOrderRequirementMet (c : Context) (canadaAccordWithinQuebecJurisdiction
    governmentOrderToBeBoundOrAssentOrTerminate : Prop) : Prop :=
  c.sectionApplies "22.1" ∧ canadaAccordWithinQuebecJurisdiction ∧
    governmentOrderToBeBoundOrAssentOrTerminate

/-- Section 22.2. Criteria and tabling formalities for important commitments. -/
def importantCommitmentTablingRequirementsMet (c : Context) (statutoryImportantCommitment
    tabledByMinister explanatoryNoteAccompanies applicableReservationsIncluded : Prop) : Prop :=
  c.sectionApplies "22.2" ∧ statutoryImportantCommitment ∧ tabledByMinister ∧
    explanatoryNoteAccompanies ∧ applicableReservationsIncluded

/-- Section 22.3. Ten-day wait and two-hour debate subject to unanimous exception. -/
def importantCommitmentDebateRequirementsMet (c : Context) (unanimousAssemblyDecisionOtherwise :
    Prop) (daysSinceTabling debateMinutes : Nat) : Prop :=
  c.sectionApplies "22.3" ∧ (unanimousAssemblyDecisionOtherwise ∨ (10 ≤ daysSinceTabling ∧
    debateMinutes = 120))

/-- Section 22.4. Prior National Assembly approval before ratification or order, subject to urgency. -/
def approvalRequiredBeforeOrdinaryRatificationOrOrder (c : Context) (importantCommitment
    ratificationOrSection221Order urgencyException : Prop) : Prop :=
  c.sectionApplies "22.4" ∧ importantCommitment ∧ ratificationOrSection221Order ∧ ¬
    urgencyException

/-- Section 22.5. Urgent executive action before tabling or approval, with follow-up tabling deadline. -/
def urgentRatificationOrOrderAvailable (c : Context) (importantAgreementOrAccord urgent
    governmentActs : Prop) : Prop :=
  c.sectionApplies "22.5" ∧ importantAgreementOrAccord ∧ urgent ∧ governmentActs

/-- Section 22.6. Imports §§22.2–22.5 for covered denunciation or termination. -/
def terminationProcedureApplies (c : Context)
    (denunciationOfImportantAgreementOrSection221TerminationOrder : Prop) : Prop :=
  c.sectionApplies "22.6" ∧ denunciationOfImportantAgreementOrSection221TerminationOrder

/-- Section 22.6.1. Joint functions for trade agreements and specific Economy Minister function in §22.1. -/
def internationalTradeFunctionsProperlyExercised (c : Context) (internationalTradeAgreement
    functionUnderSections222Through226 jointlyWithEconomyMinister
    functionUnderSection221FirstParagraph exercisedByEconomyMinister : Prop) : Prop :=
  c.sectionApplies "22.6.1" ∧ internationalTradeAgreement ∧ (functionUnderSections222Through226 →
    jointlyWithEconomyMinister) ∧ (functionUnderSection221FirstParagraph →
    exercisedByEconomyMinister)

/-- Section 22.7. Fulfilment and publication of international commitments. -/
def commitmentFulfilmentAndPublicationDutiesMet (c : Context) (commitmentFulfilmentAssured
    publishedInCompilation : Prop) : Prop :=
  c.sectionApplies "22.7" ∧ commitmentFulfilmentAssured ∧ publishedInCompilation

/-- Section 23. Prior written authorization, nullity and responsible-Minister negotiation. -/
def coveredLocalEntityForeignAgreementNull (c : Context)
    (coveredEducationOrMunicipalBodyOrAffiliateOrGroup coveredForeignCounterparty
    priorWrittenMinisterialAuthorization exemptionApplies : Prop) : Prop :=
  c.sectionApplies "23" ∧ coveredEducationOrMunicipalBodyOrAffiliateOrGroup ∧
    coveredForeignCounterparty ∧ ¬ priorWrittenMinisterialAuthorization ∧ ¬ exemptionApplies

/-- Section 24. Public agency classification, prior authorization and nullity. -/
def coveredPublicAgencyForeignAgreementNull (c : Context) (coveredPublicAgencyOrAffiliateOrGroup
    coveredForeignCounterparty priorWrittenMinisterialAuthorization exemptionApplies : Prop) : Prop :=
  c.sectionApplies "24" ∧ coveredPublicAgencyOrAffiliateOrGroup ∧ coveredForeignCounterparty ∧
    ¬ priorWrittenMinisterialAuthorization ∧ ¬ exemptionApplies

/-- Section 25. Program development and implementation under Québec participation agreements with Canada. -/
def cooperationProgramDutiesMet (c : Context) (coveredCanadaAgreement
    concernedDepartmentsCooperate programsDevelopedAndImplemented : Prop) : Prop :=
  c.sectionApplies "25" ∧ coveredCanadaAgreement ∧ concernedDepartmentsCooperate ∧
    programsDevelopedAndImplemented

/-- Section 26. Government exemption power and interparliamentary exception. -/
def internationalCommitmentExemptionApplies (c : Context) (coveredAgreementAccordCommitmentOrClass
    governmentExemptionConditionsMet interparliamentaryAgreement : Prop) : Prop :=
  c.sectionApplies "26" ∧ ((coveredAgreementAccordCommitmentOrClass ∧
    governmentExemptionConditionsMet) ∨ interparliamentaryAgreement)

/-- Section 27. Ministerial direction of Québec representation abroad. -/
def ministerDirectsForeignRepresentation (c : Context) (quebecRepresentationOnForeignSoil : Prop)
    : Prop :=
  c.sectionApplies "27" ∧ quebecRepresentationOnForeignSoil

/-- Section 28. Government establishes delegations and appoints covered representatives. -/
def governmentMayEstablishForeignRepresentation (c : Context) (ministerProposed
    coveredQuebecRepresentationAbroad : Prop) : Prop :=
  c.sectionApplies "28" ∧ ministerProposed ∧ coveredQuebecRepresentationAbroad

/-- Section 29. Canada agreements for personnel posted within diplomatic or consular missions. -/
def ministerMayConcludeCanadaMissionAgreement (c : Context) (accordWithGovernmentOfCanada
    applicableLawMet deploymentToCanadianDiplomaticOrConsularMission : Prop) : Prop :=
  c.sectionApplies "29" ∧ accordWithGovernmentOfCanada ∧ applicableLawMet ∧
    deploymentToCanadianDiplomaticOrConsularMission

/-- Section 5. The written instrument must specify and identify the subdelegation. -/
def deputyMinisterSubdelegationFormalitiesMet (c : Context)
    (instrumentAuthorizesSpecifiedDuties subdelegateIdentifiedPublicServantOrEmployee : Prop) :
    Prop :=
  c.sectionApplies "5" ∧ instrumentAuthorizesSpecifiedDuties ∧
    subdelegateIdentifiedPublicServantOrEmployee

def ministerialDelegateSignatureHasMinisterialEffect (c : Context)
    (writtenMinisterialAuthorization agreementSignedWithinAuthorization : Prop) : Prop :=
  c.sectionApplies "20" ∧ writtenMinisterialAuthorization ∧ agreementSignedWithinAuthorization

def importantInternationalAgreementFormalitiesMet (c : Context)
    (importantAgreement effectivePrimeMinisterOrMinisterSignature governmentRatified
     assemblyApproved verifiedSection225UrgencyException : Prop) : Prop :=
  c.sectionApplies "20" ∧ importantAgreement ∧ effectivePrimeMinisterOrMinisterSignature ∧
    governmentRatified ∧ (assemblyApproved ∨ verifiedSection225UrgencyException)

/-- Section 22.2. Each alternative is a verified finding within the Minister's assessment. -/
def commitmentClassifiedAsImportant (c : Context)
    (coveredAgreementAccordOrRelatedInstrument requiresLegislationRegulationTaxOrImportantObligation
     concernsHumanRights concernsTrade ministerConsidersTablingAppropriate : Prop) : Prop :=
  c.sectionApplies "22.2" ∧ coveredAgreementAccordOrRelatedInstrument ∧
    (requiresLegislationRegulationTaxOrImportantObligation ∨ concernsHumanRights ∨ concernsTrade ∨
      ministerConsidersTablingAppropriate)

def motionNeedsNoPriorNotice (c : Context) (presentedImmediatelyAfterCommitmentTabled : Prop) :
    Prop :=
  c.sectionApplies "22.3" ∧ presentedImmediatelyAfterCommitmentTabled

def urgentCommitmentFollowUpTablingMet (c : Context)
    (coveredUrgentRatificationOrOrder tabledWithStatementOfReasons : Prop)
    (daysAfterActionOrResumptionAsApplicable : Nat) : Prop :=
  c.sectionApplies "22.5" ∧ coveredUrgentRatificationOrOrder ∧ tabledWithStatementOfReasons ∧
    daysAfterActionOrResumptionAsApplicable ≤ 30

def qualifiesAsPublicAgency (c : Context)
    (legalPersonOrAgencyOutsideSection23 governmentOrMinisterAppointsMajority
     employeesAppointedUnderPublicServiceAct overHalfResourcesFromConsolidatedRevenueFund :
      Prop) : Prop :=
  c.sectionApplies "24" ∧ legalPersonOrAgencyOutsideSection23 ∧
    (governmentOrMinisterAppointsMajority ∨ employeesAppointedUnderPublicServiceAct ∨
      overHalfResourcesFromConsolidatedRevenueFund)

end QuebecLaw.InternationalRelations.Provisions001To043
