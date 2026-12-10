namespace QuebecLaw.MunicipalContracts.Provisions091To135

/-- C-65.01, s. 91. Five-day written explanation period. -/
def lowBidWrittenExplanationTimely (writtenExplanation : Prop) (daysAfterRequest : Nat) : Prop :=
  writtenExplanation ∧ daysAfterRequest ≤ 5

/-- C-65.01, s. 92. Copy of report and at least ten days for written comments after adverse finding. -/
def lowBidReportResponseComplies (analysisReportSent : Prop) (daysAllowed : Nat) : Prop :=
  analysisReportSent ∧ 10 ≤ daysAllowed

/-- C-65.01, s. 93. Rejection required when report conclusions maintained, within bid validity. -/
def lowBidRejectionDutyComplies (conclusionsMaintained rejectedBeforeBidValidityExpires : Prop) : Prop :=
  conclusionsMaintained → rejectedBeforeBidValidityExpires

/-- C-65.01, s. 94. Single compliant tender lower-price negotiation. -/
def singleTenderLowerPriceAgreementAvailable (coveredProcedure singleCompliantTender priceReduced otherObligationsUnchanged : Prop) : Prop :=
  coveredProcedure ∧ singleCompliantTender ∧ priceReduced ∧ otherObligationsUnchanged

/-- C-65.01, s. 95. Accessory amendment preserving contract nature. -/
def contractAmendmentAllowed (accessory changesContractNature : Prop) : Prop :=
  accessory ∧ ¬ changesContractNature

/-- C-65.01, s. 96. Unsatisfactory performance and designated assessor. -/
def performanceAssessmentAvailable (performanceConsideredUnsatisfactory assessorDesignated : Prop) : Prop :=
  performanceConsideredUnsatisfactory ∧ assessorDesignated

/-- C-65.01, s. 97. Transmission within 60 days and at least 30 days for written comments. -/
def performanceAssessmentNoticeComplies (daysAfterContractEnd daysAllowedForComments : Nat) : Prop :=
  daysAfterContractEnd ≤ 60 ∧ 30 ≤ daysAllowedForComments

/-- C-65.01, s. 98. Deemed satisfactory if decision or notice is missing when period expires. -/
def performanceDeemedSatisfactory (failedToDecideOrInform withinDecisionWindow : Prop) : Prop :=
  failedToDecideOrInform ∧ ¬ withinDecisionWindow

/-- C-65.01, s. 99. $25,000 publication threshold. -/
def contractMustAppearOnTenderingSystem (expenditureDollars : Nat) : Prop :=
  25000 ≤ expenditureDollars

/-- C-65.01, s. 100. Per-contract and aggregate thresholds. -/
def contractMustAppearOnAnnualList (precedingYearSameEnterprise : Prop) (contractDollars aggregateDollars : Nat) : Prop :=
  precedingYearSameEnterprise ∧ 5000 ≤ contractDollars ∧ 25000 ≤ aggregateDollars

/-- C-65.01, s. 101. Guarded statutory objective. -/
def promptPaymentDivisionPurposeApplies (commenced qualifyingPromptPaymentOrSettlementObjective : Prop) : Prop :=
  commenced ∧ qualifyingPromptPaymentOrSettlementObjective

/-- C-65.01, s. 102. Guarded absolute nullity of exclusion clause, with regulatory exception. -/
def promptPaymentExclusionClauseAbsolutelyNull (commenced excludesDivision excludesRegulation regulatoryException : Prop) : Prop :=
  commenced ∧ (excludesDivision ∨ (excludesRegulation ∧ ¬ regulatoryException))

/-- C-65.01, s. 103. Guarded valid request gate. -/
def validConstructionPaymentRequest (commenced qualifyingConstructionContractOrSubcontract compliesWithRegulations : Prop) : Prop :=
  commenced ∧ qualifyingConstructionContractOrSubcontract ∧ compliesWithRegulations

/-- C-65.01, s. 104. Guarded no-default presumption in absence of valid request. -/
def debtorDeemedNotInDefault (commenced validPaymentRequestMade : Prop) : Prop :=
  commenced ∧ ¬ validPaymentRequestMade

/-- C-65.01, s. 105. Guarded refusal notice trigger for disputed amount. -/
def paymentRefusalNoticeRequired (commenced validRequest debtorDisputesAllOrPart : Prop) : Prop :=
  commenced ∧ validRequest ∧ debtorDisputesAllOrPart

/-- C-65.01, s. 106. Guarded payment duty for unrefused amount. -/
def claimedAmountMustBePaid (commenced validRequest amountNotValidlyRefused : Prop) : Prop :=
  commenced ∧ validRequest ∧ amountNotValidlyRefused

/-- C-65.01, s. 107. Guarded default-interest trigger. -/
def defaultInterestUnderPaymentDivisionApplies (commenced defaultUnderSection106 : Prop) : Prop :=
  commenced ∧ defaultUnderSection106

/-- C-65.01, s. 108. Guarded unilateral referral gate. -/
def thirdPersonProcessCanBeRequired (commenced disputeWithinRegulation regulatoryConditionsMet : Prop) : Prop :=
  commenced ∧ disputeWithinRegulation ∧ regulatoryConditionsMet

/-- C-65.01, s. 109. Guarded binding effect pending superseding adjudication on same matter. -/
def thirdPersonDecisionRemainsBinding (commenced decisionRendered supersedingCourtJudgmentOrAward : Prop) : Prop :=
  commenced ∧ decisionRendered ∧ ¬ supersedingCourtJudgmentOrAward

/-- C-65.01, s. 110. Guarded forced execution filing after the applicable annulment milestone. -/
def thirdPersonDecisionCanBeFiledForExecution (commenced paymentTimeExpired debtorFailedToComply annulmentWindowClosedWithoutApplication validityConfirmedFinally : Prop) : Prop :=
  commenced ∧ paymentTimeExpired ∧ debtorFailedToComply ∧ (annulmentWindowClosedWithoutApplication ∨ validityConfirmedFinally)

/-- C-65.01, s. 111. Guarded annulment application. -/
def thirdPersonDecisionAnnulmentApplicationAvailable (commenced statutoryGround timelyApplication : Prop) : Prop :=
  commenced ∧ statutoryGround ∧ timelyApplication

/-- C-65.01, s. 112. Guarded certification requirement. -/
def thirdPersonDeciderCertificationGate (commenced properlyCertified : Prop) : Prop :=
  commenced ∧ properlyCertified

/-- C-65.01, s. 113. Guarded liability protection and fault exceptions. -/
def thirdPersonDeciderProceedingsBarApplies (commenced actInExerciseOfFunctions badFaithOrIntentionalOrGrossFault : Prop) : Prop :=
  commenced ∧ actInExerciseOfFunctions ∧ ¬ badFaithOrIntentionalOrGrossFault

/-- C-65.01, s. 114. Guarded delegated rulemaking. -/
def promptPaymentDelegatedRulesAvailable (commenced qualifyingExclusionOrExtensionOrDisputeProcedure : Prop) : Prop :=
  commenced ∧ qualifyingExclusionOrExtensionOrDisputeProcedure

/-- C-65.01, s. 115. Equitable resolution, published procedure and examination. -/
def municipalComplaintsProcessComplies (equitableProcedure establishedReceivingAndExaminationProcedure publicAvailability : Prop) : Prop :=
  equitableProcedure ∧ establishedReceivingAndExaminationProcedure ∧ publicAvailability

/-- C-65.01, s. 116. Eligible complainant and ground for covered procedure. -/
def procurementComplaintStandingAndBasis (coveredOngoingProcess interestedEnterpriseGroupOrRepresentative qualifyingGround : Prop) : Prop :=
  coveredOngoingProcess ∧ interestedEnterpriseGroupOrRepresentative ∧ qualifyingGround

/-- C-65.01, s. 117. Filing and tender-document cutoff. -/
def procurementComplaintFilingGate (filedByPublishedDeadline contentAvailableByStatutoryCutoff : Prop) : Prop :=
  filedByPublishedDeadline ∧ contentAvailableByStatutoryCutoff

/-- C-65.01, s. 118. Ten-day and four-working-day minima. -/
def baselineProcurementComplaintDeadlineGaps (daysAfterDocumentPublication workingDaysBeforeTenderClosing : Nat) : Prop :=
  10 ≤ daysAfterDocumentPublication ∧ 4 ≤ workingDaysBeforeTenderClosing

/-- C-65.01, s. 119. Prompt system entry after first complaint and ascertainment of interest. -/
def firstProcurementComplaintPublicationRequired (firstComplaintReceived hasAscertainedInterest : Prop) : Prop :=
  firstComplaintReceived ∧ hasAscertainedInterest

/-- C-65.01, s. 120. Electronic decision between complaint deadline and three days before close. -/
def procurementComplaintDecisionTimely (sentElectronically afterComplaintDeadline : Prop) (daysBeforeClosing : Nat) : Prop :=
  sentElectronically ∧ afterComplaintDeadline ∧ 3 ≤ daysBeforeClosing

/-- C-65.01, s. 121. Simultaneous notice for multiple disputes on same procedure. -/
def multipleComplaintsDecisionTimingComplies (sameProcedureOrProcess multipleComplaints sentSimultaneously : Prop) : Prop :=
  sameProcedureOrProcess ∧ multipleComplaints → sentSimultaneously

/-- C-65.01, s. 122. Prompt system entry after decision sent. -/
def procurementComplaintDecisionEntryRequired (decisionSent : Prop) : Prop :=
  decisionSent

/-- C-65.01, s. 123. Minimum seven-day buffer after decision. -/
def tenderClosingDeferralRequired (daysBetweenDecisionAndClosing : Nat) : Prop :=
  daysBetweenDecisionAndClosing < 7

/-- C-65.01, s. 124. January 2 and December 26 are deemed holidays, as is Saturday. -/
def deemedHolidayAdditionalCalendarDates : List (Nat × Nat) :=
  [(1, 2), (12, 26)]

/-- C-65.01, s. 125. Fine band for false or misleading statements. -/
def ordinaryProcurementOffenceFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 30000) else (15000, 100000)

/-- C-65.01, s. 126. Forbidden influence contact and competition-presentation exception. -/
def improperSelectionContactOffenceGate (beforeAward influentialCommunicationOrAttempt juryCompetitionPresentation : Prop) : Prop :=
  beforeAward ∧ influentialCommunicationOrAttempt ∧ ¬ juryCompetitionPresentation

/-- C-65.01, s. 127. Fine band for covered committee or jury member disclosure. -/
def unauthorizedConfidentialDisclosureFineBounds : Nat × Nat :=
  (5000, 30000)

/-- C-65.01, s. 128. False or misleading request and unauthorized amount. -/
def falsePaymentRequestOffenceGate (enterpriseRequestToMunicipalBody falseOrMisleading amountNotEntitledIncluded : Prop) : Prop :=
  enterpriseRequestToMunicipalBody ∧ falseOrMisleading ∧ amountNotEntitledIncluded

/-- C-65.01, s. 129. Designated regulatory contravention. -/
def prescribedRegulatoryOffenceGate (contravention offenceDesignatedUnderSection136 : Prop) : Prop :=
  contravention ∧ offenceDesignatedUnderSection136

/-- C-65.01, s. 130. Participation in enumerated offence. -/
def procurementOffenceParticipationGate (offenceUnder125Through129 assistedOrInduced : Prop) : Prop :=
  offenceUnder125Through129 ∧ assistedOrInduced

/-- C-65.01, s. 131. Doubling of minimum and maximum for subsequent offence. -/
def procurementFineMultiplier (subsequentOffence : Bool) : Nat :=
  if subsequentOffence then 2 else 1

/-- C-65.01, s. 132. Three-year awareness limitation and seven-year outer limit. -/
def procurementProsecutionWithinTime (yearsSinceProsecutorAwareness yearsSinceOffence : Nat) : Prop :=
  yearsSinceProsecutorAwareness ≤ 3 ∧ yearsSinceOffence ≤ 7

/-- C-65.01, s. 133. Express exceptions to adapted application of C-65.1 Chapter VIII.2 Division I. -/
def excludedContractingDivisionOneSections : List String :=
  ["27.6", "27.10.1", "27.10.2", "27.11", "27.12"]

/-- C-65.01, s. 134. Local prosecutorial standing for offence within territory. -/
def localProcurementProsecutionAvailable (municipalityOrMetropolitanCommunity territorialOffence : Prop) : Prop :=
  municipalityOrMetropolitanCommunity ∧ territorialOffence

/-- C-65.01, s. 135. Adapted application of C-65.1 Chapter VIII.2 Division II. -/
def contractingDivisionTwoApplies (municipalContract directlyOrIndirectlyRelatedSubcontract : Prop) : Prop :=
  municipalContract ∨ directlyOrIndirectlyRelatedSubcontract

end QuebecLaw.MunicipalContracts.Provisions091To135
