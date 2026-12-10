namespace QuebecLaw.PublicContracting.Provisions083To164

/-- C-65.1, s. 21.26. Mandatory refusal for specified recent Schedule I conviction absent pardon. -/
def scheduleConvictionRefusalRequired (listedOfficerDirectorOrNaturalMajorityShareholder convictionInPriorFiveYears listedOffence pardon : Prop) : Prop :=
  listedOfficerDirectorOrNaturalMajorityShareholder ∧ convictionInPriorFiveYears ∧ listedOffence ∧ ¬ pardon

/-- C-65.1, s. 21.26.1. Deemed conviction for listed final tax penalties. -/
def taxPenaltyDeemedConviction (listedTaxPenalty noValidChallengeAndObjectionPeriodExpired challengeFinallySettled : Prop) : Prop :=
  listedTaxPenalty ∧ (noValidChallengeAndObjectionPeriodExpired ∨ challengeFinallySettled)

/-- C-65.1, s. 21.27. Refusal on Authority’s integrity assessment. -/
def integrityRefusalRequired (authorityOpinesIntegrityStandardsNotMet : Prop) : Prop :=
  authorityOpinesIntegrityStandardsNotMet

/-- C-65.1, s. 21.28. Scope includes direct or indirect legal or de facto controllers. -/
def controllerIntegrityMayBeExamined (directOrIndirect legalOrDeFactoControl : Prop) : Prop :=
  directOrIndirect ∧ legalOrDeFactoControl

/-- C-65.1, s. 21.29. Pending recourse disregarded for listed integrity provisions. -/
def ordinaryPendingRecourseDisregarded (considerationUnderSections21p26Through21p28 pendingRecourseAgainstGuiltyFinding : Prop) : Prop :=
  considerationUnderSections21p26Through21p28 ∧ pendingRecourseAgainstGuiltyFinding

/-- C-65.1, s. 21.30. Authority sends applicant information for statutory audit. -/
def authorizationAuditReferralRequired (enterpriseSubmittedApplication : Prop) : Prop :=
  enterpriseSubmittedApplication

/-- C-65.1, s. 21.31. Twelve-month refiling restriction following withdrawal or specified cancellation. -/
def applicationRefilingGate (monthsElapsed : Nat) (authorityAllowedEarlyRefiling : Prop) : Prop :=
  12 ≤ monthsElapsed ∨ authorityAllowedEarlyRefiling

/-- C-65.1, s. 21.36. Corrective opportunity before specified refusal. -/
def preRefusalCorrectiveOpportunityAvailable (prospectiveRefusalUnderListedSections opportunityToMeetIntegrityStandards : Prop) : Prop :=
  prospectiveRefusalUnderListedSections ∧ opportunityToMeetIntegrityStandards

/-- C-65.1, s. 21.37. Written pre-refusal notice and at least ten days for submissions. -/
def ordinaryPreRefusalNoticeSatisfied (writtenNotice : Prop) (daysAllowed : Nat) : Prop :=
  writtenNotice ∧ 10 ≤ daysAllowed

/-- C-65.1, s. 21.38. Revocation upon integrity ineligibility, with temporary cases excluded from revocation. -/
def authorizationRevokedForIntegrityIneligibility (becameIneligibleAfterIntegrityReview temporaryIneligibility : Prop) : Prop :=
  becameIneligibleAfterIntegrityReview ∧ ¬ temporaryIneligibility

/-- C-65.1, s. 21.39. Grant or refusal decision is shared with three named agencies. -/
def specifiedAgenciesNotifiedOfDecision (revenueAgency constructionCommission buildingRegulator : Prop) : Prop :=
  revenueAgency ∧ constructionCommission ∧ buildingRegulator

/-- C-65.1, s. 21.40. Change notice within 30 days. -/
def informationChangeReportedTimely (daysAfterChange : Nat) (noticeInPrescribedForm : Prop) : Prop :=
  daysAfterChange ≤ 30 ∧ noticeInPrescribedForm

/-- C-65.1, s. 21.40.1. Late production permits cancellation or suspension. -/
def documentDefaultSanctionGate (requiredForDivisionIIIOrIV timeGrantedExpired informationOrDocumentNotProvided : Prop) : Prop :=
  requiredForDivisionIIIOrIV ∧ timeGrantedExpired ∧ informationOrDocumentNotProvided

/-- C-65.1, s. 21.41.1. Written disclosure of ongoing contractual relationships within ten days of suspension. -/
def suspensionContractDisclosureTimely (daysAfterSuspension : Nat) (writtenListOfRelevantContractsAndSubcontracts : Prop) : Prop :=
  daysAfterSuspension ≤ 10 ∧ writtenListOfRelevantContractsAndSubcontracts

/-- C-65.1, s. 21.42. Revocation upon unremedied failure at applicable anniversary. -/
def authorizationRevokedByOperationOfLaw (suspendedUnder21p40Paragraph4 applicableAnniversaryReached failureUnremedied : Prop) : Prop :=
  suspendedUnder21p40Paragraph4 ∧ applicableAnniversaryReached ∧ failureUnremedied

/-- C-65.1, s. 21.45. Authority keeps register of authorized enterprises. -/
def authorizationRegisterEntryRequired (enterpriseHoldsContractOrSubcontractAuthorization : Prop) : Prop :=
  enterpriseHoldsContractOrSubcontractAuthorization

/-- C-65.1, s. 21.46. Public register accessibility duty. -/
def authorizationRegisterAccessible (publiclyAccessible : Prop) : Prop :=
  publiclyAccessible

/-- C-65.1, s. 21.47. Authority may request register maintenance data. -/
def registerInformationRequestAuthorized (holdsAuthorization informationNeededForRegister : Prop) : Prop :=
  holdsAuthorization ∧ informationNeededForRegister

/-- C-65.1, s. 21.48. Withdrawal request available absent ongoing public contracts and subcontracts. -/
def authorizationWithdrawalRequestAvailable (hasPublicContractOrSubcontractInProcess : Prop) : Prop :=
  ¬ hasPublicContractOrSubcontractInProcess

/-- C-65.1, s. 21.48.1. Public contracting participants and authorization holders subject to oversight. -/
def enterpriseSubjectToOversight (partyToPublicContractOrSubcontract holdsAuthorization : Prop) : Prop :=
  partyToPublicContractOrSubcontract ∨ holdsAuthorization

/-- C-65.1, s. 21.48.2. Examination initiated by notice specifying information and deadline. -/
def integrityExaminationNoticeSatisfied (sentToEnterprise listsRequiredInformation statesTimeLimit : Prop) : Prop :=
  sentToEnterprise ∧ listsRequiredInformation ∧ statesTimeLimit

/-- C-65.1, s. 21.48.3. Written notice and ten-day minimum submission period before adverse integrity determination. -/
def integrityAdverseDecisionNoticeSatisfied (writtenNotice : Prop) (daysAllowed : Nat) : Prop :=
  writtenNotice ∧ 10 ≤ daysAllowed

/-- C-65.1, s. 21.48.4. Ineligibility register entry if adverse decision imposes no corrective measure. -/
def ineligibilityRegisterEntryWithoutCorrectiveMeasure (adverseIntegrityDecision correctiveMeasureImposed : Prop) : Prop :=
  adverseIntegrityDecision ∧ ¬ correctiveMeasureImposed

/-- C-65.1, s. 21.48.5. Ordinary continued performance following adverse integrity decision. -/
def ordinaryPerformanceContinuationRequired (adverseIntegrityDecision existingPublicContractOrSubcontract cessationException : Prop) : Prop :=
  adverseIntegrityDecision ∧ existingPublicContractOrSubcontract ∧ ¬ cessationException

/-- C-65.1, s. 21.48.6. Contextual determination and opportunity to submit observations. -/
def oversightMeasureDeterminationSatisfied (individualSituationConsidered opportunityForObservations : Prop) : Prop :=
  individualSituationConsidered ∧ opportunityForObservations

/-- C-65.1, s. 21.48.7. Enterprise bears expense of imposed measure. -/
def measureExpenseBorneByEnterprise (measureImposedOnEnterprise : Prop) : Prop :=
  measureImposedOnEnterprise

/-- C-65.1, s. 21.48.8. Reasonable suspicion gate for verifying contract participation by unauthorized enterprise. -/
def unauthorizedEnterpriseContractInformationGate (noAuthorization reasonableSuspicionPublicContract reasonableSuspicionIntegrityFailure : Prop) : Prop :=
  noAuthorization ∧ reasonableSuspicionPublicContract ∧ reasonableSuspicionIntegrityFailure

/-- C-65.1, s. 21.48.9. Enterprise integrity information request authority. -/
def enterpriseIntegrityInformationRequestGate (enterpriseUnderOversight informationEnablesIntegrityVerification : Prop) : Prop :=
  enterpriseUnderOversight ∧ informationEnablesIntegrityVerification

/-- C-65.1, s. 21.48.9.1. Request of relevant information from specified former associates or contractual relations subject to protected secrecy. -/
def formerAssociateIntegrityRequestScope (coveredFormerAssociateOrContractualRelation relevantIntegrityInformation protectedProfessionalSecrecy : Prop) : Prop :=
  coveredFormerAssociateOrContractualRelation ∧ relevantIntegrityInformation ∧ ¬ protectedProfessionalSecrecy

/-- C-65.1, s. 21.48.10. Authorization and integrity-audit context for statutory powers. -/
def integrityAuditStatutoryAuthorityContext (authorizedByAuthority undertakingCoveredIntegrityAudit : Prop) : Prop :=
  authorizedByAuthority ∧ undertakingCoveredIntegrityAudit

/-- C-65.1, s. 21.48.11. Written external mandate to eligible person. -/
def outsideAuditorMandateGate (writtenMandate outsideStaff meetsListedQualifications : Prop) : Prop :=
  writtenMandate ∧ outsideStaff ∧ meetsListedQualifications

/-- C-65.1, s. 21.48.12. Associate Commissioners may be asked to conduct specified integrity audit. -/
def associateCommissionersAuditRequestGate (enterpriseUnderOversight relatesTo21p26Or21p28 : Prop) : Prop :=
  enterpriseUnderOversight ∧ relatesTo21p26Or21p28

/-- C-65.1, s. 21.48.13. Authority may require necessary audit information from Access Act public bodies. -/
def accessActBodyIntegrityRequestGate (publicBodyUnderAccessAct informationNecessaryForIntegrityAudit : Prop) : Prop :=
  publicBodyUnderAccessAct ∧ informationNecessaryForIntegrityAudit

/-- C-65.1, s. 21.48.14. Agreement prerequisite to enterprise-register communications. -/
def enterpriseRegisterAgreementRequired (chapterPurpose communicationOfEnterpriseRegisterOrUpdates : Prop) : Prop :=
  chapterPurpose ∧ communicationOfEnterpriseRegisterOrUpdates

/-- C-65.1, s. 21.48.15. Review based on potentially outcome-changing new fact, on timely application. -/
def newFactReviewAvailable (applicationWithinReasonableTime newFactCouldHaveWarrantedDifferentDecision : Prop) : Prop :=
  applicationWithinReasonableTime ∧ newFactCouldHaveWarrantedDifferentDecision

/-- C-65.1, s. 21.48.16. Government may amend Schedules I and II. -/
def governmentScheduleAmendmentScope (scheduleNumber : Nat) : Prop :=
  scheduleNumber = 1 ∨ scheduleNumber = 2

/-- C-65.1, s. 21.48.17. Authority regulations require submission to Conseil du trésor for approval. -/
def treasuryApprovalSubmissionRequired (authorityRegulationUnderChapter : Prop) : Prop :=
  authorityRegulationUnderChapter

/-- C-65.1, s. 21.48.18. Day-30 default or later specified commencement for section 21.17 first paragraph and section 21.48.16 decisions. -/
def ordinaryGovernmentDecisionCommencementReached (daysAfterPublication laterSpecifiedOffset : Nat) : Prop :=
  max 30 laterSpecifiedOffset ≤ daysAfterPublication

/-- C-65.1, s. 21.48.19. Identifies the chapter’s prompt-payment objective. -/
def promptPaymentWithinChapterPurpose (claimedSum constructionWorkOnBehalfOfPublicBody : Prop) : Prop :=
  claimedSum ∧ constructionWorkOnBehalfOfPublicBody

/-- C-65.1, s. 21.48.20. Absolute nullity of exclusion clause subject to regulatory exception. -/
def exclusionClauseAbsolutelyNull (excludesChapterProvision excludesRegulationProvision regulationAllowsExclusion : Prop) : Prop :=
  excludesChapterProvision ∨ (excludesRegulationProvision ∧ ¬ regulationAllowsExclusion)

/-- C-65.1, s. 21.48.21. Valid request for covered work follows regulatory conditions. -/
def validPaymentRequestGate (coveredConstructionContractOrRelatedSubcontract regulatoryFormSatisfied : Prop) : Prop :=
  coveredConstructionContractOrRelatedSubcontract ∧ regulatoryFormSatisfied

/-- C-65.1, s. 21.48.22. Nondefault presumption before receipt of valid request. -/
def nondefaultPresumptionApplies (validRequestReceived : Prop) : Prop :=
  ¬ validRequestReceived

/-- C-65.1, s. 21.48.23. Refusal must comply with deadline and regulatory conditions. -/
def paymentRefusalCompliant (withinRegulatoryTime otherRegulatoryConditionsSatisfied : Prop) : Prop :=
  withinRegulatoryTime ∧ otherRegulatoryConditionsSatisfied

/-- C-65.1, s. 21.48.24. Ordinary payment duty despite no upstream claim. -/
def ordinaryPaymentRequired (validRequest compliantRefusal : Prop) : Prop :=
  validRequest ∧ ¬ compliantRefusal

/-- C-65.1, s. 21.48.25. Defaulted sum bears prescribed interest. -/
def defaultedSumBearsRegulatoryInterest (defaultUnder21p48p24 : Prop) : Prop :=
  defaultUnder21p48p24

/-- C-65.1, s. 21.48.26. Qualifying dispute may be referred to third-person decider. -/
def thirdPersonDisputeReferralAvailable (disputeClassPrescribed regulatoryConditionsMet : Prop) : Prop :=
  disputeClassPrescribed ∧ regulatoryConditionsMet

/-- C-65.1, s. 21.48.27. Third-person decision binding until qualifying judgment or award. -/
def thirdPersonDecisionStillBinding (decisionRendered judgmentOrAwardOnSameSubject : Prop) : Prop :=
  decisionRendered ∧ ¬ judgmentOrAwardOnSameSubject

/-- C-65.1, s. 21.48.28. Filing for forced execution after default and applicable annulment gate. -/
def forcedExecutionFilingGate (paymentComplianceDefault annulmentPeriodExpired annulmentApplicationFiled confirmingDecisionFinalAndAttached : Prop) : Prop :=
  paymentComplianceDefault ∧ ((¬ annulmentApplicationFiled ∧ annulmentPeriodExpired) ∨ (annulmentApplicationFiled ∧ confirmingDecisionFinalAndAttached))

/-- C-65.1, s. 21.48.28.1. Uncertified decider is statutory annulment ground. -/
def annulmentGroundUncertifiedDecider (processLedByUncertifiedDecider : Prop) : Prop :=
  processLedByUncertifiedDecider

/-- C-65.1, s. 21.48.29. Only a certified person may act as third-person decider. -/
def thirdPersonDeciderEligible (certifiedToAct : Prop) : Prop :=
  certifiedToAct

/-- C-65.1, s. 21.48.30. Official act protection subject to bad faith or serious fault exceptions. -/
def deciderActionBar (officialActs badFaith intentionalOrGrossFault : Prop) : Prop :=
  officialActs ∧ ¬ badFaith ∧ ¬ intentionalOrGrossFault

/-- C-65.1, s. 21.48.31. Government regulatory authority over third-person dispute process. -/
def governmentMayRegulateDisputeProcess (regulationConcernsThirdPersonDisputeProcess : Prop) : Prop :=
  regulationConcernsThirdPersonDisputeProcess

/-- C-65.1, s. 21.48.32. Permissible bases for varying regulations. -/
def regulatoryVariationBasisAllowed (contractOrSubcontractCharacteristics publicBodyCategory enterpriseCharacteristics : Prop) : Prop :=
  contractOrSubcontractCharacteristics ∨ publicBodyCategory ∨ enterpriseCharacteristics

/-- C-65.1, s. 22. Ordinary publication threshold of $25,000 outside Chapter V. -/
def ordinaryContractPublicationThresholdMet (contractOutsideChapterV : Prop) (expenditure : Nat) : Prop :=
  contractOutsideChapterV ∧ 25000 ≤ expenditure

/-- C-65.1, s. 22.0.1. Initial Chapter V publication within 72 days after applicable trigger. -/
def chapterVContractInitialPublicationTimely (daysFromApplicableTrigger : Nat) : Prop :=
  daysFromApplicableTrigger ≤ 72

/-- C-65.1, s. 22.1. Five-year reporting recurrence from 2014 baseline. -/
def actImplementationReportingCycleSatisfied (yearsSinceBaseline : Nat) : Prop :=
  yearsSinceBaseline % 5 = 0

/-- C-65.1, s. 22.4. Biennial monitoring report recurrence from 2023 baseline. -/
def chapterIIp1MonitoringReportCycleSatisfied (yearsSinceBaseline : Nat) : Prop :=
  yearsSinceBaseline % 2 = 0

/-- C-65.1, s. 23. Government regulations on listed contractual subjects on Treasury recommendation. -/
def governmentContractRegulationGate (treasuryRecommendation objectWithinSection23 : Prop) : Prop :=
  treasuryRecommendation ∧ objectWithinSection23

/-- C-65.1, s. 23.1. Additional public interest gate for section 7 body contracts. -/
def section7ContractRegulationGate (publicInterestFinding treasuryRecommendation relatesToSection7Contract listedSection23Purpose : Prop) : Prop :=
  publicInterestFinding ∧ treasuryRecommendation ∧ relatesToSection7Contract ∧ listedSection23Purpose

/-- C-65.1, s. 24. Permitted coverage and variation of conditions or authorization rules. -/
def contractRegulationVariationScope (allContracts contractCategory designatedPublicBodyOrCategory : Prop) : Prop :=
  allContracts ∨ contractCategory ∨ designatedPublicBodyOrCategory

/-- C-65.1, s. 24.2. Revenue Minister administers specified regulatory provisions when assigned. -/
def revenueMinisterAdministrationGate (coveredRegulatoryProvision regulationAssignsAdministration : Prop) : Prop :=
  coveredRegulatoryProvision ∧ regulationAssignsAdministration

/-- C-65.1, s. 24.3. Government may prescribe certification and conduct standards. -/
def governmentMayRegulateDeciderQualification (regulationConcernsCertificationOrConductStandards : Prop) : Prop :=
  regulationConcernsCertificationOrConductStandards

/-- C-65.1, s. 25. Government may authorize departure from Act conditions on Treasury recommendation. -/
def governmentMayAuthorizeDeparturesFromAct (treasuryRecommendation eligiblePublicBodyOrSection7Body : Prop) : Prop :=
  treasuryRecommendation ∧ eligiblePublicBodyOrSection7Body

/-- C-65.1, s. 25.0.1. Exceptional Treasury permission to continue tender despite specified order. -/
def exceptionalTenderContinuationPermissionGate (exceptionalCircumstances eligiblePublicBodyOrSection7Body coveredAuthorityOrder : Prop) : Prop :=
  exceptionalCircumstances ∧ eligiblePublicBodyOrSection7Body ∧ coveredAuthorityOrder

/-- C-65.1, s. 25.0.2. Public interest continuation request within 30 days after enterprise receives notice. -/
def publicInterestContinuationRequestTimely (daysAfterEnterpriseNotified : Nat) (eligibleBody publicInterestReason : Prop) : Prop :=
  daysAfterEnterpriseNotified ≤ 30 ∧ eligibleBody ∧ publicInterestReason

/-- C-65.1, s. 25.0.3. Exceptional Treasury permission to contract with an ineligible counterparty. -/
def exceptionalIneligibleCounterpartyPermissionGate (exceptionalCircumstances coveredPublicContractOrSubcontract counterpartyIneligible : Prop) : Prop :=
  exceptionalCircumstances ∧ coveredPublicContractOrSubcontract ∧ counterpartyIneligible

/-- C-65.1, s. 25.0.4. Treasury can order cessation on Authority recommendation. -/
def treasuryCessationOrderGate (authorityRecommendation coveredPublicContractWithListedEnterprise : Prop) : Prop :=
  authorityRecommendation ∧ coveredPublicContractWithListedEnterprise

end QuebecLaw.PublicContracting.Provisions083To164
