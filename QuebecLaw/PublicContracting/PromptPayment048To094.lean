namespace QuebecLaw.PublicContracting.PromptPayment048To094

/-- Section 67. The subcontract payment clock starts on receiving payment. -/
def subcontractPaymentTimely (daysAfterReceipt : Nat) : Prop := daysAfterReceipt ≤ 5

/-- Section 72. Amounts use cents. The table's dollar thresholds are treated as upper
    bounds, with the next bracket beginning immediately above the preceding threshold. -/
def feeCapCents : Option Nat → Option Nat
  | none => some 3800000
  | some value =>
    if value ≤ 1000000 then some 300000
    else if value ≤ 2000000 then some 500000
    else if value ≤ 4000000 then some 800000
    else if value ≤ 7500000 then some 1100000
    else if value ≤ 12000000 then some 1500000
    else if value ≤ 18000000 then some 2100000
    else if value ≤ 25000000 then some 2900000
    else if value ≤ 33500000 then some 3100000
    else if value ≤ 43000000 then some 3500000
    else if value ≤ 50000000 then some 3800000
    else none

inductive ConstructionKind
  | building | otherCivilEngineering

/-- Section 94. Only the expressly printed phase thresholds are classified here.
    The caller includes option expenditure. -/
def phaseStartDate (category : ConstructionKind) (expenditureCents : Nat) : Option Nat :=
  let (lower, upper) := match category with
    | .building => (7500000, 75000000)
    | .otherCivilEngineering => (67500000, 250000000)
  if expenditureCents < lower then some 20270908
  else if expenditureCents < upper then some 20260908
  else none

/-- Section 48. Two-day default recusation ruling deadline, subject to withdrawal exception. -/
def recusationDecisionTimely
    (withdrawalException : Prop) (elapsedDays : Nat) : Prop :=
  withdrawalException ∨ elapsedDays ≤ 2

/-- Section 49. Prompt written notice when unable to continue. -/
def unableDeciderNoticeComplies
    (writtenNoticeToParties sentAsSoonAsPossible : Prop) : Prop :=
  writtenNoticeToParties ∧ sentAsSoonAsPossible

/-- Section 50. Replacement nominations due within five days of notice. -/
def replacementNominationTimely
    (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 5

/-- Section 51. Procedure conforms to Act, equity and proportionality. -/
def interventionProcedureComplies
    (respectsActAndRegulation equitable proportionate : Prop) : Prop :=
  respectsActAndRegulation ∧ equitable ∧ proportionate

/-- Section 52. Five-day preliminary decision on the record. -/
def preliminaryRulingTimely
    (eligibleRecourseAbuseOrAgreedConsolidationIssue decidedOnRecord : Prop) (elapsedDays : Nat) : Prop :=
  eligibleRecourseAbuseOrAgreedConsolidationIssue ∧ decidedOnRecord ∧ elapsedDays ≤ 5

/-- Section 53. Five days for claims and 15 days for response after expiry of the claim deadline. -/
def claimsAndResponseTimingComplies
    (claimDays responseDays : Nat) : Prop :=
  claimDays ≤ 5 ∧ responseDays ≤ 15

/-- Section 54. Decision on reported irregularity in five days. -/
def irregularityRulingTimely
    (deciderNotifiedOfPotentialAnnulmentGround : Prop) (elapsedDays : Nat) : Prop :=
  deciderNotifiedOfPotentialAnnulmentGround ∧ elapsedDays ≤ 5

/-- Section 55. Prohibits representation by mandated lawyers, including employed lawyers. -/
def lawyerRepresentationProhibited
    (partyMandatesLawyerToRepresentIt : Prop) : Prop :=
  partyMandatesLawyerToRepresentIt

/-- Section 56. Exception to oral hearing for consensual paper determination. -/
def recordOnlyProceedingPermitted
    (partiesRequest deciderAgrees : Prop) : Prop :=
  partiesRequest ∧ deciderAgrees

/-- Section 57. Oral testimony by permission or request. -/
def oralTestimonyPermitted
    (deciderAllowsOrRequests : Prop) : Prop :=
  deciderAllowsOrRequests

/-- Section 58. Recorded default by requester gives deemed withdrawal. -/
def defaultingRequesterDeemedWithdrawn
    (requestingPartyDefaults defaultRecorded : Prop) : Prop :=
  requestingPartyDefaults ∧ defaultRecorded

/-- Section 59. Withdrawal before end by written notice to appropriate recipients. -/
def voluntaryWithdrawalRequirements
    (beforeEnd writtenNoticeToRequiredRecipients : Prop) : Prop :=
  beforeEnd ∧ writtenNoticeToRequiredRecipients

/-- Section 60. Two-day request after recorded withdrawal for a decision. -/
def continuationRequestTimely
    (notifiedOtherPartyAndDecider : Prop) (daysFromRecordedWithdrawal : Nat) : Prop :=
  notifiedOtherPartyAndDecider ∧ daysFromRecordedWithdrawal ≤ 2

/-- Section 61. Written, reasoned, signed and notified procedural decisions. -/
def proceduralDecisionFormComplies
    (written reasoned signedByDecider notifiedToParties : Prop) : Prop :=
  written ∧ reasoned ∧ signedByDecider ∧ notifiedToParties

/-- Section 62. Law, contract and applicable usages guide decision. -/
def meritsDecisionBasisComplies
    (appliesLawAndContract considersApplicableUsages : Prop) : Prop :=
  appliesLawAndContract ∧ considersApplicableUsages

/-- Section 63. Fifty-day deadline and distinct extension rules. -/
def finalDecisionTimely
    (partiesInformedBeforeInitialExpiry partiesConsentToLongerExtension : Prop) (elapsedDays extensionDays : Nat) : Prop :=
  elapsedDays ≤ 50 ∨ (elapsedDays ≤ 50 + extensionDays ∧ ((extensionDays ≤ 15 ∧ partiesInformedBeforeInitialExpiry) ∨ (15 < extensionDays ∧ partiesConsentToLongerExtension)))

/-- Section 64. Revocation for lateness if designated recipients notified and decider gets revocation in time. -/
def lateDecisionMandateRevocationEffective
    (deadlineMissed otherPartyAndDeciderNotified deciderNotifiedBeforePartiesReceivedDecision : Prop) : Prop :=
  deadlineMissed ∧ otherPartyAndDeciderNotified ∧ deciderNotifiedBeforePartiesReceivedDecision

/-- Section 65. Five days after notification for material corrections. -/
def materialCorrectionTimely
    (clericalCalculationOrMaterialError : Prop) (elapsedDays : Nat) : Prop :=
  clericalCalculationOrMaterialError ∧ elapsedDays ≤ 5

/-- Section 66. Contractor notifies concerned subcontractor of decision, amount and share. -/
def contractorMustInformConcernedSubcontractor
    (contractorCreditor decisionOrdersPayment subcontractorConcerned : Prop) : Prop :=
  contractorCreditor ∧ decisionOrdersPayment ∧ subcontractorConcerned

/-- Section 67. Twenty-day decision payment and separately modeled five-day subcontractor payment. -/
def decisionPaymentTimely
    (daysAfterNotification : Nat) : Prop :=
  daysAfterNotification ≤ 20

/-- Section 68. Default confidentiality for intervention and decision. -/
def interventionConfidentialityApplies
    (partiesAgreeOtherwise actOrRegulationProvidesOtherwise : Prop) : Prop :=
  ¬ partiesAgreeOtherwise ∧ ¬ actOrRegulationProvidesOtherwise

/-- Section 69. Statistical or assessment request subject to no disclosure of personal information. -/
def statisticalInformationRequestWithinScope
    (authorizedRequester eligibleStatisticalOrAssessmentPurpose noPersonalInformationDisclosed : Prop) : Prop :=
  authorizedRequester ∧ eligibleStatisticalOrAssessmentPurpose ∧ noPersonalInformationDisclosed

/-- Section 70. Filing in later proceedings involving same parties and matter. -/
def decisionMayBeFiledInLaterProceeding
    (commonLawCourtOrArbitrator sameMatter sameParties : Prop) : Prop :=
  commonLawCourtOrArbitrator ∧ sameMatter ∧ sameParties

/-- Section 71. Ordinary equal cost allocation even following withdrawal. -/
def ordinaryDeciderCostsDividedEqually
    (section40Request adjustedForHarmfulConduct : Prop) (partyOne partyTwo : Nat) : Prop :=
  ¬ section40Request ∧ ¬ adjustedForHarmfulConduct ∧ partyOne = partyTwo

/-- Section 72. All tiers and indeterminate-value rule in cents. -/
def deciderFeeWithinCap
    (disputeValue : Option Nat) (fees : Nat) : Prop :=
  ∀ cap, feeCapCents disputeValue = some cap → fees ≤ cap

/-- Section 73. Advance at most half the cap or applicable estimate. -/
def advanceForCostsWithinLimit
    (provisionAmount applicableMaximumOrEstimatedFees : Nat) : Prop :=
  2 * provisionAmount ≤ applicableMaximumOrEstimatedFees

/-- Section 74. Hearing costs subject to applicable travel directive if incurred. -/
def costsMayBeChargedToParties
    (incurredByDeciderForHearing qualifyingTravelOrAccommodationConditionsMet : Prop) : Prop :=
  incurredByDeciderForHearing ∧ qualifyingTravelOrAccommodationConditionsMet

/-- Section 75. Parties bear their own costs. -/
def partyPaysOwnCosts
    (partyIncurredCostForChapter : Prop) : Prop :=
  partyIncurredCostForChapter

/-- Section 76. No fees or costs after qualifying late-decision revocation. -/
def noDeciderFeeAfterRevocation
    (mandateRevokedUnderSection64 : Prop) : Prop :=
  mandateRevokedUnderSection64

/-- Section 77. Minister publishes list of designated certification entities. -/
def ministerMustPublishCertifierList
    (certifierDesignatedByMinister : Prop) : Prop :=
  certifierDesignatedByMinister

/-- Section 78. Prompt report of data to Minister. -/
def certifierMustSendDeciderInformation
    (deciderCertified : Prop) : Prop :=
  deciderCertified

/-- Section 79. Prompt notice of withdrawn certification. -/
def certifierMustNotifyWithdrawal
    (certificationWithdrawn : Prop) : Prop :=
  certificationWithdrawn

/-- Section 80. Selected professional conditions, experience, insurance and disqualifications. -/
def selectedCertificationRequirementsMet
    (qualifyingOrderMembership professionalLiabilityInsurance noDisqualifyingProfessionalOrder noIncompatiblePenalOrCriminalSanction : Prop) (membershipYears constructionExperienceYears : Nat) : Prop :=
  qualifyingOrderMembership ∧ professionalLiabilityInsurance ∧ noDisqualifyingProfessionalOrder ∧ noIncompatiblePenalOrCriminalSanction ∧ 5 ≤ membershipYears ∧ 5 ≤ constructionExperienceYears

/-- Section 81. Register with rates published on Minister’s website. -/
def ministerMaintainsAndPublishesRegister
    (keepsRegisterWithHourlyRates publishesOnMinistryWebsite : Prop) : Prop :=
  keepsRegisterWithHourlyRates ∧ publishesOnMinistryWebsite

/-- Section 82. Personal mandate cannot be transferred. -/
def deciderMandateNontransferable
    (personalMandateAssigned : Prop) : Prop :=
  personalMandateAssigned

/-- Section 83. Prompt notice to certifier then Minister. -/
def cessationTriggersNoticeChain
    (ceasesDeciderRoleOrProfession : Prop) : Prop :=
  ceasesDeciderRoleOrProfession

/-- Section 84. Temporary or permanent name withdrawal by request. -/
def deciderMayRequestRegisterWithdrawal
    (requestMadeToCertifier : Prop) : Prop :=
  requestMadeToCertifier

/-- Section 89. Continues identified r. 5 provisions as of September 7, 2025. -/
def legacyConstructionRulesContinue
    (contractUnderSection90 excludedBySecondParagraphOf94 : Prop) : Prop :=
  contractUnderSection90 ∨ excludedBySecondParagraphOf94

/-- Section 90. Excludes ongoing contracts or earlier tender and related subcontracts. -/
def chaptersOneAndTwoExcluded
    (contractUnderWayAtCategoryStart tenderIssuedBeforeCategoryStart : Prop) : Prop :=
  contractUnderWayAtCategoryStart ∨ tenderIssuedBeforeCategoryStart

/-- Section 91. Dispute resolution divisions excluded for s. 90 contracts. -/
def settlementDivisionsExcluded
    (disputeConcernsContractOrSubcontractUnderSection90 : Prop) : Prop :=
  disputeConcernsContractOrSubcontractUnderSection90

/-- Section 92. Qualifying accelerated projects subject to regulation with savings. -/
def acceleratedProjectCovered
    (listedScheduleIProject qualifyingRelatedContractOrSubcontract excludedUnderSection90Or91 : Prop) : Prop :=
  listedScheduleIProject ∧ qualifyingRelatedContractOrSubcontract ∧ ¬ excludedUnderSection90Or91

/-- Section 93. Two-year deeming of qualifying legacy adjudicators. -/
def pilotAdjudicatorDeemedCertified
    (lawyerArchitectOrEngineer certifiedUnderPilotAtCommencement withinTwoYearsOfCommencement : Prop) : Prop :=
  lawyerArchitectOrEngineer ∧ certifiedUnderPilotAtCommencement ∧ withinTwoYearsOfCommencement

/-- Section 94. Models the published lower and middle construction tiers and both application dates. -/
def phasedContractRulesApply
    (category : ConstructionKind) (expenditureIncludingOptionsCents date : Nat) : Prop :=
  ∃ effectiveDate, phaseStartDate category expenditureIncludingOptionsCents = some effectiveDate ∧ effectiveDate ≤ date

end QuebecLaw.PublicContracting.PromptPayment048To094
