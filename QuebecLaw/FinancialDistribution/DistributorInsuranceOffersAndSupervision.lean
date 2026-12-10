namespace QuebecLaw.FinancialDistribution.DistributorInsuranceOffersAndSupervision

def annualProductReportCompliant (policiesCertificatesAndPremiums claimsAndIndemnities
    rescissionsAndCancellations distributorAndThirdPartyRemuneration : Prop) : Prop :=
  policiesCertificatesAndPremiums ∧ claimsAndIndemnities ∧ rescissionsAndCancellations ∧
    distributorAndThirdPartyRemuneration

def ordinaryProductOfferCompliant (summaryPreparedBeforeOffer mandatesDeliveryAtOffer
    includesScheduleTwoFactSheet : Prop) : Prop :=
  summaryPreparedBeforeOffer ∧ mandatesDeliveryAtOffer ∧ includesScheduleTwoFactSheet

def deliveryExceptionMandateCompliant (communicationPreventsImmediateDelivery
    mandatesNoticeOfInability requiresConsentAtOfferToDeliveryByPolicyOrCertificate
    requiresCommunicatingDocumentInformation : Prop) : Prop :=
  communicationPreventsImmediateDelivery ∧ mandatesNoticeOfInability ∧
    requiresConsentAtOfferToDeliveryByPolicyOrCertificate ∧ requiresCommunicatingDocumentInformation

def offerRecordAccessible (clientOrAuthorityRequests allOfferInformationAndDocumentsProducible :
    Prop) : Prop :=
  clientOrAuthorityRequests → allOfferInformationAndDocumentsProducible

def specificConsentNoticeRequired (medicalOrLifestyleInformationCollected
    distributorWishesClerksToReuseInformationForOtherPurposes : Prop) : Prop :=
  medicalOrLifestyleInformationCollected ∧ distributorWishesClerksToReuseInformationForOtherPurposes

def specificConsentNoticeCompliant (deliveredToClient usesScheduleThreeForm : Prop) : Prop :=
  deliveredToClient ∧ usesScheduleThreeForm

def freeChoiceNoticeRequired (distributorOffersFinancingRequiringRepaymentInsurance :
    Prop) : Prop := distributorOffersFinancingRequiringRepaymentInsurance

def freeChoiceNoticeCompliant (deliveredToClient usesScheduleFourForm : Prop) : Prop :=
  deliveredToClient ∧ usesScheduleFourForm

def distributorAssistanceCompliant (serviceAnswersQuestionsForEachOfferedProduct : Prop) :
    Prop := serviceAnswersQuestionsForEachOfferedProduct

def summaryPresentationCompliant (onlyProduct concise explanatory clearReadableSpecificNonMisleading
    accurate advertisingOrPromotion isPolicyOrCertificate : Prop) : Prop :=
  onlyProduct ∧ concise ∧ explanatory ∧ clearReadableSpecificNonMisleading ∧ accurate ∧
    ¬ advertisingOrPromotion ∧ ¬ isPolicyOrCertificate

def specimenReferenceAllowed (necessary relevantSectionsAnswerInformationMissingFromSummary :
    Prop) : Prop :=
  necessary ∧ relevantSectionsAnswerInformationMissingFromSummary

inductive SummaryItem where
  | insurerNameAndContact | insurerRegisterClientNumberAndAuthorityWebsite | productNameAndType
  | eligibility | distributorNameAndContact | coverageExclusionsAndLimitations
  | otherClausesAffectingCoverage | misrepresentationAndConcealmentWarnings
  | cancellationRightDurationAndProcedure | applicableTemporaryInsuranceRules
  | section434ClaimInformation | premiumsFeesExpensesTaxesOrCriteria | premiumFixedOrVariable
  | insurerComplaintWebsiteAndPolicySummary | accessToSpecimen
  deriving DecidableEq

def summaryContentCompliant (applicable accuratelyPresented : SummaryItem → Prop)
    (refundFormulaExists formulaMentioned exampleGiven : Prop) : Prop :=
  (∀ item, applicable item → accuratelyPresented item) ∧
    (refundFormulaExists → formulaMentioned ∧ exampleGiven)

def immediateEnrollmentDeliveryCompliant (providedAsSoonAsSubscribedOrEnrolled
    collectedInformationSummary policyCertificateOrTemporaryInsurance : Prop) : Prop :=
  providedAsSoonAsSubscribedOrEnrolled ∧ collectedInformationSummary ∧
    policyCertificateOrTemporaryInsurance

def rescissionNoticeCompliant (distributorDeliversNotice hasScheduleFiveForm : Prop) : Prop :=
  distributorDeliversNotice ∧ hasScheduleFiveForm

def productWebsiteCompliant (summary specimen applicableAvailableEndorsements : Prop) :
    Prop := summary ∧ specimen ∧ applicableAvailableEndorsements

def insurerSupervisionCompliant (monitorsAndSupervisesOffer adoptedAndImplementedProcedures
    supervisesAndTrainsDistributorsAndAssignedNaturalPersons ensuresStatutoryAndRegulatoryCompliance :
    Prop) : Prop :=
  monitorsAndSupervisesOffer ∧ adoptedAndImplementedProcedures ∧
    supervisesAndTrainsDistributorsAndAssignedNaturalPersons ∧
    ensuresStatutoryAndRegulatoryCompliance

def insurerTrainingCompliant (productCoverageEligibilityExclusionsAndLimits legalObligations
    complaintPolicy fairTreatment claimFiling : Prop) : Prop :=
  productCoverageEligibilityExclusionsAndLimits ∧ legalObligations ∧ complaintPolicy ∧
    fairTreatment ∧ claimFiling

def coveredRemunerationCompliant (commensurateWithProductTerm experienceBasedBonusOrProfitShare
    differentRatesForSimilarCoverage : Prop) (daysBeforeRetention : Nat) : Prop :=
  commensurateWithProductTerm ∧ 180 ≤ daysBeforeRetention ∧ ¬ experienceBasedBonusOrProfitShare ∧
    ¬ differentRatesForSimilarCoverage

def replacedRegulationCitation : String := "D-9.2, r. 8"

def transitionalGuideWindow (date : Nat) : Prop := 20190613 ≤ date ∧ date ≤ 20200612

def legacyGuideEligible (originallyFiledUnderSection414 : Prop) (forwardedDate : Nat) :
    Prop := originallyFiledUnderSection414 ∧ forwardedDate < 20190613

def legacyGuideDeliveryEquivalent (deliveryDate : Nat) (eligibleGuide delivered
    applicableDealerNoticeFactSheetDelivered : Prop) : Prop :=
  transitionalGuideWindow deliveryDate ∧ eligibleGuide ∧ delivered ∧
    applicableDealerNoticeFactSheetDelivered

def legacyGuideWebsiteEquivalent (accessDate : Nat) (eligibleGuide availableOnInsurerWebsite :
    Prop) : Prop :=
  transitionalGuideWindow accessDate ∧ eligibleGuide ∧ availableOnInsurerWebsite

end QuebecLaw.FinancialDistribution.DistributorInsuranceOffersAndSupervision
