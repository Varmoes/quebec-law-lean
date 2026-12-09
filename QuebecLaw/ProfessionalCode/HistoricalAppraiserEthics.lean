/-! Partial models of C-26, r. 123. -/

namespace QuebecLaw.ProfessionalCode.HistoricalAppraiserEthics

structure VersionContext where
  date : Nat
  archivedVersionApplies : Prop

def VersionContext.applies (c : VersionContext) : Prop :=
  c.archivedVersionApplies

/-- Section 50(10). The ten-day deadline runs from the sanction becoming executory. -/
def affiliatedSanctionException (daysToLeaveOffice daysToSurrenderVotingShares : Nat)
    (shareholderAttendanceOrVotingApplicable : Prop) (daysToCeaseAttendanceAndVoting : Nat) :
    Prop :=
  daysToLeaveOffice ≤ 10 ∧ daysToSurrenderVotingShares ≤ 10 ∧
    (shareholderAttendanceOrVotingApplicable → daysToCeaseAttendanceAndVoting ≤ 10)

structure ProhibitedConduct where
  unauthorizedComplainantContact : Prop
  insistentOrRepeatedSolicitation : Prop
  omittedRequiredSyndicReport : Prop
  incitedOrOrderedRegulatoryViolation : Prop
  collusiveClientProcurement : Prop
  knowinglyFalseOrUnqualifiedIncompleteOrPredeterminedReport : Prop
  improperlyRefusedOrNeglectedSyndicContact : Prop
  pursuedContractKnownAwardedToColleague : Prop
  agreementEndangersProfessionalDuties : Prop
  prohibitedPracticeOrInterestWithSanctionedAffiliate : Prop
  collusionCorruptionMalfeasanceBreachOfTrustOrInfluencePeddling : Prop

def ProhibitedConduct.anyProhibited (f : ProhibitedConduct) : Prop :=
  f.unauthorizedComplainantContact ∨ f.insistentOrRepeatedSolicitation ∨ f.omittedRequiredSyndicReport ∨
    f.incitedOrOrderedRegulatoryViolation ∨ f.collusiveClientProcurement ∨
    f.knowinglyFalseOrUnqualifiedIncompleteOrPredeterminedReport ∨
    f.improperlyRefusedOrNeglectedSyndicContact ∨ f.pursuedContractKnownAwardedToColleague ∨
    f.agreementEndangersProfessionalDuties ∨ f.prohibitedPracticeOrInterestWithSanctionedAffiliate ∨
    f.collusionCorruptionMalfeasanceBreachOfTrustOrInfluencePeddling

/-- Section 51(4). The French exception uses conjunctive wording. -/
def engagementDisclosureAllowedFrench (c : VersionContext)
    (requiredByNatureOfCase writtenAuthorization : Prop) : Prop :=
  c.applies ∧ 20260423 ≤ c.date ∧ requiredByNatureOfCase ∧ writtenAuthorization

/-- Section 51(4). The English exception uses disjunctive wording. -/
def engagementDisclosureAllowedEnglish (c : VersionContext)
    (requiredByNatureOfCase writtenAuthorization : Prop) : Prop :=
  c.applies ∧ 20260423 ≤ c.date ∧ (requiredByNatureOfCase ∨ writtenAuthorization)

def responseDeemedRefused (c : VersionContext) (daysAfterReceipt : Nat)
    (repliedWithinTwentyDays : Prop) : Prop :=
  c.applies ∧ 20 ≤ daysAfterReceipt ∧ ¬ repliedWithinTwentyDays

/-- Section 36. Personal intervention must be professionally relevant and within reasons for engagement. -/
def personalAffairsInterventionAllowed (c : VersionContext)
    (subjectWithinProfession relatedToMandate : Prop) : Prop :=
  c.applies ∧ (subjectWithinProfession ∧ relatedToMandate)

/-- Section 37. Recognize client’s choice to consult another competent person. -/
def clientChoiceCompliant (c : VersionContext)
    (recognizedClientChoiceOfOtherCompetentPerson : Prop) : Prop :=
  c.applies ∧ (recognizedClientChoiceOfOtherCompetentPerson)

/-- Section 38. Consult or refer when client welfare requires and client authorizes. -/
def consultationOrReferralRequired (c : VersionContext)
    (clientWelfareRequires authorizedByClient : Prop) : Prop :=
  c.applies ∧ (clientWelfareRequires ∧ authorizedByClient)

/-- Section 39. Explain nature and extent, obtain agreement and renew when a material new fact arises. -/
def engagementCommunicationCompliant (c : VersionContext)
    (objectiveCompleteExplanation promptNoticeAndAgreement materialNewFact promptlyNotifiedAndConsented : Prop) : Prop :=
  c.applies ∧ (objectiveCompleteExplanation ∧ promptNoticeAndAgreement ∧ (materialNewFact → promptlyNotifiedAndConsented))

/-- Section 40. Seek full factual knowledge and avoid contradictory or incomplete advice. -/
def adviceCompliant (c : VersionContext)
    (soughtFullFacts contradictoryOrIncomplete : Prop) : Prop :=
  c.applies ∧ (soughtFullFacts ∧ ¬ contradictoryOrIncomplete)

/-- Section 41. Prior agreement, professional report standards, methodology and delivery absent written release. -/
def reportCompliant (c : VersionContext)
    (advanceAgreement standardsMet methodAndResearchScopeRecorded appraisalPerformed delivered writtenRelease : Prop) : Prop :=
  c.applies ∧ (advanceAgreement ∧ standardsMet ∧ methodAndResearchScopeRecorded ∧ (appraisalPerformed → delivered ∨ writtenRelease))

/-- Section 42. Explain services and warn of approximate fees and disbursements. -/
def serviceExplanationCompliant (c : VersionContext)
    (sufficientExplanations approximateFeesAndDisbursementsDisclosed : Prop) : Prop :=
  c.applies ∧ (sufficientExplanations ∧ approximateFeesAndDisbursementsDisclosed)

/-- Section 42.1. Advance client notice of third party performing essential work. -/
def thirdPartyNoticeCompliant (c : VersionContext)
    (essentialWorkDelegated advanceClientNotice : Prop) : Prop :=
  c.applies ∧ (essentialWorkDelegated → advanceClientNotice)

/-- Section 43. No acts beyond what requested service justifies. -/
def professionalActsCompliant (c : VersionContext)
    (actsJustifiedByRequestedServices : Prop) : Prop :=
  c.applies ∧ (actsJustifiedByRequestedServices)

/-- Section 44. Submit every applicable offer to client. -/
def settlementOfferTransmissionCompliant (c : VersionContext)
    (allRelevantOffersSentToClient : Prop) : Prop :=
  c.applies ∧ (allRelevantOffersSentToClient)

/-- Section 45. Report progress on request. -/
def progressReportCompliant (c : VersionContext)
    (clientRequested progressReported : Prop) : Prop :=
  c.applies ∧ (clientRequested → progressReported)

/-- Section 46. Cease professional services on client resiliation. -/
def mustCeaseAfterResiliation (c : VersionContext)
    (clientResiliated : Prop) : Prop :=
  c.applies ∧ (clientResiliated)

/-- Section 47. The listed grounds are nonexclusive. -/
inductive ListedTerminationGround where
  | deceitOrNoncooperation | conflictOrIndependenceDoubt | refusalToPay
  | cannotCommunicateOrObtainRequiredMaterial | pressureToActImproperly | lossOfConfidence
  deriving DecidableEq

def listedTerminationGroundApplies (c : VersionContext) (_ : ListedTerminationGround)
    (supportingFactsEstablished : Prop) : Prop :=
  c.applies ∧ supportingFactsEstablished

/-- Section 47. Unilateral termination requires just and reasonable cause, with six nonexclusive categories. -/
def unilateralTerminationPermitted (c : VersionContext)
    (justAndReasonableCause : Prop) : Prop :=
  c.applies ∧ (justAndReasonableCause)

/-- Section 48. Advance reasonable notice with end time and prejudice avoidance as possible. -/
def unilateralTerminationNoticeCompliant (c : VersionContext)
    (priorNotice statesEndTime reasonableLeadTime prejudiceAvoidedAsPossible : Prop) : Prop :=
  c.applies ∧ (priorNotice ∧ statesEndTime ∧ reasonableLeadTime ∧ prejudiceAvoidedAsPossible)

/-- Section 49. Appear or be represented, except sufficiently prevented and notice as possible. -/
def professionalAppearanceCompliant (c : VersionContext)
    (appearedOrRepresented sufficientImpediment noticePossible priorNoticeToClientAndParties : Prop) : Prop :=
  c.applies ∧ (appearedOrRepresented ∨ (sufficientImpediment ∧ (noticePossible → priorNoticeToClientAndParties)))

/-- Section 50. Eleven categories of prohibited conduct, including prohibited organization practice and ten-day cures. -/
def conductProhibited (c : VersionContext)
    (facts : ProhibitedConduct) : Prop :=
  c.applies ∧ (20260423 ≤ c.date ∧ facts.anyProhibited)

/-- Section 51. Confidentiality measures and separately modeled language readings of client-engagement disclosure. -/
def secrecyMeasuresCompliant (c : VersionContext)
    (noUnauthorizedUse safeguardsForCollaborators noIndiscreetConversation clientInformedOfPurposeAndUses : Prop) : Prop :=
  c.applies ∧ (20260423 ≤ c.date ∧ noUnauthorizedUse ∧ safeguardsForCollaborators ∧ noIndiscreetConversation ∧ clientInformedOfPurposeAndUses)

/-- Section 51.1. Prompt section 60.4 disclosure, record and limited prior syndic consultation. -/
def statutoryDisclosureCompliant (c : VersionContext)
    (withoutDelay reasonsContentModeRecipientRecorded welfareRequiresConsultation noPrejudicialDelay syndicConsultedFirst : Prop) : Prop :=
  c.applies ∧ (withoutDelay ∧ reasonsContentModeRecipientRecorded ∧ ((welfareRequiresConsultation ∧ noPrejudicialDelay) → syndicConsultedFirst))

/-- Section 52. Twenty-day response window, after which silence is deemed refusal. -/
def recordResponseTimely (c : VersionContext)
    (daysAfterReceipt : Nat) : Prop :=
  c.applies ∧ (daysAfterReceipt ≤ 20)

/-- Section 53. Reasonable costs limited to listed copying and transmission items with advance estimate. -/
def copyChargeCompliant (c : VersionContext)
    (reasonable feeWithinPreparationAndTransmissionCosts priorApproximateAmount : Prop) : Prop :=
  c.applies ∧ (reasonable ∧ feeWithinPreparationAndTransmissionCosts ∧ priorApproximateAmount)

/-- Section 54. Written reasons for refusal under second paragraph of Code s. 60.5. -/
def accessRefusalCompliant (c : VersionContext)
    (refusalUnderCode605 writtenReasons : Prop) : Prop :=
  c.applies ∧ (refusalUnderCode605 → writtenReasons)

/-- Section 55. Free evidence of correction, deletion or filed comments. -/
def correctionEvidenceCompliant (c : VersionContext)
    (correctionGranted freeCopyOrWrittenConfirmation : Prop) : Prop :=
  c.applies ∧ (correctionGranted → freeCopyOrWrittenConfirmation)

/-- Section 56. Notify sources and recipients free on written request, or give written reasons and remedies for refusal. -/
def correctionFollowupCompliant (c : VersionContext)
    (writtenRequest allOriginalSourcesAndRecipientsNotifiedFree correctionRefused writtenReasonsAndRemedies : Prop) : Prop :=
  c.applies ∧ ((writtenRequest → allOriginalSourcesAndRecipientsNotifiedFree) ∧ (correctionRefused → writtenReasonsAndRemedies))

/-- Section 57. Prompt return of entrusted document despite unpaid fees and reasonable organizational measures. -/
def entrustedDocumentReturnCompliant (c : VersionContext)
    (writtenClientRequest promptlyReturned practisesInOrganization reasonableOrganizationalSteps : Prop) : Prop :=
  c.applies ∧ (20260423 ≤ c.date ∧ (writtenClientRequest → promptlyReturned ∧ (practisesInOrganization → reasonableOrganizationalSteps)))

/-- Section 58. Advertising displays name and title. -/
def advertisingIdentificationCompliant (c : VersionContext)
    (nameAndProfessionalTitleDisplayed : Prop) : Prop :=
  c.applies ∧ (nameAndProfessionalTitleDisplayed)

/-- Section 59. Bars false, incomplete or misleading advertising or allowing it. -/
def advertisingAccuracyCompliant (c : VersionContext)
    (falseIncompleteMisleadingOrLikely : Prop) : Prop :=
  c.applies ∧ (¬ falseIncompleteMisleadingOrLikely)

/-- Section 60. Substantiate specific claims, including applicable services within organization. -/
def advertisingClaimCompliant (c : VersionContext)
    (specificClaimsSubstantiated : Prop) : Prop :=
  c.applies ∧ (20260423 ≤ c.date ∧ specificClaimsSubstantiated)

/-- Section 61. No covered endorsement or gratitude except qualifying honours reflecting on profession. -/
def advertisingEndorsementCompliant (c : VersionContext)
    (usesCoveredTestimonial qualifyingAwardOrMerit : Prop) : Prop :=
  c.applies ∧ (20260423 ≤ c.date ∧ (usesCoveredTestimonial → qualifyingAwardOrMerit))

/-- Section 62. No advertising apt to denigrate persons in professional dealings. -/
def advertisingRespectCompliant (c : VersionContext)
    (likelyToDenigratePersonInProfessionalDealings : Prop) : Prop :=
  c.applies ∧ (¬ likelyToDenigratePersonInProfessionalDealings)

/-- Section 63. Readable fixed prices, covered services, expenses, additional charges and equal service prominence. -/
def advertisedFeeDetailsCompliant (c : VersionContext)
    (understandable fixedPrices servicesListed disbursementsAddressed possibleExtrasDisclosed servicesGivenEqualProminence : Prop) : Prop :=
  c.applies ∧ (understandable ∧ fixedPrices ∧ servicesListed ∧ disbursementsAddressed ∧ possibleExtrasDisclosed ∧ servicesGivenEqualProminence)

/-- Section 64. Disclosed duration of at least ninety days from last publication. Lower agreed fee permitted. -/
def advertisedFeeValidityCompliant (c : VersionContext)
    (validDaysAfterLastPublication : Nat) (durationDisclosed : Prop) : Prop :=
  c.applies ∧ (90 ≤ validDaysAfterLastPublication ∧ durationDisclosed)

/-- Section 65. Bars advertising directed at people vulnerable following a specific event. -/
def advertisingAudienceCompliant (c : VersionContext)
    (targetsPeopleVulnerableDueToSpecificEvent : Prop) : Prop :=
  c.applies ∧ (¬ targetsPeopleVulnerableDueToSpecificEvent)

/-- Section 66. Keep all advertising materials in original form for at least five years. -/
def advertisingRetentionCompliant (c : VersionContext)
    (yearsRetainedAfterLastPublication : Nat) (originalFormPreserved : Prop) : Prop :=
  c.applies ∧ (5 ≤ yearsRetainedAfterLastPublication ∧ originalFormPreserved)

/-- Section 67. Specified Order disclaimer where logo used, except professional cards. -/
def advertisingSymbolWarningCompliant (c : VersionContext)
    (orderSymbolUsed businessCard prescribedWarningIncluded : Prop) : Prop :=
  c.applies ∧ ((orderSymbolUsed ∧ ¬ businessCard) → prescribedWarningIncluded)

/-- Section 68. Must serve on covered body on qualifying request unless reasonable grounds. -/
def mustAcceptProfessionalFunction (c : VersionContext)
    (coveredOrderRequest reasonableGroundToRefuse : Prop) : Prop :=
  c.applies ∧ (coveredOrderRequest ∧ ¬ reasonableGroundToRefuse)

/-- Section 69. Prompt reply to correspondence from enumerated oversight actors. -/
def oversightCorrespondenceCompliant (c : VersionContext)
    (fromCoveredActor repliedAsSoonAsPossible : Prop) : Prop :=
  c.applies ∧ (fromCoveredActor → repliedAsSoonAsPossible)

/-- Section 70. Prohibits unfair professional dealing and attribution of others’ work to oneself. -/
def professionalDealingsCompliant (c : VersionContext)
    (breachOfTrustIntentionalDeceptionOrUnfairness takesOthersCredit : Prop) : Prop :=
  c.applies ∧ (¬ (breachOfTrustIntentionalDeceptionOrUnfairness ∨ takesOthersCredit))

/-- Section 71. Contribute to professional development to extent possible via sharing and participation. -/
def developmentContributionCompliant (c : VersionContext)
    (able knowledgeSharingAndTrainingParticipation : Prop) : Prop :=
  c.applies ∧ (able → knowledgeSharingAndTrainingParticipation)

/-- Section 72. Restricts co-practitioner names and ‘and associate’ wording. Separate retired or deceased partner caveat. -/
def partnershipNameCompliant (c : VersionContext)
    (allOtherNamesQualify saysAndAssociate anotherPractisingPartner omittedPractisingPartnerName : Prop) : Prop :=
  c.applies ∧ (allOtherNamesQualify ∧ (saysAndAssociate → anotherPractisingPartner ∧ omittedPractisingPartnerName))

/-- Section 73. One-year withdrawal rule and written authorization for retaining name after ending practice or death. -/
def formerMemberNameCompliant (c : VersionContext)
    (withdrawnMoreThanOneYear inAdvertising ceasedPracticeOrDied inPartnershipName
      writtenAuthorization : Prop) : Prop :=
  c.applies ∧ (withdrawnMoreThanOneYear → ¬ inAdvertising) ∧
    (withdrawnMoreThanOneYear ∧ inPartnershipName → ceasedPracticeOrDied ∧ writtenAuthorization) ∧
    (ceasedPracticeOrDied ∧ inPartnershipName → writtenAuthorization)

/-- Section 74. Reproduction must match original and bear required membership statement. -/
def orderSymbolReproductionCompliant (c : VersionContext)
    (matchesSecretaryOriginal membershipStatementDisplayed : Prop) : Prop :=
  c.applies ∧ (matchesSecretaryOriginal ∧ membershipStatementDisplayed)

/-- Section 75. Replaces former 1981 ethics and advertising rules. -/
def replacesPriorEthicsAndAdvertisingRules (c : VersionContext) : Prop :=
  c.applies

end QuebecLaw.ProfessionalCode.HistoricalAppraiserEthics
