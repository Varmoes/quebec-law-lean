/-! Partial models of C-26, r. 14.1. -/

namespace QuebecLaw.ProfessionalCode.CharteredAdministratorFeesAndPublicDuties

structure VersionContext where
  date : Nat
  archivedVersionApplies : Prop

def VersionContext.applies (c : VersionContext) : Prop :=
  20140227 ≤ c.date ∧ c.archivedVersionApplies

def VersionContext.earlierOrganizationRulesApply (c : VersionContext) : Prop :=
  c.applies ∧ c.date < 20260521

/-- Earlier section 47, as preserved in the English placeholder. -/
def earlierInvoiceCompliant (c : VersionContext)
    (partnershipOrJointStockCompany separatelyStated : Prop) : Prop :=
  c.earlierOrganizationRulesApply ∧ (partnershipOrJointStockCompany → separatelyStated)

/-- Earlier section 48, as preserved in the English placeholder. -/
def earlierFeesBelongToCompany (c : VersionContext)
    (servicesWithinAndForJointStockCompany agreementOtherwise : Prop) : Prop :=
  c.earlierOrganizationRulesApply ∧ servicesWithinAndForJointStockCompany ∧ ¬ agreementOtherwise

/-- Earlier section 51(5). The caller establishes the covered affiliate, triggering
sanction and the applicability of the statutory cure conditions. -/
def earlierSanctionedAffiliatePracticeDerogatory (c : VersionContext)
    (coveredPartnershipOrCompanyActivityOrInterest affiliateTriggeringSanction
      allApplicableCurativeConditionsMetWithinFifteenDays : Prop) : Prop :=
  c.earlierOrganizationRulesApply ∧ coveredPartnershipOrCompanyActivityOrInterest ∧
    affiliateTriggeringSanction ∧ ¬ allApplicableCurativeConditionsMetWithinFifteenDays

/-- Earlier section 65, as preserved in the English placeholder. -/
def earlierPartnershipOrCompanyNameCompliant (c : VersionContext)
    (numericDeceptiveOrDishonourableName reservedTitleUsed allServicesProvidedByAdministrators :
      Prop) : Prop :=
  c.earlierOrganizationRulesApply ∧ ¬ numericDeceptiveOrDishonourableName ∧
    (reservedTitleUsed → allServicesProvidedByAdministrators)

/-- Section 35. One fee source unless all parties expressly agree. Client or representative pays unless client directs otherwise. -/
def feeSourceCompliant (c : VersionContext)
    (singleSource allPartiesExpresslyAgreed clientOrRepresentativePaid contraryClientInstruction : Prop) : Prop :=
  c.applies ∧ ((singleSource ∨ allPartiesExpresslyAgreed) ∧ (clientOrRepresentativePaid ∨ contraryClientInstruction))

/-- Section 36. Preserve confidentiality and take reasonable protective measures with staff and collaborators. -/
def secrecySafeguardsCompliant (c : VersionContext)
    (secrecyPreserved reasonableMeasuresForPersonnelAndCollaborators : Prop) : Prop :=
  c.applies ∧ (secrecyPreserved ∧ reasonableMeasuresForPersonnelAndCollaborators)

/-- Section 37. Prohibits confidential use to client detriment or for direct or indirect benefit. -/
def confidentialUseProhibited (c : VersionContext)
    (harmsClient intendedBenefitForSelfOrAnother : Prop) : Prop :=
  c.applies ∧ (harmsClient ∨ intendedBenefitForSelfOrAnother)

/-- Section 38. Written authorization or express legislative requirement or permission. -/
def releaseFromSecrecyPermitted (c : VersionContext)
    (writtenClientPermission lawRequiresOrExpresslyPermits : Prop) : Prop :=
  c.applies ∧ (writtenClientPermission ∨ lawRequiresOrExpresslyPermits)

/-- Section 39. Prompt confirmation if oral, prescribed client record and notice to syndic after a section 60.4 disclosure. -/
def secrecyDisclosureFollowupCompliant (c : VersionContext)
    (asSoonAsPossible oralDisclosure writtenConfirmation recordComplete syndicNotifiedWithRecordInformation : Prop) : Prop :=
  c.applies ∧ (20240711 ≤ c.date ∧ asSoonAsPossible ∧ (oralDisclosure → writtenConfirmation) ∧ recordComplete ∧ syndicNotifiedWithRecordInformation)

/-- Section 40. Prompt response within 30 days, with limited reasonable processing charges and advance estimate. -/
def documentAccessResponseCompliant (c : VersionContext)
    (days : Nat) (prompt noFee permittedReasonableCostOnly advanceEstimate : Prop) : Prop :=
  c.applies ∧ (days ≤ 30 ∧ prompt ∧ (noFee ∨ (permittedReasonableCostOnly ∧ advanceEstimate)))

/-- Section 41. Prompt correction, deletion or filing response within 30 days with free copy or attestation and Civil Code duties. -/
def recordCorrectionResponseCompliant (c : VersionContext)
    (days : Nat) (prompt remedialCopyOrAttestationFree civilCodeDutiesMet : Prop) : Prop :=
  c.applies ∧ (days ≤ 30 ∧ prompt ∧ remedialCopyOrAttestationFree ∧ civilCodeDutiesMet)

/-- Section 42. Prompt document return on written request within 30 days even when fees unpaid. -/
def entrustedDocumentReturnCompliant (c : VersionContext)
    (days : Nat) (writtenRequest prompt returned feeReasonablyLimitedToTransmission : Prop) : Prop :=
  c.applies ∧ (writtenRequest ∧ days ≤ 30 ∧ prompt ∧ returned ∧ feeReasonablyLimitedToTransmission)

/-- Section 43. Fees justified by circumstances and proportional to services, using statutory factors. -/
def professionalFeeCompliant (c : VersionContext)
    (circumstancesJustify proportionate consideredFactors : Prop) : Prop :=
  c.applies ∧ (circumstancesJustify ∧ proportionate ∧ consideredFactors)

/-- Section 44. Client informed of approximate and foreseeable cost before work begins. -/
def approximateCostDisclosed (c : VersionContext)
    (approximateForeseeableCostKnownBeforeWork : Prop) : Prop :=
  c.applies ∧ (approximateForeseeableCostKnownBeforeWork)

/-- Section 45. Bars fees for specified exchanges following a syndic-related request. -/
def syndicContactFeeProhibited (c : VersionContext)
    (coveredCommunication respondingToCoveredRequest aboutMatterConcerningAdministrator : Prop) : Prop :=
  c.applies ∧ (coveredCommunication ∧ respondingToCoveredRequest ∧ aboutMatterConcerningAdministrator)

/-- Section 46. May charge fees only for professional services rendered. -/
def serviceFeeChargeAllowed (c : VersionContext)
    (professionalServiceRendered : Prop) : Prop :=
  c.applies ∧ (professionalServiceRendered)

/-- Section 47. Current French wording applies separate fee statement to organizations. Older EN wording refers to partnerships and joint-stock companies. -/
def organizationInvoiceCompliant (c : VersionContext)
    (practisesInOrganization professionalFeesShownSeparately : Prop) : Prop :=
  c.applies ∧ (20260521 ≤ c.date ∧ (practisesInOrganization → professionalFeesShownSeparately))

/-- Section 49. Written notice before collecting reasonable interest on outstanding accounts. -/
def interestCollectionAllowed (c : VersionContext)
    (priorWrittenNotice reasonableInterestRate : Prop) : Prop :=
  c.applies ∧ (priorWrittenNotice ∧ reasonableInterestRate)

/-- Section 50. Ensure outside collector uses tact and moderation. -/
def thirdPartyCollectionCompliant (c : VersionContext)
    (collectorActsTactfullyAndModerately : Prop) : Prop :=
  c.applies ∧ (collectorActsTactfullyAndModerately)

/-- Section 51. Current French paragraphs 1–4. Paragraph 5 is repealed in French and retained in older EN placeholder. -/
def enumeratedDerogatoryAct (c : VersionContext)
    (compromisingCircumstances unauthorizedComplainantContact syndicRequirementRefusedOrNeglected continuingInViolation : Prop) : Prop :=
  c.applies ∧ (20260521 ≤ c.date ∧ (compromisingCircumstances ∨ unauthorizedComplainantContact ∨ syndicRequirementRefusedOrNeglected ∨ continuingInViolation))

/-- Section 52. Accuracy and integrity to Order and compliance with oversight commitments. -/
def orderInformationCompliant (c : VersionContext)
    (informationAccurateAndIntact supervisionCommitmentsHonoured : Prop) : Prop :=
  c.applies ∧ (informationAccurateAndIntact ∧ supervisionCommitmentsHonoured)

/-- Section 53. Prompt response and availability to listed oversight actors. -/
def oversightResponseCompliant (c : VersionContext)
    (promptReply availableForRequiredMeetings : Prop) : Prop :=
  c.applies ∧ (promptReply ∧ availableForRequiredMeetings)

/-- Section 54. Participation in covered body on request where possible, with exceptional exemption route. -/
def participationRequired (c : VersionContext)
    (orderRequested possible applicableExemptionGranted : Prop) : Prop :=
  c.applies ∧ (orderRequested ∧ possible ∧ ¬ applicableExemptionGranted)

/-- Section 55. Dignity, courtesy, respect and integrity in professional dealings. -/
def professionalRelationsCompliant (c : VersionContext)
    (dignity courtesy respect integrity : Prop) : Prop :=
  c.applies ∧ (dignity ∧ courtesy ∧ respect ∧ integrity)

/-- Section 56. Distinct timely reports to secretary and syndic when grounds exist. -/
def reportingCompliant (c : VersionContext)
    (admissionOrTitleConcern peerPracticeOrConductConcern informedSecretaryTimely informedSyndicTimely : Prop) : Prop :=
  c.applies ∧ (20240711 ≤ c.date ∧ (admissionOrTitleConcern → informedSecretaryTimely) ∧ (peerPracticeOrConductConcern → informedSyndicTimely))

/-- Section 57. Identify professional status and sign reports and documents with capacity. -/
def professionalIdentificationCompliant (c : VersionContext)
    (identifiedAsCharteredAdministrator reportsSignedAndCapacityShown : Prop) : Prop :=
  c.applies ∧ (identifiedAsCharteredAdministrator ∧ reportsSignedAndCapacityShown)

/-- Section 58. Contribute to advancement to extent possible. -/
def professionalAdvancementCompliant (c : VersionContext)
    (possible contributed : Prop) : Prop :=
  c.applies ∧ (possible → contributed)

/-- Section 59. Bars making or allowing misleading or dishonourable advertising. -/
def advertisingCompliant (c : VersionContext)
    (falseOrMisleading likelyToMislead contraryToProfessionalHonourOrDignity : Prop) : Prop :=
  c.applies ∧ (¬ (falseOrMisleading ∨ likelyToMislead ∨ contraryToProfessionalHonourOrDignity))

/-- Section 60. Specific advertised qualities or skills must be substantiated. -/
def advertisedClaimAllowed (c : VersionContext)
    (claimSubstantiated : Prop) : Prop :=
  c.applies ∧ (claimSubstantiated)

/-- Section 61. 45-day offer term, cost disclosures and relative prominence. -/
def advertisedOfferCompliant (c : VersionContext)
    (daysAfterLastPublication : Nat) (adequateServiceAndCostInformation exclusionsAndExtrasDisclosed feesNotMoreProminent : Prop) : Prop :=
  c.applies ∧ (45 ≤ daysAfterLastPublication ∧ adequateServiceAndCostInformation ∧ exclusionsAndExtrasDisclosed ∧ feesNotMoreProminent)

/-- Section 62. No endorsement or recognition testimonial in public advertising. -/
def publicAdvertisementCompliant (c : VersionContext)
    (usesEndorsementOrExpressionOfThanks : Prop) : Prop :=
  c.applies ∧ (¬ usesEndorsementOrExpressionOfThanks)

/-- Section 63. Approved graphic symbol and no suggestion ad emanates from Order. -/
def orderSymbolUseCompliant (c : VersionContext)
    (symbolMatchesApproved doesNotSuggestOrderAdvertisement : Prop) : Prop :=
  c.applies ∧ (symbolMatchesApproved ∧ doesNotSuggestOrderAdvertisement)

/-- Section 64. Association graphic symbol must comply with Order’s licence. -/
def associationSymbolUseCompliant (c : VersionContext)
    (compliesWithOrderLicence : Prop) : Prop :=
  c.applies ∧ (compliesWithOrderLicence)

/-- Section 65. Current French naming and reserved title restrictions apply to organizations. Older EN wording covers partnership or joint-stock company. -/
def organizationNameCompliant (c : VersionContext)
    (numericDeceptiveOrDishonourableName reservedTitleUsed allServicesProvidedByCharteredAdministrators : Prop) : Prop :=
  c.applies ∧ (20260521 ≤ c.date ∧ ¬ numericDeceptiveOrDishonourableName ∧ (reservedTitleUsed → allServicesProvidedByCharteredAdministrators))

/-- Section 66. The regulation replaces C-26, r. 14. -/
def replacesFormerEthicsCode (c : VersionContext) : Prop :=
  c.applies

end QuebecLaw.ProfessionalCode.CharteredAdministratorFeesAndPublicDuties
