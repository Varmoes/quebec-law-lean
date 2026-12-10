namespace QuebecLaw.FinancialDistribution.InsuranceDisclosureAndBrokerDuties

/-- Section 31. Before offering coverage, specified representatives disclose authorized insurers and prescribed information. -/
def InsurancePreOfferDisclosureSatisfied
    (listedRepresentativeClass insurerNamesDisclosedBeforeOffer prescribedInformationAndMannerSatisfied : Prop) : Prop :=
  listedRepresentativeClass → insurerNamesDisclosedBeforeOffer ∧ prescribedInformationAndMannerSatisfied

/-- Section 32. Representative discloses insurer or exclusive firm status. -/
def ExclusiveInsuranceRelationshipDisclosed
    (representativeActsForInsurerFirm representativeActsForFirmBoundToSingleInsurer relationshipDisclosed : Prop) : Prop :=
  (representativeActsForInsurerFirm ∨ representativeActsForFirmBoundToSingleInsurer) → relationshipDisclosed

/-- Section 33. Separate form for requested proposal medical or lifestyle information. -/
def SensitiveProposalInformationKeptSeparate
    (insurerRequiresMedicalOrLifestylePersonalInformationForProposal separateCollectionForm : Prop) : Prop :=
  insurerRequiresMedicalOrLifestylePersonalInformationForProposal → separateCollectionForm

/-- Section 34. Limited general-form inquiry subject to protection against disease revelation. -/
def LimitedGeneralFormHealthQuestionAllowed
    (listedHealthInquiryWithinStatedPeriod responseDoesNotRevealDisease : Prop) : Prop :=
  listedHealthInquiryWithinStatedPeriod ∧ responseDoesNotRevealDisease

/-- Section 35. Submission only to insurer and no retention or other disclosure for covered non-insurer firm representatives. -/
def SensitiveApplicationFormRoutingSatisfied
    (coveredRepresentative receivedCompletedSensitiveForm formSentOnlyToInsurer noCopyRetained noDisclosureToOthers : Prop) : Prop :=
  coveredRepresentative ∧ receivedCompletedSensitiveForm → formSentOnlyToInsurer ∧ noCopyRetained ∧ noDisclosureToOthers

/-- Section 36. Insured claim filed with credit-and-insurance firm triggers confidentiality and restricted routing. -/
def SensitiveClaimRoutingSatisfied
    (medicalOrLifestyleInfoPreviouslySupplied insuredLoss claimFiledWithDualServiceFirm copiesNotKept documentsSentOnlyToInsurer noDisclosureToOthers : Prop) : Prop :=
  medicalOrLifestyleInfoPreviouslySupplied ∧ insuredLoss ∧ claimFiledWithDualServiceFirm → copiesNotKept ∧ documentsSentOnlyToInsurer ∧ noDisclosureToOthers

/-- Section 37. Prohibits this disclosure even when client authorizes it. -/
def InsurerDisclosureToDualServiceFirmProhibited
    (medicalOrLifestyleInfoFromClient targetFirmOffersCreditAndInsurance : Prop) : Prop :=
  medicalOrLifestyleInfoFromClient ∧ targetFirmOffersCreditAndInsurance

/-- Section 38. Ability to obtain quotes from at least three separate financial groups for covered offers. -/
def DamageInsuranceQuoteAvailabilitySatisfied
    (directPublicOffer prescribedProductClass clientNaturalPerson : Prop) (distinctEligibleGroups : Nat) : Prop :=
  directPublicOffer ∧ prescribedProductClass ∧ clientNaturalPerson → 3 ≤ distinctEligibleGroups

/-- Section 39. Changed coverage renewal triggers steps to ensure fit. -/
def InsuranceRenewalCoverageAssessmentSatisfied
    (damageInsuranceAgentOrBroker changeOtherThanPremium necessaryStepsToEnsureSuitableCoverage : Prop) : Prop :=
  damageInsuranceAgentOrBroker ∧ changeOtherThanPremium → necessaryStepsToEnsureSuitableCoverage

/-- Section 41. Only special broker from compliant firm may offer outside insurer products. -/
def OutsideInsurerBrokerStatusSatisfied
    (regulatorAuthorizedSpecialBroker firmCompliesWithSection77Paragraph2 : Prop) : Prop :=
  regulatorAuthorizedSpecialBroker ∧ firmCompliesWithSection77Paragraph2

/-- Section 42. Market scarcity gate is subject to an automobile insurance exception in this section. -/
def OutsideInsurerScarcityGateSatisfied
    (automobileInsurance scarcityJustifies : Prop) : Prop :=
  automobileInsurance ∨ scarcityJustifies

/-- Section 43. Written pre-placement client notice and required contents. -/
def OutsideInsurerPlacementNoticeSatisfied
    (writtenNoticeBeforePlacement statesNotAuthorizedAndNoQuebecEstablishment otherPrescribedInformationIncluded : Prop) : Prop :=
  writtenNoticeBeforePlacement ∧ statesNotAuthorizedAndNoQuebecEstablishment ∧ otherPrescribedInformationIncluded

/-- Section 44. Certificate needed to use claims-adjuster title and regulated variants. -/
def ClaimsAdjusterTitleUseAuthorized
    (coveredTitleOrAbbreviation appropriateAuthorityCertificate : Prop) : Prop :=
  coveredTitleOrAbbreviation → appropriateAuthorityCertificate

/-- Section 47. Insurer representation disclosed when contacting insured loss claimant. -/
def ClaimsAdjusterInsurerRoleDisclosed
    (actingForInsurer contactsPersonWhoSufferedInsuredLoss disclosedInsurerRole : Prop) : Prop :=
  actingForInsurer ∧ contactsPersonWhoSufferedInsuredLoss → disclosedInsurerRole

/-- Section 48. Claimant to be offered both compensation models. -/
def ClaimsAdjusterCompensationChoicesOffered
    (offeringServicesToClaimant hourlyContractOffered percentageContractOffered : Prop) : Prop :=
  offeringServicesToClaimant → hourlyContractOffered ∧ percentageContractOffered

/-- Section 49. Copy receipt is a necessary binding-effect gate. -/
def ClaimantContractCopyGateSatisfied
    (claimantReceivedContractCopy : Prop) : Prop :=
  claimantReceivedContractCopy

/-- Section 50. Registered notice within ten days of receipt. -/
def AdjusterContractRescissionTimely
    (registeredMailNoticeSent : Prop) (daysSinceContractReceived : Nat) : Prop :=
  registeredMailNoticeSent ∧ daysSinceContractReceived ≤ 10

/-- Section 50.1. Supervision and identity disclosure and referral on request. -/
def SupervisedClaimsConductSatisfied
    (coveredSupervisedPerson supervisionDisclosed supervisorIdentityDisclosed referralRequested recordReferred : Prop) : Prop :=
  coveredSupervisedPerson → supervisionDisclosed ∧ supervisorIdentityDisclosed ∧ (referralRequested → recordReferred)

/-- Section 56. Certificate requirement under the section’s express reservation. -/
def FinancialPlannerCertificateRequired
    (coveredTitleOrServiceOffer section60ExceptionApplies : Prop) : Prop :=
  coveredTitleOrServiceOffer ∧ ¬ section60ExceptionApplies

/-- Section 57. Institute diploma necessary for certificate. -/
def FinancialPlannerDiplomaGateSatisfied
    (diplomaFromSpecifiedInstitute : Prop) : Prop :=
  diplomaFromSpecifiedInstitute

/-- Section 58.1. Assessment, advice and conditional suitable-loan proposal. -/
def MortgageBrokerNeedsDutiesSatisfied
    (clientNeedsAssessed appropriateAdvice suitableLoanCanBeProposed suitableLoanProposed : Prop) : Prop :=
  clientNeedsAssessed ∧ appropriateAdvice ∧ (suitableLoanCanBeProposed → suitableLoanProposed)

/-- Section 58.2. Pre-agreement explanation of suitability, terms and hypothec nature. -/
def MortgageOfferExplanationSatisfied
    (beforeAgreement describedLoanAgainstNeeds conditionsSpecified hypothecNatureSpecified : Prop) : Prop :=
  beforeAgreement ∧ describedLoanAgainstNeeds ∧ conditionsSpecified ∧ hypothecNatureSpecified

/-- Section 58.3. Before proposing loan, disclose lenders with whom clients have entered agreements and prescribed information. -/
def MortgageLenderDisclosureSatisfied
    (beforeProposal clientLendersNamed prescribedMannerAndInformationSatisfied : Prop) : Prop :=
  beforeProposal ∧ clientLendersNamed ∧ prescribedMannerAndInformationSatisfied

/-- Section 58.4. Client disclosure of relationship between offering lender and broker or represented entity. -/
def MortgageBusinessRelationshipDisclosed
    (brokerOrActingFirmOrPartnershipHasRelationshipWithOfferingLender clientInformed : Prop) : Prop :=
  brokerOrActingFirmOrPartnershipHasRelationshipWithOfferingLender → clientInformed

end QuebecLaw.FinancialDistribution.InsuranceDisclosureAndBrokerDuties
