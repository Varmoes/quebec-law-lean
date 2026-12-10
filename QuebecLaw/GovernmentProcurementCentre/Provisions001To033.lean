namespace QuebecLaw.GovernmentProcurementCentre.Provisions001To033

/-- Verify the applicable statutory edition, commencement and case-specific scope. -/
structure Context where
  sectionApplies : Nat → Prop

/-- Section 1. Establishes Centre as a legal person and State mandatary. -/
def centreHasLegalPersonalityAndStateMandate (c : Context) : Prop :=
  c.sectionApplies 1

/-- Section 2. Centre binds itself when acting in its own name, and its property is available to satisfy its obligations. -/
def centreAloneBoundWhenActingInOwnName (c : Context) (actedInOwnName : Prop) : Prop :=
  c.sectionApplies 2 ∧ actedInOwnName

/-- Section 3. Head office in national capital and concurrent Gazette and online notice. -/
def headOfficeAndPublicationComply (c : Context) (nationalCapital locationDeterminedByCentre
    gazetteNotice concurrentWebsiteNotice : Prop) : Prop :=
  c.sectionApplies 3 ∧ nationalCapital ∧ locationDeterminedByCentre ∧ gazetteNotice ∧
    concurrentWebsiteNotice

/-- Section 4. Body definition and Government exclusions or designations. -/
def bodyFallsWithinStatutoryDefinition (c : Context) (bodyUnderPublicContractingSection4
    excludedByGovernment separatelyDesignated : Prop) : Prop :=
  c.sectionApplies 4 ∧ ((bodyUnderPublicContractingSection4 ∧ ¬ excludedByGovernment) ∨
    separatelyDesignated)

/-- Section 5. Acquisition, management, cooperative planning, participation and information duties. -/
def procurementManagementDutiesMet (c : Context) (acquiresByGroupOrMandate
    takesChairInstructionsIntoAccount collaborativePlanning
    stakeholdersWithRequiredExpertiseInvolved managementInformationProduced : Prop) : Prop :=
  c.sectionApplies 5 ∧ acquiresByGroupOrMandate ∧ takesChairInstructionsIntoAccount ∧
    collaborativePlanning ∧ stakeholdersWithRequiredExpertiseInvolved ∧
    managementInformationProduced

/-- Section 6. Consult affected bodies for specific needs beyond commodity procurement. -/
def specificNeedsConsultationRequired (c : Context) (publicBodiesCovered
    specificNeedsBeyondCommodity : Prop) : Prop :=
  c.sectionApplies 6 ∧ publicBodiesCovered ∧ specificNeedsBeyondCommodity

/-- Section 7. Advice on matters referred within jurisdiction and considered recommendations. -/
def centreOpinionRequired (c : Context) (requestedByTreasuryBoardChairOrGovernment
    withinJurisdiction : Prop) : Prop :=
  c.sectionApplies 7 ∧ requestedByTreasuryBoardChairOrGovernment ∧ withinJurisdiction

/-- Section 8. Procurement plan, required content and transmission. -/
def procurementPlanRequirementMet (c : Context) (planAssessesPublicBodyNeeds sentToConseilDuTresor
    chairRequirementsMet : Prop) : Prop :=
  c.sectionApplies 8 ∧ planAssessesPublicBodyNeeds ∧ sentToConseilDuTresor ∧ chairRequirementsMet

/-- Section 9. Exclusive Centre use under a competent order, subject to incompatible provisions and chair priority. -/
def exclusiveCentreUseRequired (c : Context) (publicBody effectiveOrderCoversGoodOrService
    issuerHasAuthorityOverBody conflictingStatutoryProvision : Prop) : Prop :=
  c.sectionApplies 9 ∧ publicBody ∧ effectiveOrderCoversGoodOrService ∧ issuerHasAuthorityOverBody
    ∧ ¬ conflictingStatutoryProvision

/-- Section 10. Notice to chair and responsible Minister, and conditions for further action. -/
def centreNoncomplianceNoticeRequired (c : Context) (publicBodyRefusesOrFails
    coveredBySection9Order : Prop) : Prop :=
  c.sectionApplies 10 ∧ publicBodyRefusesOrFails ∧ coveredBySection9Order

/-- Section 11. Chair may set joint procurement targets including voluntary participation. -/
def chairMaySetJointProcurementTargets (c : Context) (applicablePublicBody jointProcurementTarget
    : Prop) : Prop :=
  c.sectionApplies 11 ∧ applicablePublicBody ∧ jointProcurementTarget

/-- Section 12. Centre has powers to contract on behalf and at expense of public body. -/
def centreMayContractForPublicBody (c : Context) (contractForPublicBody atBodysExpense : Prop) :
    Prop :=
  c.sectionApplies 12 ∧ contractForPublicBody ∧ atBodysExpense

/-- Section 13. Centre manages procurement litigation and may participate as mandatary. -/
def litigationManagementRequired (c : Context) (litigationConcernsCentreProcurementForPublicBody :
    Prop) : Prop :=
  c.sectionApplies 13 ∧ litigationConcernsCentreProcurementForPublicBody

/-- Section 14. Liability exoneration excludes intentional or gross fault and public tendering intervention. -/
def centreLiabilityExonerationApplies (c : Context) (bodyUsedCentre injuryArisesFromIntervention
    intentionalOrGrossFault interventionInPublicContractTendering : Prop) : Prop :=
  c.sectionApplies 14 ∧ bodyUsedCentre ∧ injuryArisesFromIntervention ∧ ¬ intentionalOrGrossFault
    ∧ ¬ interventionInPublicContractTendering

/-- Section 15. Binding procurement directives and priority of chair directives. -/
def procurementDirectiveIsBinding (c : Context) (competentIssuer procurementDirective
    concernedCentreOrPublicBody : Prop) : Prop :=
  c.sectionApplies 15 ∧ competentIssuer ∧ procurementDirective ∧ concernedCentreOrPublicBody

/-- Section 16. Conseil du trésor may authorize alternate conditions, with classified exceptions. -/
def differentProcurementConditionsAuthorized (c : Context) (publicBody conseilDuTresorAuthorized
    applicableConditionsMet : Prop) : Prop :=
  c.sectionApplies 16 ∧ publicBody ∧ conseilDuTresorAuthorized ∧ applicableConditionsMet

/-- Section 17. Disposal services subject to incompatible provisions. -/
def centreMayDisposeOfUnneededProperty (c : Context) (propertyNoLongerNeededByPublicBody
    conflictingProvision : Prop) : Prop :=
  c.sectionApplies 17 ∧ propertyNoLongerNeededByPublicBody ∧ ¬ conflictingProvision

/-- Section 18. Services to other clients only while protecting priority public-body services. -/
def otherPersonOrEntityServiceAllowed (c : Context) (otherPersonOrEntity
    publicBodyServicesRemainPrioritized noReductionOrRestrictionOfPublicBodyServices : Prop) :
    Prop :=
  c.sectionApplies 18 ∧ otherPersonOrEntity ∧ publicBodyServicesRemainPrioritized ∧
    noReductionOrRestrictionOfPublicBodyServices

/-- Section 19. Government appoints qualified candidate for term up to five years. -/
def presidentAppointmentComplies (c : Context) (appointedByGovernment
    declaredQualifiedByStatutorySelectionCommittee : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies 19 ∧ appointedByGovernment ∧ declaredQualifiedByStatutorySelectionCommittee ∧
    termYears ≤ 5

/-- Section 20. President and chief executive administers and directs the centre full-time. -/
def presidentDutiesAndFullTimeRequirementMet (c : Context) (administersAndDirectsCentre fullTime :
    Prop) : Prop :=
  c.sectionApplies 20 ∧ administersAndDirectsCentre ∧ fullTime

/-- Section 21. Government appointment on chair’s recommendation, full-time and up to four years. -/
def vicePresidentAppointmentComplies (c : Context) (governmentAppointed chairRecommended
    governmentEmploymentTerms fullTime : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies 21 ∧ governmentAppointed ∧ chairRecommended ∧ governmentEmploymentTerms ∧
    fullTime ∧ termYears ≤ 4

/-- Section 22. Designated vice-president replaces absent or unavailable president. -/
def replacementVicePresidentMayAct (c : Context) (presidentAbsentOrUnable
    presidentDesignatedVicePresident : Prop) : Prop :=
  c.sectionApplies 22 ∧ presidentAbsentOrUnable ∧ presidentDesignatedVicePresident

/-- Section 23. Internal management bylaw power. -/
def centreInternalBylawAuthorityAvailable (c : Context) (forInternalManagement : Prop) : Prop :=
  c.sectionApplies 23 ∧ forInternalManagement

/-- Section 24. Authenticity upon certification by authorized person. -/
def centreDocumentAuthentic (c : Context) (centreDocumentOrCopy certifiedTrueByAuthorizedPerson :
    Prop) : Prop :=
  c.sectionApplies 24 ∧ centreDocumentOrCopy ∧ certifiedTrueByAuthorizedPerson

/-- Section 25. Binding signatures and bylaw limits on staff authority. -/
def signedDocumentBindsCentre (c : Context) (listedOfficerSigned authorizedStaffSigned
    withinBylawExtent : Prop) : Prop :=
  c.sectionApplies 25 ∧ (listedOfficerSigned ∨ (authorizedStaffSigned ∧ withinBylawExtent))

/-- Section 26. Bylaw may authorize signatures through an information-technology process. -/
def technicalSignatureProcessAllowed (c : Context) (bylawCoversDocumentAndProcess
    bylawConditionsMet : Prop) : Prop :=
  c.sectionApplies 26 ∧ bylawCoversDocumentAndProcess ∧ bylawConditionsMet

/-- Section 27. Governance committee composition, two independent members and chair designation. -/
def governanceCommitteeCompositionComplies (c : Context)
    (requiredStatutoryOfficeholdersOrDesignatePresent independentMembersGovernmentAppointed
    secretaryChairsCommittee : Prop) (independentMembers : Nat) : Prop :=
  c.sectionApplies 27 ∧ requiredStatutoryOfficeholdersOrDesignatePresent ∧
    independentMembersGovernmentAppointed ∧ secretaryChairsCommittee ∧ independentMembers = 2

/-- Section 28. Oversight of procurement transparency, contracting and consultation, and other governance duties. -/
def governanceCommitteeResponsibilitiesMet (c : Context)
    (policyAndTransparencyProcurementOversight contractingPolicyCompliance consultationProcesses
    governanceEthicsAndOtherStatutoryDutiesMet : Prop) : Prop :=
  c.sectionApplies 28 ∧ policyAndTransparencyProcurementOversight ∧ contractingPolicyCompliance ∧
    consultationProcesses ∧ governanceEthicsAndOtherStatutoryDutiesMet

/-- Section 29. Governance committee meets at least every three months and more often if needed. -/
def governanceCommitteeMeetingFrequencyMet (c : Context) (anyNecessaryAdditionalMeetingsHeld :
    Prop) (monthsBetweenRegularMeetings : Nat) : Prop :=
  c.sectionApplies 29 ∧ anyNecessaryAdditionalMeetingsHeld ∧ monthsBetweenRegularMeetings ≤ 3

/-- Section 30. Three independent audit committee members with consultation and expertise. -/
def auditCommitteeCompositionComplies (c : Context) (chairAppointed membersQualifyAsIndependent
    responsibleMinistersConsulted collectiveExpertiseAdequate : Prop) (members : Nat) : Prop :=
  c.sectionApplies 30 ∧ chairAppointed ∧ membersQualifyAsIndependent ∧
    responsibleMinistersConsulted ∧ collectiveExpertiseAdequate ∧ members = 3

/-- Section 31. Audit oversight of consultation, resource plan, controls, risks, compliance and reporting. -/
def auditCommitteeResponsibilitiesMet (c : Context) (consultationOversight resourcePlanFollowUp
    internalControlAndRiskOversight financialEthicalLegalAndReportingOversight : Prop) : Prop :=
  c.sectionApplies 31 ∧ consultationOversight ∧ resourcePlanFollowUp ∧
    internalControlAndRiskOversight ∧ financialEthicalLegalAndReportingOversight

/-- Section 32. Audit committee meets at least twice yearly and more if necessary. -/
def auditCommitteeMeetingFrequencyMet (c : Context) (anyNecessaryAdditionalMeetingsHeld : Prop)
    (meetingsInYear : Nat) : Prop :=
  c.sectionApplies 32 ∧ anyNecessaryAdditionalMeetingsHeld ∧ 2 ≤ meetingsInYear

/-- Section 33. Committees may demand relevant documents and information. Covered actors must communicate them and facilitate review. -/
def committeeInformationRequestWithinAuthority (c : Context) (governanceOrAuditCommittee
    withinCommitteeFunctions informationUsedByCentre : Prop) : Prop :=
  c.sectionApplies 33 ∧ governanceOrAuditCommittee ∧ withinCommitteeFunctions ∧
    informationUsedByCentre

/-- Section 1. The alternative name or acronym decision is posted when it is sent. -/
def alternateCentreNameFormalitiesMet (c : Context)
    (chairApproved decisionSentToEnterpriseRegistrar concurrentlyPostedOnline : Prop) : Prop :=
  c.sectionApplies 1 ∧ chairApproved ∧ decisionSentToEnterpriseRegistrar ∧ concurrentlyPostedOnline

def centrePropertyMaySatisfyObligations (c : Context)
    (centrePropertyInStateDomain enforcementOfCentresObligation : Prop) : Prop :=
  c.sectionApplies 2 ∧ centrePropertyInStateDomain ∧ enforcementOfCentresObligation

def treasuryBoardChairOrderPrevails (c : Context)
    (chairOrderIncompatibleWithSectorMinisterOrderOnSameSubject : Prop) : Prop :=
  c.sectionApplies 9 ∧ chairOrderIncompatibleWithSectorMinisterOrderOnSameSubject

def ministerMustInformChiefExecutive (c : Context) (ministerInformedByCentre : Prop) : Prop :=
  c.sectionApplies 10 ∧ ministerInformedByCentre

def ministerMayRequireCorrectiveMeasuresOrWithholdFunding (c : Context)
    (previousMeasuresNotCompliedWithOrNotDiligentlyImplemented : Prop) : Prop :=
  c.sectionApplies 10 ∧ previousMeasuresNotCompliedWithOrNotDiligentlyImplemented

def centreMayParticipateAsLitigationMandatary (c : Context)
    (proceedingConcernsProcurementRightsOfPublicBody : Prop) : Prop :=
  c.sectionApplies 13 ∧ proceedingConcernsProcurementRightsOfPublicBody

def treasuryBoardChairDirectivePrevails (c : Context)
    (chairDirectiveIncompatibleWithSectorMinisterDirectiveOnSameSubject : Prop) : Prop :=
  c.sectionApplies 15 ∧ chairDirectiveIncompatibleWithSectorMinisterDirectiveOnSameSubject

def differentConditionsAuthorizationNotRequired (c : Context)
    (publicBody noPublicFundsUsed emergencyMutualAgreementUnderPublicContractingAct
     unforeseeableEventsJustification : Prop) : Prop :=
  c.sectionApplies 16 ∧ publicBody ∧
    (noPublicFundsUsed ∨
      (emergencyMutualAgreementUnderPublicContractingAct ∧ unforeseeableEventsJustification))

def alternativeProcurementNoticeRequirementMet (c : Context)
    (authorizationExceptionUsed chiefExecutiveInformedChair includedCircumstancesOrReasons :
      Prop) : Prop :=
  c.sectionApplies 16 ∧ authorizationExceptionUsed ∧ chiefExecutiveInformedChair ∧
    includedCircumstancesOrReasons

def committeeInformationResponseRequirementMet (c : Context)
    (coveredOfficerEmployeeOrMandatary validCommitteeRequest
     informationCommunicatedAndExaminationFacilitated : Prop) : Prop :=
  c.sectionApplies 33 ∧ coveredOfficerEmployeeOrMandatary ∧
    (validCommitteeRequest → informationCommunicatedAndExaminationFacilitated)

end QuebecLaw.GovernmentProcurementCentre.Provisions001To033
