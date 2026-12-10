namespace QuebecLaw.QuebecPensionPlan.AustriaSchedules

inductive Party where
  | quebec
  | austria
  deriving DecidableEq

/-- Understanding art. 3. The last alternative covers derivative rights. -/
def personalScope (understandingApplies subjectToQuebec subjectToAustria
    derivesRightsFromCoveredPerson : Prop) : Prop :=
  understandingApplies ∧ (subjectToQuebec ∨ subjectToAustria ∨ derivesRightsFromCoveredPerson)

/-- Understanding art. 6, subject to arts. 7–10. -/
def workplaceLaw (understandingApplies workedInTerritory noSpecialRuleApplies : Prop)
    (territory governingLaw : Party) : Prop :=
  understandingApplies ∧ workedInTerritory ∧ noSpecialRuleApplies ∧ governingLaw = territory

/-- Understanding art. 7. -/
def selfEmploymentLaw (understandingApplies compulsorilyCoveredByBoth residesInParty : Prop)
    (residence governingLaw : Party) : Prop :=
  understandingApplies ∧ compulsorilyCoveredByBoth ∧ residesInParty ∧ governingLaw = residence

/-- Understanding art. 8. Months are counted from one. -/
def detachmentLaw (understandingApplies employedAndSubjectToSendingLaw employerSentToOtherParty : Prop)
    (month : Nat) (sendingParty governingLaw : Party) : Prop :=
  understandingApplies ∧ employedAndSubjectToSendingLaw ∧ employerSentToOtherParty ∧
    1 ≤ month ∧ month ≤ 60 ∧ governingLaw = sendingParty

/-- Understanding art. 10. -/
def mayModifyApplicableLaw (understandingApplies bothAuthoritiesConsent : Prop)
    (employeeRequested employerRequested selfEmployedRequested consideredNatureAndCircumstances : Prop) : Prop :=
  understandingApplies ∧ bothAuthoritiesConsent ∧ consideredNatureAndCircumstances ∧
    ((employeeRequested ∧ employerRequested) ∨ selfEmployedRequested)

/-- Understanding art. 11(2)(b). -/
def austrianCreditsResidenceMonth (understandingApplies eligibleResidenceUnderOldAgeSecurity
    overlapsQuebecPensionPlanInsurance : Prop) (daysOfResidence : Nat) : Prop :=
  understandingApplies ∧ eligibleResidenceUnderOldAgeSecurity ∧
    ¬ overlapsQuebecPensionPlanInsurance ∧ 15 ≤ daysOfResidence

/-- Understanding art. 13. Twelve months represent one year of credited insurance. -/
def shortPeriodRule (understandingApplies ineligibleOnDomesticPeriodsAlone : Prop)
    (insuranceMonths : Nat) : Prop :=
  understandingApplies ∧ ineligibleOnDomesticPeriodsAlone ∧ insuranceMonths < 12

/-- Understanding art. 16(2)(a). Months refer to a single certified calendar year. -/
def quebecRecognizesAustrianYear (understandingApplies totalizationRequired austriaCertifies
    includedInQuebecContributoryPeriod : Prop) (months : Nat) : Prop :=
  understandingApplies ∧ totalizationRequired ∧ austriaCertifies ∧
    includedInQuebecContributoryPeriod ∧ 3 ≤ months

/-- Understanding art. 24(2). -/
def authenticationRequirementBarred (understandingApplies documentRequiredUnderUnderstanding : Prop) : Prop :=
  understandingApplies ∧ documentRequiredUnderUnderstanding

/-- Understanding art. 25(2). -/
def languageOnlyRejectionBarred (understandingApplies submittedToCompetentInstitution
    otherPartyOfficialLanguage onlyReasonForRejection : Prop) : Prop :=
  understandingApplies ∧ submittedToCompetentInstitution ∧
    otherPartyOfficialLanguage ∧ onlyReasonForRejection

/-- Understanding art. 26(3). Deadlines and submission dates use the same calendar scale. -/
def timelyCrossBorderSubmission (understandingApplies eligibleSubmission
    submittedToOtherCorrespondingInstitution : Prop) (submissionDate deadline : Nat) : Prop :=
  understandingApplies ∧ eligibleSubmission ∧ submittedToOtherCorrespondingInstitution ∧
    submissionDate ≤ deadline

/-- Understanding art. 27(2). -/
def administrativeDeductionBarred (understandingApplies deductionFromBenefit
    deductionForAdministrativeExpenses : Prop) : Prop :=
  understandingApplies ∧ deductionFromBenefit ∧ deductionForAdministrativeExpenses

/-- Understanding art. 31(1). The month and day are December 31. -/
def terminationYear (notificationYear : Nat) : Nat := notificationYear + 1

/-- Understanding art. 32. Month indices must use a continuous calendar scale. -/
def commencementMonth (quebecReceivedNoticeMonth austriaReceivedNoticeMonth : Nat) : Nat :=
  max quebecReceivedNoticeMonth austriaReceivedNoticeMonth + 3

/-- Administrative Arrangement art. 3(a). -/
def certificateRequired (arrangementApplies coveredByArticle7Or8Or10
    requestFromEmployerOrSelfEmployedPerson : Prop) : Prop :=
  arrangementApplies ∧ coveredByArticle7Or8Or10 ∧ requestFromEmployerOrSelfEmployedPerson

/-- Administrative Arrangement art. 9(b). -/
def reimbursementMustBePaid (arrangementApplies requestWithinArticle9 disputed : Prop) : Prop :=
  arrangementApplies ∧ requestWithinArticle9 ∧ ¬ disputed

/-- Administrative Arrangement art. 11(b). -/
def mayModifyArrangement (arrangementApplies bothCompetentAuthoritiesConsent consentInWriting : Prop) : Prop :=
  arrangementApplies ∧ bothCompetentAuthoritiesConsent ∧ consentInWriting

/-- Understanding art. 1. -/
def nationalUnderUnderstanding (understandingApplies : Prop)
    (party : Party)
    (austrianCitizen canadianCitizen subjectToQuebecNowOrPreviously acquiredQuebecRights : Prop)
    : Prop :=
  understandingApplies ∧
    (match party with | .austria => austrianCitizen | .quebec => canadianCitizen ∧ (subjectToQuebecNowOrPreviously ∨ acquiredQuebecRights))

/-- Understanding art. 2. -/
def materialScopeExtensionApplies (understandingApplies : Prop)
    (extendsCoveredLegislation newCategoryOrBenefit : Prop)
    (effectiveExclusionNotice : Prop)
    : Prop :=
  understandingApplies ∧
    (extendsCoveredLegislation ∧ newCategoryOrBenefit ∧ ¬ effectiveExclusionNotice)

/-- Understanding art. 4. -/
def generalEqualTreatmentRequired (understandingApplies : Prop)
    (subjectToOtherLawOrDerivedBenefits statutoryException : Prop)
    : Prop :=
  understandingApplies ∧
    (subjectToOtherLawOrDerivedBenefits ∧ ¬ statutoryException)

/-- Understanding art. 5. -/
def otherTerritoryBenefitReductionBarred (understandingApplies : Prop)
    (payableToArticle3Person reductionModificationSuspensionOrCancellation solelyResidesOrStaysInOtherTerritory exceptionApplies : Prop)
    : Prop :=
  understandingApplies ∧
    (payableToArticle3Person ∧ reductionModificationSuspensionOrCancellation ∧ solelyResidesOrStaysInOtherTerritory ∧ ¬ exceptionApplies)

/-- Understanding art. 9. -/
def crossBorderGovernmentAssignmentLaw (understandingApplies : Prop)
    (sentByGovernmentOrPublicEmployer toPerformServicesInOtherTerritory viennaConventionAllows : Prop)
    (sending governing : Party)
    : Prop :=
  understandingApplies ∧
    (sentByGovernmentOrPublicEmployer ∧ toPerformServicesInOtherTerritory ∧ viennaConventionAllows ∧ governing = sending)

/-- Understanding art. 12. -/
def thirdStatePeriodsTotalisable (understandingApplies : Prop)
    (bilateralTotalisationInsufficient thirdStateInstrumentProvidesTotalisation qualifyingThirdStatePeriods : Prop)
    : Prop :=
  understandingApplies ∧
    (bilateralTotalisationInsufficient ∧ thirdStateInstrumentProvidesTotalisation ∧ qualifyingThirdStatePeriods)

/-- Understanding art. 14. -/
def austrianSpecialOccupationPeriodsCount (understandingApplies : Prop)
    (specialOccupationCondition correspondingSchemeAvailable periodUnderCorrespondingScheme sameOccupationOrEmployment : Prop)
    : Prop :=
  understandingApplies ∧
    (specialOccupationCondition ∧ ((correspondingSchemeAvailable ∧ periodUnderCorrespondingScheme) ∨ (¬ correspondingSchemeAvailable ∧ sameOccupationOrEmployment)))

/-- Understanding art. 15. -/
def austrianDomesticCalculationApplies (understandingApplies : Prop)
    (domesticallyEntitled usesOnlyAustrianPeriods : Prop)
    : Prop :=
  understandingApplies ∧
    (domesticallyEntitled ∧ usesOnlyAustrianPeriods)

/-- Understanding art. 17. -/
def otherTerritoryBenefitsInKindDue (understandingApplies : Prop)
    (entitledForIndustrialAccidentOrOccupationalDisease staysOrResidesInOtherTerritory homeInstitutionRequestReceived : Prop)
    : Prop :=
  understandingApplies ∧
    (entitledForIndustrialAccidentOrOccupationalDisease ∧ staysOrResidesInOtherTerritory ∧ homeInstitutionRequestReceived)

/-- Understanding art. 18. -/
def lastQualifyingPartyDiseaseLaw (understandingApplies : Prop)
    (diseaseAndQualifyingActivityUnderBoth : Prop)
    (lastQualifyingParty governing : Party)
    : Prop :=
  understandingApplies ∧
    (diseaseAndQualifyingActivityUnderBoth ∧ governing = lastQualifyingParty)

/-- Understanding art. 19. -/
def aggravationSupplementEqualsDifference (understandingApplies : Prop)
    (qualifyingSecondPartyActivityOrAccident : Prop)
    (postAggravationAmount priorAmount supplement : Int)
    : Prop :=
  understandingApplies ∧
    (qualifyingSecondPartyActivityOrAccident ∧ supplement = postAggravationAmount - priorAmount)

/-- Understanding art. 20. -/
def foreignResidentDependentCounts (understandingApplies : Prop)
    (cashBenefitVariesWithDependents residesInOtherTerritory dependentUnderApplicableLegislation : Prop)
    : Prop :=
  understandingApplies ∧
    (cashBenefitVariesWithDependents ∧ residesInOtherTerritory ∧ dependentUnderApplicableLegislation)

/-- Understanding art. 21. -/
def administrativeArrangementRequired (understandingApplies : Prop)
    (concludedByCompetentAuthorities setsNecessaryMeasures designatesLiaisonAgencies : Prop)
    : Prop :=
  understandingApplies ∧
    (concludedByCompetentAuthorities ∧ setsNecessaryMeasures ∧ designatesLiaisonAgencies)

/-- Understanding art. 22. -/
def requestedExaminationArrangementRequired (understandingApplies : Prop)
    (competentInstitutionRequested applicantOrBeneficiary abroadResidesOrStays : Prop)
    : Prop :=
  understandingApplies ∧
    (competentInstitutionRequested ∧ applicantOrBeneficiary ∧ abroadResidesOrStays)

/-- Understanding art. 23. -/
def personalInformationUsePermitted (understandingApplies : Prop)
    (withinUnderstanding receivingDomesticLawSatisfied treatyPurpose consent relatedSocialSecurityPurpose clearBenefit fiscalCommunicationNecessary : Prop)
    : Prop :=
  understandingApplies ∧
    (withinUnderstanding ∧ receivingDomesticLawSatisfied ∧ (treatyPurpose ∨ consent ∨ relatedSocialSecurityPurpose ∨ clearBenefit ∨ fiscalCommunicationNecessary))

/-- Understanding art. 28. -/
def directDisputeNegotiationsRequired (understandingApplies : Prop)
    (interpartyDispute concernsInterpretationOrApplication : Prop)
    : Prop :=
  understandingApplies ∧
    (interpartyDispute ∧ concernsInterpretationOrApplication)

/-- Understanding art. 29. -/
def predecessorClaimRulesApply (understandingApplies : Prop)
    (claimedBeforeEntry predecessorClaim notFinallyAdjudicatedAtEntry : Prop)
    : Prop :=
  understandingApplies ∧
    (claimedBeforeEntry ∧ predecessorClaim ∧ notFinallyAdjudicatedAtEntry)

/-- Understanding art. 30. -/
def existingAustrianRightsProtected (understandingApplies : Prop)
    (existingAustrianRight politicalReligiousOrDescentDisadvantageInSocialSecurity : Prop)
    : Prop :=
  understandingApplies ∧
    (existingAustrianRight ∧ politicalReligiousOrDescentDisadvantageInSocialSecurity)

/-- Administrative Arrangement art. 1. -/
def arrangementAdoptsUnderstandingDefinition (arrangementApplies : Prop)
    (undefinedInArrangement definedInUnderstanding : Prop)
    : Prop :=
  arrangementApplies ∧
    (undefinedInArrangement ∧ definedInUnderstanding)

/-- Administrative Arrangement art. 2. -/
def liaisonAgencyMatchesSubject (arrangementApplies : Prop)
    (party : Party)
    (industrialAccidentsOrDisease pensionOrApplicableLegislation austrianFederation retraiteQuebecBureau cnesst : Prop)
    : Prop :=
  arrangementApplies ∧
    (match party with | .austria => austrianFederation | .quebec => (industrialAccidentsOrDisease ∧ cnesst) ∨ (pensionOrApplicableLegislation ∧ retraiteQuebecBureau))

/-- Administrative Arrangement art. 4. -/
def otherPartyClaimTransferComplies (arrangementApplies : Prop)
    (claimUnderOtherPartyLaw promptlySent receiptDateConfirmed : Prop)
    : Prop :=
  arrangementApplies ∧
    (claimUnderOtherPartyLaw → promptlySent ∧ receiptDateConfirmed)

/-- Administrative Arrangement art. 5. -/
def emergencyDeviceRetroactivelyAuthorized (arrangementApplies : Prop)
    (article17MajorBenefit grantedForEmergency competentInstitutionNotified acknowledgmentReceived : Prop)
    : Prop :=
  arrangementApplies ∧
    (article17MajorBenefit ∧ grantedForEmergency ∧ competentInstitutionNotified ∧ acknowledgmentReceived)

/-- Administrative Arrangement art. 6. -/
def occupationalDiseaseInformationExchangeComplies (arrangementApplies : Prop)
    (forUnderstandingArticles18or19 necessaryInformationExchanged usedAgreedForms : Prop)
    : Prop :=
  arrangementApplies ∧
    (forUnderstandingArticles18or19 ∧ necessaryInformationExchanged ∧ usedAgreedForms)

/-- Administrative Arrangement art. 7. -/
def additionalExaminationMayBeRefused (arrangementApplies : Prop)
    (requestForAdditionalExamination priorExpensesUnreimbursed sixMonthReimbursementDeadlineExpired : Prop)
    : Prop :=
  arrangementApplies ∧
    (requestForAdditionalExamination ∧ priorExpensesUnreimbursed ∧ sixMonthReimbursementDeadlineExpired)

/-- Administrative Arrangement art. 8. -/
def annualLiaisonStatisticsComply (arrangementApplies : Prop)
    (exchangedAnnually beneficiaryCounts benefitAmountsByType coverageCertificateCount : Prop)
    : Prop :=
  arrangementApplies ∧
    (exchangedAnnually ∧ beneficiaryCounts ∧ benefitAmountsByType ∧ coverageCertificateCount)

/-- Administrative Arrangement art. 10. -/
def informationExchangeMayBeRefused (arrangementApplies : Prop)
    (competentInstitutionOrLiaisonAgency counterpartUsesDecidedForms : Prop)
    : Prop :=
  arrangementApplies ∧
    (competentInstitutionOrLiaisonAgency ∧ ¬ counterpartUsesDecidedForms)

/-- Understanding art. 23(8). Pre-disclosure verification by the transmitting institution. -/
def disclosureVerificationComplies (understandingApplies accurateCurrentComplete necessary
    proportionate domesticRestrictionsObserved : Prop) : Prop :=
  understandingApplies ∧ accurateCurrentComplete ∧ necessary ∧ proportionate ∧
    domesticRestrictionsObserved

/-- Understanding art. 23(9). Deletion grounds for communicated personal information. -/
def personalInformationDeletionRequired (understandingApplies inaccurate unlawfullyObtainedOrSent
    senderLawRequiresDeletion noLongerNecessary prejudiceToProtectedInterestsSuspected : Prop) : Prop :=
  understandingApplies ∧ (inaccurate ∨ unlawfullyObtainedOrSent ∨ senderLawRequiresDeletion ∨
    (noLongerNecessary ∧ ¬ prejudiceToProtectedInterestsSuspected))

/-- Understanding art. 29(2)(a). Preserve a verified right acquired under the predecessor. -/
def predecessorBenefitRightPreserved (understandingApplies acquiredPredecessorBenefitRight : Prop) : Prop :=
  understandingApplies ∧ acquiredPredecessorBenefitRight

end QuebecLaw.QuebecPensionPlan.AustriaSchedules
