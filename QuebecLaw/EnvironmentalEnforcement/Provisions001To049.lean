namespace QuebecLaw.EnvironmentalEnforcement.Provisions001To049

/-- M-11.6, s. 1. Identifies compliance verification of listed Acts as statutory purpose. -/
def compliancePurposeWithinScope (concernedAct complianceVerification : Prop) : Prop :=
  concernedAct ∧ complianceVerification

/-- M-11.6, s. 2. Acts concerned include listed enactments and their regulations. -/
def actsConcernedDefinitionApplies (actListedInSection1 regulationUnderListedAct : Prop) : Prop :=
  actListedInSection1 ∨ regulationUnderListedAct

/-- M-11.6, s. 3. Act binds the State. -/
def stateBoundByAct : Prop :=
  True

/-- M-11.6, s. 4. Minister’s ordinary inspector appointment class. -/
def ordinaryInspectorDesignationAvailable (governmentEmployeeOrHolderInStateMandataryBody : Prop) : Prop :=
  governmentEmployeeOrHolderInStateMandataryBody

/-- M-11.6, s. 5. General inspection entry context. -/
def inspectionGeneralEntryContext (designatedInspector reasonableTime statutoryCompliancePurpose : Prop) : Prop :=
  designatedInspector ∧ reasonableTime ∧ statutoryCompliancePurpose

/-- M-11.6, s. 6. Potential evidence is one statutory seizure class. -/
def thingWithinStatutoryEvidenceSeizureClass (mayProveOffenceUnderActOrConcernedActs : Prop) : Prop :=
  mayProveOffenceUnderActOrConcernedActs

/-- M-11.6, s. 7. Specified occupants, custodians and persons present must assist inspection. -/
def inspectionAssistanceRequired (coveredOccupantCustodianOrPersonFound lawfulInspection : Prop) : Prop :=
  coveredOccupantCustodianOrPersonFound ∧ lawfulInspection

/-- M-11.6, s. 8. Ordinary designation class for penal investigators. -/
def ordinaryPenalInvestigatorDesignationAvailable (governmentEmployeeOrHolderInStateMandataryBody : Prop) : Prop :=
  governmentEmployeeOrHolderInStateMandataryBody

/-- M-11.6, s. 9. Judicial authorization application gate. -/
def penalInvestigatorMayApplyForAuthorization (investigationOfRelevantOffence reasonableGroundsOffenceCommitted : Prop) : Prop :=
  investigationOfRelevantOffence ∧ reasonableGroundsOffenceCommitted

/-- M-11.6, s. 10. Statutory urgency grounds for the ordinary non-dwelling case. -/
def ordinaryNonDwellingUrgencyGround (timeToObtainAuthorizationMayEndangerPeople mayCauseSeriousHarm mayResultInEvidenceLoss : Prop) : Prop :=
  timeToObtainAuthorizationMayEndangerPeople ∨ mayCauseSeriousHarm ∨ mayResultInEvidenceLoss

/-- M-11.6, s. 11. Investigation justification requires functions and prior approval. -/
def investigativeJustificationGate (withinInvestigativeFunctions priorAuthorizationFromImmediateSuperior : Prop) : Prop :=
  withinInvestigativeFunctions ∧ priorAuthorizationFromImmediateSuperior

/-- M-11.6, s. 12. Section 6 second paragraph applies to penal investigator seizures. -/
def investigatorSeizureDispositionRulesApply (thingSeizedByPenalInvestigator : Prop) : Prop :=
  thingSeizedByPenalInvestigator

/-- M-11.6, s. 13. Administrative designation confined to non-penal matters under covered Acts. -/
def administrativeInvestigatorDesignationScope (matterConcernsActOrActsConcerned penalMatter : Prop) : Prop :=
  matterConcernsActOrActsConcerned ∧ ¬ penalMatter

/-- M-11.6, s. 14. Thirty-day request based on contaminant-related harm. -/
def contaminantInvestigationRequestTimely (daysSinceHarmAscertained : Nat) (believedContaminantCausedHealthHarmOrPropertyDamage : Prop) : Prop :=
  daysSinceHarmAscertained ≤ 30 ∧ believedContaminantCausedHealthHarmOrPropertyDamage

/-- M-11.6, s. 15. Report distribution to named recipients. -/
def administrativeReportDistributionSatisfied (sentToPresumedResponsible sentToComplainant sentToConcernedMunicipality : Prop) : Prop :=
  sentToPresumedResponsible ∧ sentToComplainant ∧ sentToConcernedMunicipality

/-- M-11.6, s. 16. Commissioner immunity in administrative investigations. -/
def administrativeInquiryCommissionerImmunityScope (ministerOrAppointedInvestigator administrativeInvestigation : Prop) : Prop :=
  ministerOrAppointedInvestigator ∧ administrativeInvestigation

/-- M-11.6, s. 17. Designee can require remedial measures after ascertained failure. -/
def remedialMeasureNoticeGate (ministerDesignee failureAscertainedInInspectionOrInvestigation measureToRestoreCompliance : Prop) : Prop :=
  ministerDesignee ∧ failureAscertainedInInspectionOrInvestigation ∧ measureToRestoreCompliance

/-- M-11.6, s. 18. Written review application within 30 days of execution notice. -/
def executionNoticeReviewRequestTimely (daysSinceNotification : Nat) (concernedPerson writtenApplicationToReviewOffice : Prop) : Prop :=
  daysSinceNotification ≤ 30 ∧ concernedPerson ∧ writtenApplicationToReviewOffice

/-- M-11.6, s. 19. Authorized persons may enter private land for required statutory work. -/
def privateLandWorkEntryGate (authorizedByMinister workRequiredUnderActOrActsConcerned : Prop) : Prop :=
  authorizedByMinister ∧ workRequiredUnderActOrActsConcerned

/-- M-11.6, s. 20. Protection from prosecution for qualifying good-faith official acts or omissions. -/
def goodFaithProsecutionBar (protectedPerson actOrOmissionInPerformanceOfDuties goodFaith : Prop) : Prop :=
  protectedPerson ∧ actOrOmissionInPerformanceOfDuties ∧ goodFaith

/-- M-11.6, s. 21. Minister develops and makes penalty framework public. -/
def penaltyFrameworkDutySatisfied (frameworkDeveloped frameworkMadePublic : Prop) : Prop :=
  frameworkDeveloped ∧ frameworkMadePublic

/-- M-11.6, s. 22. Penalty imposed by designee and notified by notice of claim. -/
def administrativePenaltyNoticeGate (ministerDesignee notifiedBySection63NoticeOfClaim : Prop) : Prop :=
  ministerDesignee ∧ notifiedBySection63NoticeOfClaim

/-- M-11.6, s. 23. Penalty amounts for qualifying obstruction. -/
def obstructionAdministrativePenaltyAmountMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 500 else 2500)

/-- M-11.6, s. 24. Penalty amounts for noncompliance with execution notice. -/
def executionNoticeAdministrativePenaltyAmountMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 1000 else 5000)

/-- M-11.6, s. 25. Prior offence statement bars notice of administrative penalty for same contravention. -/
def priorStatementBarsPenaltyNotification (statementOfOffenceAlreadyServedForSameContravention : Prop) : Prop :=
  statementOfOffenceAlreadyServedForSameContravention

/-- M-11.6, s. 26. Notice may call for immediate remediation following verified noncompliance. -/
def noncomplianceNoticeAvailable (failureAscertainedUnderActOrActsConcerned : Prop) : Prop :=
  failureAscertainedUnderActOrActsConcerned

/-- M-11.6, s. 27. Repeating daily failure rule for administrative penalties. -/
def separateAdministrativeFailuresPerDay (sanctionableFailure continuesMoreThanOneDay : Prop) : Prop :=
  sanctionableFailure ∧ continuesMoreThanOneDay

/-- M-11.6, s. 28. Two-year prescription from ascertainment. -/
def administrativePenaltyPrescriptionElapsed (twoYearsSinceFailureAscertained : Prop) : Prop :=
  twoYearsSinceFailureAscertained

/-- M-11.6, s. 29. Thirty-day written penalty review request. -/
def administrativePenaltyReviewTimely (daysAfterClaimNotice : Nat) (writtenApplicationToReviewOffice : Prop) : Prop :=
  daysAfterClaimNotice ≤ 30 ∧ writtenApplicationToReviewOffice

/-- M-11.6, s. 30. Delegated regulation may identify sanctionable provisions. -/
def regulatoryAdministrativePenaltyDesignationAvailable (madeByGovernmentOrMinisterUnderCoveredAct designatesRegulatoryNoncompliance : Prop) : Prop :=
  madeByGovernmentOrMinisterUnderCoveredAct ∧ designatesRegulatoryNoncompliance

/-- M-11.6, s. 30. Default caps unless a covered Act provides otherwise. -/
def regulatoryAdministrativePenaltyWithinDefaultCap
    (naturalPerson : Bool) (maximumDollars : Nat) : Prop :=
  maximumDollars ≤ (if naturalPerson then 2000 else 10000)

/-- M-11.6, s. 31. Chapter excludes pardoned criminal convictions. -/
def pardonedCriminalConvictionExcludedFromAuthorizationChapter (criminalConviction pardonObtained : Prop) : Prop :=
  criminalConviction ∧ pardonObtained

/-- M-11.6, s. 32. Material false filing or omission as statutory authorization ground. -/
def materialFalseFilingAuthorizationGround (falseFilingOrMaterialOmission relatesToObtainingOrMaintainingAuthorization : Prop) : Prop :=
  falseFilingOrMaterialOmission ∧ relatesToObtainingOrMaintainingAuthorization

/-- M-11.6, s. 33. Specified lender-related convictions can affect borrower authorization. -/
def coveredLenderConvictionGround (coveredLoanFinancesAuthorizedActivity relevantLenderOrRelatedPersonConvictionWithinFiveYears : Prop) : Prop :=
  coveredLoanFinancesAuthorizedActivity ∧ relevantLenderOrRelatedPersonConvictionWithinFiveYears

/-- M-11.6, s. 34. Associated legal person’s qualifying recent convictions form authorization ground. -/
def associatedEntityConvictionGround (coveredDirectorOfficerOrShareholderRelation qualifyingLegalPersonConvictionWithinApplicablePeriod : Prop) : Prop :=
  coveredDirectorOfficerOrShareholderRelation ∧ qualifyingLegalPersonConvictionWithinApplicablePeriod

/-- M-11.6, s. 35. Public interest and listed procurement ineligibility support authorization action. -/
def ineligibleRegisterAuthorizationGround (publicInterestReason applicantOrHolderListedInIneligibilityRegister : Prop) : Prop :=
  publicInterestReason ∧ applicantOrHolderListedInIneligibilityRegister

/-- M-11.6, s. 36. Project authorization intervention grounds. -/
def authorizedProjectComplianceGround (violatesAuthorizationOrUsesWrongPurpose violatesEnablingActOrRegulation failedToStartBySpecifiedOrDefaultDeadline : Prop) : Prop :=
  violatesAuthorizationOrUsesWrongPurpose ∨ violatesEnablingActOrRegulation ∨ failedToStartBySpecifiedOrDefaultDeadline

/-- M-11.6, s. 37. New information or qualifying reassessment and adverse-impact opinion gate. -/
def ministerNewInformationInterventionGate (activityAuthorizedUnderConcernedAct qualifyingNewInformationOrReassessment ministerFindsPotentialIrreparableOrSeriousHarm : Prop) : Prop :=
  activityAuthorizedUnderConcernedAct ∧ qualifyingNewInformationOrReassessment ∧ ministerFindsPotentialIrreparableOrSeriousHarm

/-- M-11.6, s. 38. Government project intervention on qualifying ministerial recommendation. -/
def governmentReassessmentInterventionGate (projectAuthorizedByGovernment ministerRecommendsOnSection37Grounds : Prop) : Prop :=
  projectAuthorizedByGovernment ∧ ministerRecommendsOnSection37Grounds

/-- M-11.6, s. 39. Prior notice plus 15 days for observations in ordinary Minister decision branch. -/
def ordinaryAuthorizationPriorNoticeSatisfied (priorNoticeServed : Prop) (daysForObservations : Nat) : Prop :=
  priorNoticeServed ∧ 15 ≤ daysForObservations

/-- M-11.6, s. 40. Decision notice and contest rights statement when required. -/
def authorizationDecisionNotificationSatisfied (decisionNotified contestRightDisclosureIfRequired : Prop) : Prop :=
  decisionNotified ∧ contestRightDisclosureIfRequired

/-- M-11.6, s. 41. Tribunal contest of listed ministerial decisions by concerned person. -/
def ministerAuthorizationDecisionContestAvailable (ministerDecisionUnder32Through37 concernedPerson : Prop) : Prop :=
  ministerDecisionUnder32Through37 ∧ concernedPerson

/-- M-11.6, s. 42. Hindering covered persons as penal ground. -/
def penalObstructionHindranceGround (coveredPerson actingUnderStatutoryPowers hindered : Prop) : Prop :=
  coveredPerson ∧ actingUnderStatutoryPowers ∧ hindered

/-- M-11.6, s. 43. Fines for execution-notice offence by offender class. -/
def executionNoticeOffenceFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 5000 ≤ dollars ∧ dollars ≤ 500000 else 15000 ≤ dollars ∧ dollars ≤ 3000000

/-- M-11.6, s. 44. Fines for breach of section 55 judicial order by class. -/
def judicialOrderOffenceFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 10000 ≤ dollars ∧ dollars ≤ 1000000 else 30000 ≤ dollars ∧ dollars ≤ 6000000

/-- M-11.6, s. 45. Caps on regulatory maximum fines. -/
def regulatoryOffenceMaximumFineWithinCap (naturalPerson : Bool) (maximumDollars : Nat) : Prop :=
  maximumDollars ≤ (if naturalPerson then 1000000 else 6000000)

/-- M-11.6, s. 46. Double for second and triple for later offences. -/
def ordinaryRepeatFineMultiplierMatches (offenceNumber factor : Nat) : Prop :=
  factor = (if offenceNumber = 2 then 2 else if 2 < offenceNumber then 3 else 1)

/-- M-11.6, s. 47. Covered director or officer minimum and maximum fines doubled. -/
def officerFineEqualsTwiceNaturalPersonFine (naturalPersonFine officerFine : Nat) : Prop :=
  officerFine = 2 * naturalPersonFine

/-- M-11.6, s. 48. Continuing offence treated separately by day. -/
def separatePenalOffencesPerDay (offenceContinuesForMoreThanOneDay : Prop) : Prop :=
  offenceContinuesForMoreThanOneDay

/-- M-11.6, s. 49. Aid or inducement gives rise to liability for underlying offence. -/
def participationOffenceGate (underlyingOffence establishedAidOrInducement : Prop) : Prop :=
  underlyingOffence ∧ establishedAidOrInducement

end QuebecLaw.EnvironmentalEnforcement.Provisions001To049
