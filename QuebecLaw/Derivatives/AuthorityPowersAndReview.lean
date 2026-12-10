namespace QuebecLaw.Derivatives.AuthorityPowersAndReview

/-- Section 89. Models two substitute-document routes. -/
def mayAcceptSubstitute
    (requiredUnderOtherLegislation authorityConsidersEquivalentInformation : Prop) : Prop :=
  requiredUnderOtherLegislation ∨ authorityConsidersEquivalentInformation

/-- Section 90. Models the required-information authority. -/
def mayRequireUsefulInformation
    (authorityOrAppointedAgent coveredPerson usefulForMission : Prop) : Prop :=
  authorityOrAppointedAgent ∧ coveredPerson ∧ usefulForMission

/-- Section 91. Models the authority and examination classes. -/
def mayRequireExaminationUnderOath
    (authorityOrAppointedAgent section90PersonOrCoveredRepresentative : Prop) : Prop :=
  authorityOrAppointedAgent ∧ section90PersonOrCoveredRepresentative

/-- Section 92. Models the evidentiary effect of the Authority's certificate. -/
def certificateProvesContents
    (issuedByAuthority relatesToAdministration : Prop) : Prop :=
  issuedByAuthority ∧ relatesToAdministration

/-- Section 93. Models the gate for applying the Securities Act access provisions. -/
def adaptedSecuritiesAccessRulesApply
    (forPurposesOfDerivativesAct necessaryModificationsApplied : Prop) : Prop :=
  forPurposesOfDerivativesAct ∧ necessaryModificationsApplied

/-- Section 93.1. Models the access requirement despite A-2.1 section 9. -/
def mayAccessRepositoryOrDirectFiledMaterial
    (coveredInformationFromRepositoryOrDirectInItsAbsence authorityAuthorized : Prop) : Prop :=
  coveredInformationFromRepositoryOrDirectInItsAbsence ∧ authorityAuthorized

/-- Section 94. Models the Authority's intervention power. -/
def mayInterveneWithoutNotice
    (itsOwnInitiative proceedingAboutActOrRegulation : Prop) : Prop :=
  itsOwnInitiative ∧ proceedingAboutActOrRegulation

/-- Section 95. Models the appointment criterion. -/
def mayAppointExpert
    (authorityConsidersAssistanceUsefulForItsMission : Prop) : Prop :=
  authorityConsidersAssistanceUsefulForItsMission

/-- Section 96. Models the role of policy statements. -/
def policyStatementWithinAuthority
    (relatesToCarryingOutAct explainsExerciseOfDiscretionUnderAct : Prop) : Prop :=
  relatesToCarryingOutAct ∧ explainsExerciseOfDiscretionUnderAct

/-- Section 97. Models grounds and initiation routes for compliance measures. -/
def mayTakeComplianceMeasure
    (ownInitiativeOrApplicationByInterestedPerson ensuresComplianceWithUndertakingOrAct : Prop)
    : Prop :=
  ownInitiativeOrApplicationByInterestedPerson ∧ ensuresComplianceWithUndertakingOrAct

/-- Section 98. Models cross-regulator participation. -/
def mayParticipateInOtherRegulatorDecision
    (withinOwnPowers otherDerivativesMarketRegulator : Prop) : Prop :=
  withinOwnPowers ∧ otherDerivativesMarketRegulator

/-- Section 99. Models both types of decision and the delegate restriction. -/
def decisionWithinAuthority
    (inJurisdiction meetsDeterminedConditions generalApplication
    delegateExercisingDelegatedPower : Prop) : Prop :=
  inJurisdiction ∧ meetsDeterminedConditions ∧ ¬ (generalApplication ∧
    delegateExercisingDelegatedPower)

/-- Section 100. Models the legislated limit on discretion. -/
def discretionCompliesWithPublicInterestDuty
    (exercisedInPublicInterest : Prop) : Prop :=
  exercisedInPublicInterest

/-- Section 101. Models penalty authority and regulated ceiling. -/
def mayImposeRegulatedAdministrativePenalty
    (regulatoryCase conditionsMet contravenesAct : Prop) (amount regulatoryMaximum : Nat) : Prop
    :=
  regulatoryCase ∧ conditionsMet ∧ contravenesAct ∧ amount ≤ regulatoryMaximum

/-- Section 102. Models payment liability and its diligence defence. -/
def directorOrOfficerSolidarilyLiable
    (partyDefaulted directorOrOfficer provedDueCareAndDiligence : Prop) : Prop :=
  partyDefaulted ∧ directorOrOfficer ∧ ¬ provedDueCareAndDiligence

/-- Section 102.1. Models the statutory security and property scope. -/
def legalHypothecSecuresPenalty
    (coveredDebtor movableOrImmovablePropertyOfDebtor penaltyOwing : Prop) : Prop :=
  coveredDebtor ∧ movableOrImmovablePropertyOfDebtor ∧ penaltyOwing

/-- Section 102.2. Models the limited non-acknowledgement rule. -/
def paymentActDoesNotAcknowledgeFacts
    (paymentAgreementOrPayment forOtherAdministrativePenaltyUnderAct : Prop) : Prop :=
  paymentAgreementOrPayment ∧ forOtherAdministrativePenaltyUnderAct

/-- Section 102.3. Models default, the applicable timing routes and early issue discretion. -/
def mayIssueRecoveryCertificate
    (penaltyUnpaidOrPaymentAgreementBreached reviewOpportunityExpired
    contestationOpportunityExpired thirtyDaysAfterFinalConfirmingDecision
    authorityBelievesDebtorEvadingPayment : Prop) : Prop :=
  penaltyUnpaidOrPaymentAgreementBreached ∧ (reviewOpportunityExpired ∨
    contestationOpportunityExpired ∨ thirtyDaysAfterFinalConfirmingDecision ∨
    authorityBelievesDebtorEvadingPayment)

/-- Section 102.4. Models withholding for debt covered by the certificate. -/
def mayWithholdDebtorTaxRefund
    (recoveryCertificateIssued refundOwedByMinisterOfRevenue section31RequirementsMet : Prop) :
    Prop :=
  recoveryCertificateIssued ∧ refundOwedByMinisterOfRevenue ∧ section31RequirementsMet

/-- Section 102.4. A statutory withholding interrupts prescription for recovery. -/
def refundWithholdingInterruptsPrescription (withholdingUnderSection102_4 : Prop) : Prop :=
  withholdingUnderSection102_4

/-- Section 102.5. Models enforceability arising on filing. -/
def debtDecisionEnforceableAsJudgment
    (certificateFiledAtCompetentCourt copyOfFinalDecisionStatingDebtFiled : Prop) : Prop :=
  certificateFiledAtCompetentCourt ∧ copyOfFinalDecisionStatingDebtFiled

/-- Section 102.6. Models the regulated recovery charge. -/
def debtorOwesRecoveryCharge
    (prescribedCase conditionsMet amountAsDeterminedByRegulation : Prop) : Prop :=
  prescribedCase ∧ conditionsMet ∧ amountAsDeterminedByRegulation

/-- Section 103. Models suspension for a necessary research-cost undertaking. -/
def maySuspendDecisionPendingResearchUndertaking
    (authorityConsidersResearchNecessary applicantHasNotUndertakenShare : Prop) : Prop :=
  authorityConsidersResearchNecessary ∧ applicantHasNotUndertakenShare

/-- Section 104. Models the ordinary fifteen-day adverse-decision procedure. -/
def ordinaryAdverseDecisionProcedureComplies
    (noticeOfProposalAndGrounds opportunityToRepresentOrProduceDocuments : Prop) (daysPrior :
    Nat) : Prop :=
  noticeOfProposalAndGrounds ∧ opportunityToRepresentOrProduceDocuments ∧ 15 ≤ daysPrior

/-- Section 105. Models prior notice to a recognized entity and its required contents. -/
def ordinaryRecognizedEntityOrderProcedureComplies
    (noticeOfProposedDecisionOrOrderGroundsAndEffectiveDate
    opportunityToRepresentOrProduceDocuments : Prop) (daysPrior : Nat) : Prop :=
  noticeOfProposedDecisionOrOrderGroundsAndEffectiveDate ∧
    opportunityToRepresentOrProduceDocuments ∧ 15 ≤ daysPrior

/-- Sections 104 and 105. The preceding notice may be dispensed with for a provisional
decision or order subject to the applicable emergency or prejudice assessment. -/
def provisionalDecisionProcedureComplies (authorityFindsEmergencyOrPrejudicialDelay givesReasons
    requiredNoticeOrServiceCompleted : Prop) (validityDays : Nat) : Prop :=
  authorityFindsEmergencyOrPrejudicialDelay ∧ givesReasons ∧ requiredNoticeOrServiceCompleted ∧
    validityDays ≤ 15

/-- Sections 104 and 105. Time to respond runs from receipt of the notice or decision. -/
def postDecisionRepresentationsTimely (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 6

/-- Section 106. Models referral back to the Authority. -/
def delegateMayReferMatterBack
    (authorityDelegate examiningMatter : Prop) : Prop :=
  authorityDelegate ∧ examiningMatter

/-- Section 107. Models the Authority's power to act instead of its delegate. -/
def authorityMayCallAndDecideMatter
    (matterBeforeAuthorityDelegate : Prop) : Prop :=
  matterBeforeAuthorityDelegate

/-- Section 108. Models reliance on an external factual analysis in decision-making. -/
def mayConsiderOtherOrganizationFactualAnalysis
    (regulatedConsultationOrQualifyingAgreement staffAnalysisOfOrganizationWithSimilarObjects :
    Prop) : Prop :=
  regulatedConsultationOrQualifyingAgreement ∧ staffAnalysisOfOrganizationWithSimilarObjects

/-- Section 109. Models the responsible communicator. -/
def communicatesDecisionAsRequired
    (decisionByEntityOrSubdelegate : Bool) (entityCommunicated authorityCommunicated : Prop) :
    Prop :=
  if decisionByEntityOrSubdelegate then entityCommunicated else authorityCommunicated

/-- Section 110. Models the rectification gate. -/
def mayRectifyDecisionOnRecord
    (authorityDecision clericalTypographicOrCalculationError : Prop) : Prop :=
  authorityDecision ∧ clericalTypographicOrCalculationError

/-- Section 111. Models a delegate's own-decision review. -/
def delegateMayReviewOwnDecision
    (delegateMadeDecision newFactWarrantsReview : Prop) : Prop :=
  delegateMadeDecision ∧ newFactWarrantsReview

/-- Section 112. Models review of qualifying delegate or entity decisions. -/
def authorityOwnInitiativeReviewPermitted
    (ownInitiative subjectTo113 qualifyingDelegateOrNonSROEntityDecision
    opportunityToPresentWithin104 : Prop) : Prop :=
  ownInitiative ∧ subjectTo113 ∧ qualifyingDelegateOrNonSROEntityDecision ∧
    opportunityToPresentWithin104

/-- Section 113. Models standing and deadline for review. -/
def mayApplyForTribunalReview
    (directlyAffected qualifyingAuthorityDelegateOrNonSROEntityDecision : Prop) (daysElapsed :
    Nat) : Prop :=
  directlyAffected ∧ qualifyingAuthorityDelegateOrNonSROEntityDecision ∧ daysElapsed ≤ 30

/-- Section 114. Models statutory requirements to ask a court to homologate a decision. -/
def mayRequestHomologation
    (authorityRequest decisionByAuthorityOrDelegate reviewPeriodExpired courtOtherwiseCompetent
    : Prop) : Prop :=
  authorityRequest ∧ decisionByAuthorityOrDelegate ∧ reviewPeriodExpired ∧
    courtOtherwiseCompetent

/-- Section 115. Models the four categories of inspection. -/
def authorityInspectionWithinScope
    (dealerAdviserOrParticipantCompliance
    regulatedEntityOrQualifiedPersonComplianceOrDelegatedPower guaranteeFundObligationCompliance
    otcDerivativeProvisionCompliance : Prop) : Prop :=
  dealerAdviserOrParticipantCompliance ∨
    regulatedEntityOrQualifiedPersonComplianceOrDelegatedPower ∨
    guaranteeFundObligationCompliance ∨ otcDerivativeProvisionCompliance

/-- Section 115.1. Models the power to require an audit or review by an auditor. -/
def mayOrderAuditOrReview
    (dealerAdviserOrQualifiedPerson authorityRequiresAuditOrReview : Prop) : Prop :=
  dealerAdviserOrQualifiedPerson ∧ authorityRequiresAuditOrReview

end QuebecLaw.Derivatives.AuthorityPowersAndReview
