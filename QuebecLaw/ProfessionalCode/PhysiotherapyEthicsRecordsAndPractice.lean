namespace QuebecLaw.ProfessionalCode.PhysiotherapyEthicsRecordsAndPractice

/-- Section 46. Group privacy warning and prevention instructions. -/
def groupPrivacyComplies
    (groupService warnedOfDisclosure explainedPreventionAndPrivacyProtection : Prop) : Prop :=
  groupService → warnedOfDisclosure ∧ explainedPreventionAndPrivacyProtection

/-- Section 47. Full explanation of reason and possible uses. -/
def confidentialRequestComplies
    (requestsConfidentialClientInformation explainedReasonAndPossibleUses : Prop) : Prop :=
  requestsConfidentialClientInformation → explainedReasonAndPossibleUses

/-- Section 48. Necessary-only disclosure, prompt means, notice and record after statutory authorization. -/
def protectedDisclosureComplies
    (disclosedUnderCode60_4 necessaryInformationOnly immediate effectiveMeans identifiedSecrecy
    promptCompleteRecord : Prop) : Prop :=
  disclosedUnderCode60_4 → necessaryInformationOnly ∧ immediate ∧ effectiveMeans ∧
    identifiedSecrecy ∧ promptCompleteRecord

/-- Section 49. Sector law or P-39.1 fallback plus special rules. -/
def recordRightsFrameworkComplies
    (sectorLawApplies sectorRulesCompliedAndFacilitated privateSectorRulesCompliedAndFacilitated
    specialRulesMet : Prop) : Prop :=
  (sectorLawApplies → sectorRulesCompliedAndFacilitated) ∧ (¬ sectorLawApplies →
    privateSectorRulesCompliedAndFacilitated) ∧ specialRulesMet

/-- Section 50. Diligent response within 30 days for written consultation or copy requests. -/
def accessResponseComplies
    (writtenCoveredRequest diligentResponse : Prop) (daysFromReceipt : Nat) : Prop :=
  writtenCoveredRequest → diligentResponse ∧ daysFromReceipt ≤ 30

/-- Section 51. Notify client of right to submit written comments for filing. -/
def correctionRequestNoticeComplies
    (correctionRequested informedOfCommentAndFilingRight : Prop) : Prop :=
  correctionRequested → informedOfCommentAndFilingRight

/-- Section 52. File and confirm in writing within 30 days. -/
def commentsHandlingComplies
    (commentsReceived filed diligently writtenConfirmationSent : Prop) (daysFromReceipt : Nat) :
    Prop :=
  commentsReceived → filed ∧ diligently ∧ writtenConfirmationSent ∧ daysFromReceipt ≤ 30

/-- Section 53. Enter reasons and file the decision sent to requester. -/
def recordRefusalComplies
    (refusedAccessOrCorrection reasonsEntered copyOfSentDecisionFiled : Prop) : Prop :=
  refusedAccessOrCorrection → reasonsEntered ∧ copyOfSentDecisionFiled

/-- Section 54. Fee standard and specified factors. -/
def professionalFeesFair
    (warranted proportionate consideredExpertise consideredTimeNatureAndDifficulty : Prop) :
    Prop :=
  warranted ∧ proportionate ∧ consideredExpertise ∧ consideredTimeNatureAndDifficulty

/-- Section 55. Only charge for professional service provided. -/
def professionalFeeAllowed
    (serviceProvided : Prop) : Prop :=
  serviceProvided

/-- Section 56. Advance fee prohibition and written agreed conditions for reasonable appointment fees. -/
def billingPracticeComplies
    (advanceFeesDemandedOrReceived administrativeCharge missedOrCancelledByClient reasonable
    conditionsPredeterminedInWriting : Prop) : Prop :=
  ¬ advanceFeesDemandedOrReceived ∧ (administrativeCharge → missedOrCancelledByClient ∧
    reasonable ∧ conditionsPredeterminedInWriting)

/-- Section 57. Cost and payment information and prompt change disclosure. -/
def costDisclosureComplies
    (approximateExpectedFeesAndCostsDisclosed paymentTermsDisclosed changesOccurred
    notifiedImmediately : Prop) : Prop :=
  approximateExpectedFeesAndCostsDisclosed ∧ paymentTermsDisclosed ∧ (changesOccurred →
    notifiedImmediately)

/-- Section 58. Written bill and explanations. -/
def billingStatementComplies
    (writtenStatement necessaryStatementAndPaymentTermExplanations : Prop) : Prop :=
  writtenStatement ∧ necessaryStatementAndPaymentTermExplanations

/-- Section 59. Interest conditions and third-party collection duties. -/
def accountCollectionComplies
    (chargesOverdueInterest writtenAgreement reasonableRate appointedCollector
    tactModerationConfidentialityAndLawfulPractice : Prop) : Prop :=
  (chargesOverdueInterest → writtenAgreement ∧ reasonableRate) ∧ (appointedCollector →
    tactModerationConfidentialityAndLawfulPractice)

/-- Section 60. Exhaust other means before proceedings. -/
def feeLitigationAllowed
    (otherAvailableMeansExhausted : Prop) : Prop :=
  otherAvailableMeansExhausted

/-- Section 61. Correspondence to services and responsibilities, and independence. -/
def feeSharingAllowed
    (correspondsToServicesAndResponsibilities independencePreserved : Prop) : Prop :=
  correspondsToServicesAndResponsibilities ∧ independencePreserved

/-- Section 62. Adapted incorporated duties and supplementary research rules. -/
def humanResearchRulesComply
    (participatesInHumanResearch adaptedChapterIIDivisionsIAndII researchSubdivisionComplied :
    Prop) : Prop :=
  participatesInHumanResearch → adaptedChapterIIDivisionsIAndII ∧ researchSubdivisionComplied

/-- Section 63. Consequences, consultation and physical and psychological integrity. -/
def researchPlanningComplies
    (consideredForeseeableParticipantAndSocietalConsequences consultedUsefulPeople
    collaboratorsRespectParticipantIntegrity : Prop) : Prop :=
  consideredForeseeableParticipantAndSocietalConsequences ∧ consultedUsefulPeople ∧
    collaboratorsRespectParticipantIntegrity

/-- Section 64. Compliant ethics committee approval and monitoring. -/
def researchOversightComplies
    (approvedByCommittee monitoredByCommittee committeeCompliant : Prop) : Prop :=
  approvedByCommittee ∧ monitoredByCommittee ∧ committeeCompliant

/-- Section 65. Accepted ethics and scientific integrity standards. -/
def researchIntegrityComplies
    (acceptedEthics acceptedScientificIntegrity : Prop) : Prop :=
  acceptedEthics ∧ acceptedScientificIntegrity

/-- Section 66. Disclosures, consent at participation or protocol change, revocability and confidentiality. -/
def participantConsentComplies
    (informedOfGoalsBenefitsRisksAndInconveniences informedOfInsufficientTestingIfApplicable
    informedOfStandardBenefitsIfApplicable informedOfMemberBenefitIfApplicable
    freeEnlightenedConsentAtApplicableStage informedRevocable informedOfPrivacyMeasures : Prop)
    : Prop :=
  informedOfGoalsBenefitsRisksAndInconveniences ∧ informedOfInsufficientTestingIfApplicable ∧
    informedOfStandardBenefitsIfApplicable ∧ informedOfMemberBenefitIfApplicable ∧
    freeEnlightenedConsentAtApplicableStage ∧ informedRevocable ∧ informedOfPrivacyMeasures

/-- Section 67. Written and verbal public communications across media. -/
def publicStatement
    (writtenOrVerbal intendedForPublic : Prop) : Prop :=
  writtenOrVerbal ∧ intendedForPublic

/-- Section 68. Name and physical therapist or physiotherapy technologist title in member or agent communications. -/
def advertisementIdentificationComplies
    (memberName correctProfessionalTitle : Prop) : Prop :=
  memberName ∧ correctProfessionalTitle

/-- Section 69. Objectivity and moderation. -/
def publicCommunicationToneComplies
    (objective moderate : Prop) : Prop :=
  objective ∧ moderate

/-- Section 70. Professionalism and protection of the profession's image. -/
def professionalImageComplies
    (professionalism noTarnishing noMercantileCharacter : Prop) : Prop :=
  professionalism ∧ noTarnishing ∧ noMercantileCharacter

/-- Section 71. Avoid implication that unauthorized persons perform reserved services. -/
def reservedActivityAdvertisingComplies
    (mentionsReservedActivity impliesUnauthorizedProvider : Prop) : Prop :=
  mentionsReservedActivity → ¬ impliesUnauthorizedProvider

/-- Section 72. Substantiate special skill or quality claims. -/
def publicSkillClaimComplies
    (claimsSpecificSkills orQualities substantiated : Prop) : Prop :=
  (claimsSpecificSkills ∨ orQualities) → substantiated

/-- Section 73. Seven content prohibitions. FR 73(7) says indûment, EN omits an express unduly modifier. Supply applicability of the bar after evaluating the governing standard. -/
def publicContentPermitted
    (falseIncompleteOrMisleading unsupportedByRecognizedStandards disparagesOthers
    promotesUnrecognizedCare recommendsUnrelatedProductOrService promotesDiscountOrFreeOffer
    vulnerabilityInfluenceBarApplies : Prop) : Prop :=
  ¬ falseIncompleteOrMisleading ∧ ¬ unsupportedByRecognizedStandards ∧ ¬ disparagesOthers ∧ ¬
    promotesUnrecognizedCare ∧ ¬ recommendsUnrelatedProductOrService ∧ ¬
    promotesDiscountOrFreeOffer ∧ ¬ vulnerabilityInfluenceBarApplies

/-- Section 74. Scope, extras and minimum 90-day validity, with agreed lower amount allowed separately. -/
def advertisedPriceComplies
    (includedServicesDescribed possibleExtrasDisclosed : Prop) (daysValidFromLastPublication :
    Nat) : Prop :=
  includedServicesDescribed ∧ possibleExtrasDisclosed ∧ 90 ≤ daysValidFromLastPublication

/-- Section 75. Four contexts and prescribed wording. -/
def orderSymbolUseAllowed
    (communication businessCard website requiredClientDocument prescribedWording : Prop) : Prop
    :=
  (communication ∨ businessCard ∨ website ∨ requiredClientDocument) ∧ prescribedWording

/-- Section 76. Fidelity and no implication of Order approval or origin. -/
def orderSymbolReproductionComplies
    (trueToSecretarysOriginal noSuggestionOfOrderOriginOrApproval : Prop) : Prop :=
  trueToSecretarysOriginal ∧ noSuggestionOfOrderOriginOrApproval

/-- Section 77. Three-year retention and production on authorized request. -/
def publicCommunicationRetentionComplies
    (completeCopyHeldThreeYearsAfterLastPublication orderRepresentativeRequests copyProvided :
    Prop) : Prop :=
  completeCopyHeldThreeYearsAfterLastPublication ∧ (orderRepresentativeRequests → copyProvided)

/-- Section 78. Quality improvement and access support. -/
def serviceImprovementComplies
    (promotesQuality supportsAccessibilityMeasures : Prop) : Prop :=
  promotesQuality ∧ supportsAccessibilityMeasures

/-- Section 79. Development and quality contribution within ability. -/
def practiceDevelopmentComplies
    (participatesWithinResourcesQualificationsExperience : Prop) : Prop :=
  participatesWithinResourcesQualificationsExperience

/-- Section 80. Cooperation and timely advice or notice of inability. -/
def professionalCollaborationComplies
    (collaborates qualifyingConsultation canAdvise promptlyAdvised promptlyNotifiedInability :
    Prop) : Prop :=
  collaborates ∧ (qualifyingConsultation → (canAdvise → promptlyAdvised) ∧ (¬ canAdvise →
    promptlyNotifiedInability))

/-- Section 81. Reason to believe triggers notice to Order. -/
def orderReportingRequired
    (reasonToBelieveTitleOrReservedPracticeViolation reasonToBelieveApplicantIneligible : Prop)
    : Prop :=
  reasonToBelieveTitleOrReservedPracticeViolation ∨ reasonToBelieveApplicantIneligible

/-- Section 82. Reason to believe triggers notice to syndic. -/
def syndicReportingRequired
    (reasonToBelieveCompetenceOrIntegrityAtRisk
    reasonToBelieveProfessionalCodeOrRegulatoryBreach : Prop) : Prop :=
  reasonToBelieveCompetenceOrIntegrityAtRisk ∨ reasonToBelieveProfessionalCodeOrRegulatoryBreach

/-- Section 83. Answer covered oral or written requests fully, truthfully and as required. -/
def orderRequestResponseComplies
    (authorizedRequest complete truthful prescribedTimeAndMeans : Prop) : Prop :=
  authorizedRequest → complete ∧ truthful ∧ prescribedTimeAndMeans

/-- Section 84. Availability for a required meeting. -/
def requiredMeetingCompliance
    (authorizedOfficialRequiresMeeting available : Prop) : Prop :=
  authorizedOfficialRequiresMeeting → available

/-- Section 85. Honoring commitments and decisions of designated bodies and officials. -/
def orderCommitmentsComply
    (respectedCommitments compliedWithDecisions : Prop) : Prop :=
  respectedCommitments ∧ compliedWithDecisions

/-- Section 86. Protected reporting and cooperation, and prohibited interference. -/
def reportingInterferenceProhibited
    (influenceIntimidationThreatHarassmentOrRetaliation
    basedOnActualOrIntendedReportOrCooperation : Prop) : Prop :=
  influenceIntimidationThreatHarassmentOrRetaliation ∧
    basedOnActualOrIntendedReportOrCooperation

/-- Section 87. Written permission after notice, for direct or indirect contact about matter. -/
def investigationContactComplies
    (notifiedOfInvestigationOrComplaint discussesWithRequesterOrParticipant
    writtenSyndicPermission : Prop) : Prop :=
  notifiedOfInvestigationOrComplaint ∧ discussesWithRequesterOrParticipant →
    writtenSyndicPermission

/-- Section 88. Replacement of C-26, r. 197. -/
def formerCodeReplaced
    (isC26Regulation197 : Prop) : Prop :=
  isC26Regulation197

/-- Section 48. Required contents of the record of a protected disclosure. -/
def protectedDisclosureRecordComplete (subject reasons dateAndTime recipientName
    meansOfCommunication : Prop) : Prop :=
  subject ∧ reasons ∧ dateAndTime ∧ recipientName ∧ meansOfCommunication

/-- Section 74. A member and client may agree to a price below the advertised amount. -/
def lowerThanAdvertisedPriceAllowed (agreedWithClient : Prop) : Prop :=
  agreedWithClient

/-- Section 75. Prescribed wording in the English edition. -/
def englishOrderSymbolWordingComplies (wording : String) : Prop :=
  wording = "member of the Ordre professionnel de la physiothérapie du Québec" ∨
    wording = "OPPQ member"

end QuebecLaw.ProfessionalCode.PhysiotherapyEthicsRecordsAndPractice
