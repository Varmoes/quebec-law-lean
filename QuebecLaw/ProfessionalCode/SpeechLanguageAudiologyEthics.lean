namespace QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyEthics

/-- Section 37. Notice and protection against prejudice on identifying a real or apparent conflict. -/
def conflictResponse (identifiedConflict notifiedClient guardedAgainstPrejudice : Prop) : Prop :=
  identifiedConflict → notifiedClient ∧ guardedAgainstPrejudice

/-- Section 38. Prohibition on false or inaccurate billing documents. -/
def billingAccuracy (falseOrInaccurateDocumentIssued : Prop) : Prop :=
  ¬ falseOrInaccurateDocumentIssued

/-- Section 39. Receipt prohibition and exceptions. -/
def improperBenefitReceived (benefitReceived modestGift earnedRemuneration : Prop) : Prop :=
  benefitReceived ∧ ¬ (modestGift ∨ earnedRemuneration)

/-- Section 40. Fee standards. -/
def fairFees (fair reasonable adapted proportionate : Prop) : Prop :=
  fair ∧ reasonable ∧ adapted ∧ proportionate

/-- Section 41. Cost and predicted overrun disclosures. -/
def expectedCostDisclosure (informedApproximateCost expectsOverrun promptlyExplainedOverrun : Prop) : Prop :=
  informedApproximateCost ∧ (expectsOverrun → promptlyExplainedOverrun)

/-- Section 42. Explanation and itemization. -/
def explainedFeeStatement (adequateExplanation identifiesProvider identifiesService : Prop) : Prop :=
  adequateExplanation ∧ identifiesProvider ∧ identifiesService

/-- Section 43. Missed-appointment fee conditions. -/
def missedAppointmentChargeGate (appointmentMissed reasonableFee disclosedAmountAndConditionsInAdvance : Prop) : Prop :=
  appointmentMissed ∧ reasonableFee ∧ disclosedAmountAndConditionsInAdvance

/-- Section 44. Bar on billing for unrendered services. -/
def chargesOnlyForServicesRendered (chargedForUnrenderedProfessionalServices : Prop) : Prop :=
  ¬ chargedForUnrenderedProfessionalServices

/-- Section 45. Bar on requiring professional fees in advance. -/
def advancePaymentBar (requiredProfessionalFeeInAdvance : Prop) : Prop :=
  ¬ requiredProfessionalFeeInAdvance

/-- Section 46. Interest alternatives. -/
def arrearsInterestGate (legalInterest agreedInWriting reasonableRate : Prop) : Prop :=
  legalInterest ∨ (agreedInWriting ∧ reasonableRate)

/-- Section 47. Settlement and information duties. -/
def feeDisputeSteps (recoveryProceedingsPlannedOrPersistentDispute attemptedSettlement informedOfConciliationAndArbitration : Prop) : Prop :=
  recoveryProceedingsPlannedOrPersistentDispute → attemptedSettlement ∧ informedOfConciliationAndArbitration

/-- Section 48. Delegated collection safeguards. -/
def delegatedCollectionSafeguards (tactAndModeration confidentiality lawfulCollection : Prop) : Prop :=
  tactAndModeration ∧ confidentiality ∧ lawfulCollection

/-- Section 49. Choice of record access and correction regime. -/
def recordAccessRegime (specialAccessLawApplies : Bool) : String :=
  if specialAccessLawApplies then "Applicable special law" else "P-39.1, ss. 27–41"

/-- Section 50. Response deadline for qualifying written deletion requests. -/
def deletionRequestTimely (daysFromReceipt : Nat) : Prop :=
  daysFromReceipt ≤ 30

/-- Section 51. Selected record and notice duties upon refusal. -/
def refusalDocumentation (reasonsInRecord decisionCopyInRecord informedOfWrittenCommentRight : Prop) : Prop :=
  reasonsInRecord ∧ decisionCopyInRecord ∧ informedOfWrittenCommentRight

/-- Section 52. Response deadline for qualifying written return or transfer requests. -/
def returnOrTransferRequestTimely (daysFromReceipt : Nat) : Prop :=
  daysFromReceipt ≤ 30

/-- Section 53. Just and reasonable reason prerequisite. -/
def earlyServiceCessationGate (justAndReasonableGround : Prop) : Prop :=
  justAndReasonableGround

/-- Section 54. Notice and suggested safeguards before cessation. -/
def cessationNoticeAndMitigation (informedAsSoonAsPossible suggestedHelpfulMeasures : Prop) : Prop :=
  informedAsSoonAsPossible ∧ suggestedHelpfulMeasures

/-- Section 55. Professional development contribution. -/
def professionalDevelopmentDuty (sharesKnowledgeAndExperienceWithinQualifications : Prop) : Prop :=
  sharesKnowledgeAndExperienceWithinQualifications

/-- Section 56. Selected duties toward peers and other professionals. -/
def collegialConduct (collaborates seeksHarmoniousRelations respondsDiligentlyWhenConsulted : Prop) : Prop :=
  collaborates ∧ seeksHarmoniousRelations ∧ respondsDiligentlyWhenConsulted

/-- Section 57. Cooperation and response duties. -/
def cooperationWithOrder (fullyCooperates promptlyRespondsToRepresentative : Prop) : Prop :=
  fullyCooperates ∧ promptlyRespondsToRepresentative

/-- Section 58. Intimidation and obstruction prohibitions. -/
def representativeNonInterference (intimidated obstructed : Prop) : Prop :=
  ¬ intimidated ∧ ¬ obstructed

/-- Section 59. Selected public protection and reporting duties. -/
def publicProtectionCooperation (recognizesOrderRole reportsWhenRequired : Prop) : Prop :=
  recognizesOrderRole ∧ reportsWhenRequired

/-- Section 60. Written permission prerequisite for contact. -/
def investigationContactGate (awareOfInvestigationOrServedComplaint coveredIndividual writtenSyndicPermission : Prop) : Prop :=
  awareOfInvestigationOrServedComplaint ∧ coveredIndividual → writtenSyndicPermission

/-- Section 61. Compliance with commitments to the Order. -/
def honourOrderCommitment (madeCommitment complied : Prop) : Prop :=
  madeCommitment → complied

/-- Section 62. Legal prerequisite of ethics approval. -/
def humanResearchApprovalGate (participatesInHumanResearch recognizedCompliantEthicsCommitteeApproved : Prop) : Prop :=
  participatesInHumanResearch → recognizedCompliantEthicsCommitteeApproved

/-- Section 63. Consideration of consequences and selected reporting duty. -/
def researchRiskNotification (foreseeableConsequencesConsidered riskOfHarm notifiedEthicsCommittee : Prop) : Prop :=
  foreseeableConsequencesConsidered ∧ (riskOfHarm → notifiedEthicsCommittee)

/-- Section 64. Prohibition on pressure toward potential participants. -/
def noResearchRecruitmentPressure (pressuresPotentialParticipant : Prop) : Prop :=
  ¬ pressuresPotentialParticipant

/-- Section 65. Withdrawal and prior notice conditions. -/
def researchWithdrawalDuty (expectedDisadvantagesOutweighBenefits previouslyNotifiedCompetentBody ceasedParticipation : Prop) : Prop :=
  expectedDisadvantagesOutweighBenefits → previouslyNotifiedCompetentBody ∧ ceasedParticipation

/-- Section 66. Prohibition on concealing negative research results. -/
def negativeResultsDisclosureDuty (concealsNegativeResults : Prop) : Prop :=
  ¬ concealsNegativeResults

/-- Section 67. Selected communication and advertising standards. -/
def publicCommunicationsStandards (moderate objective ethicsCompliant : Prop) : Prop :=
  moderate ∧ objective ∧ ethicsCompliant

/-- Section 68. Selected limits on advertising content. -/
def advertisingProfessionalEmphasis (commercializesProfession priceOverService : Prop) : Prop :=
  ¬ commercializesProfession ∧ ¬ priceOverService

/-- Section 69. Five-year retention minimum. -/
def advertisingRetention (yearsRetained : Nat) : Prop :=
  5 ≤ yearsRetained

/-- Section 70. Use of Order-provided symbol to indicate membership. -/
def orderSymbolMembershipUse (officialSymbolProvided denotesMembership : Prop) : Prop :=
  officialSymbolProvided ∧ denotesMembership

/-- Section 71. Previous ethics code replaced. -/
def predecessor  : String :=
  "C-26, r. 184"

end QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyEthics
