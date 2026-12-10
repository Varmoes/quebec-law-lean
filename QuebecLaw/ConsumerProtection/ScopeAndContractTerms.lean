namespace QuebecLaw.ConsumerProtection.ScopeAndContractTerms


/-- Section 1. Consumer definition and selected goods and representative definitions modeled below. -/
def consumer
    (naturalPerson merchantAcquiringForBusiness : Prop) : Prop :=
  naturalPerson ∧ ¬ merchantAcquiringForBusiness

/-- Section 2. Ordinary applicability to consumer–merchant goods and services contracts. -/
def ordinaryContractScope
    (goodsOrServicesContract consumerParty merchantInCourseOfBusiness : Prop) : Prop :=
  goodsOrServicesContract ∧ consumerParty ∧ merchantInCourseOfBusiness

/-- Section 2.0.1. Extends legal-person rules to partnerships, trusts and associations with necessary modifications. -/
def legalPersonRuleExtends
    (provisionPertainsToLegalPersons partnershipTrustOrAssociation : Prop) : Prop :=
  provisionPertainsToLegalPersons ∧ partnershipTrustOrAssociation

/-- Section 2.1. Extends enumerated consumer law provisions to dealer/recycler contracts with other merchants. -/
def vehicleMerchantScope
    (dealerOrRecycler contractWithOtherMerchant provisionInEnumeratedSet : Prop) : Prop :=
  dealerOrRecycler ∧ contractWithOtherMerchant ∧ provisionInEnumeratedSet

/-- Section 2.2. Specified rules extend to proposed or concluded inter-merchant ticket resale. -/
def ticketResaleMerchantScope
    (merchantEntersOrProposes ticketResaleWithOtherMerchant provisionInEnumeratedSet : Prop) : Prop :=
  merchantEntersOrProposes ∧ ticketResaleWithOtherMerchant ∧ provisionInEnumeratedSet

/-- Section 3. Cooperative or non-profit status alone cannot avoid application. -/
def entityStatusNotScopeDefence
    (cooperative nonProfitLegalPerson : Prop) : Prop :=
  cooperative ∨ nonProfitLegalPerson

/-- Section 4. Applies the Act to government, departments and agencies. -/
def publicEntitySubject
    (governmentDepartmentOrAgency : Prop) : Prop :=
  governmentDepartmentOrAgency

/-- Section 5. Title-specific insurance and annuity exemption, with premium-financing exception, and enumerated distributor energy sales. -/
def goodsContractsAndTrustTitlesExcluded
    (insuranceOrAnnuity premiumPaymentCredit qualifyingDistributorEnergySale : Prop) : Prop :=
  (insuranceOrAnnuity ∧ ¬ premiumPaymentCredit) ∨ qualifyingDistributorEnergySale

/-- Section 5.1. Limited funeral contract exemption from itinerant merchant division, §86 and trust title. -/
def funeralContractExcludedFromSelectedRules
    (governedByFuneralArrangementsAct itinerantDivisionOrSection86OrTrustTitle : Prop) : Prop :=
  governedByFuneralArrangementsAct ∧ itinerantDivisionOrSection86OrTrustTitle

/-- Section 6. Exemption for listed financial transactions and immovables, preserving §§6.1 and 238.1. -/
def transactionExempt
    (regulatedDerivativesOrSecurities immovableSaleLeaseOrConstruction section61Coverage section238Point1 : Prop) : Prop :=
  (regulatedDerivativesOrSecurities ∨ (immovableSaleLeaseOrConstruction ∧ ¬ section61Coverage)) ∧ ¬ section238Point1

/-- Section 6.1. Selected titles and provisions extend to immovables, excluding leases governed by CCQ arts. 1892–2000. -/
def immovableTransactionsSelectedScope
    (saleLeaseOrConstruction civilCodeResidentialLease listedProvision : Prop) : Prop :=
  saleLeaseOrConstruction ∧ ¬ civilCodeResidentialLease ∧ listedProvision

/-- Section 7. Extends listed protections to a consumer surety to the same extent. -/
def consumerSuretyBenefits
    (consumerSurety coveredBenefitProvision : Prop) : Prop :=
  consumerSurety ∧ coveredBenefitProvision

/-- Section 8. Two independent grounds for requesting nullity or reduced obligations. -/
def consumerMaySeekNullityOrReduction
    (disproportionAmountsToExploitation obligationExcessiveHarshOrUnconscionable : Prop) : Prop :=
  disproportionAmountsToExploitation ∨ obligationExcessiveHarshOrUnconscionable

/-- Section 9. Court considers party condition, contracting circumstances and consumer benefits when determining consent. -/
def consentAssessmentCompliant
    (courtDeterminesConsent considersPartyCondition considersContractingCircumstances considersConsumerBenefits : Prop) : Prop :=
  courtDeterminesConsent → considersPartyCondition ∧ considersContractingCircumstances ∧ considersConsumerBenefits

/-- Section 10. Prohibits exoneration for acts of merchant or representative. -/
def merchantExonerationProhibited
    (stipulationReleasesMerchantForOwnOrRepresentativeAct : Prop) : Prop :=
  stipulationReleasesMerchantForOwnOrRepresentativeAct

/-- Section 11. Prohibits clauses reserving unilateral default or factual determinations. -/
def unilateralDeterminationProhibited
    (reservesUnilateralDeterminationOfDefault reservesUnilateralDeterminationOfFacts : Prop) : Prop :=
  reservesUnilateralDeterminationOfDefault ∨ reservesUnilateralDeterminationOfFacts

/-- Section 11.1. Prohibits compulsory arbitration and court or class action restrictions. Post-dispute agreement modeled separately. -/
def disputeClauseProhibited
    (compelledArbitration courtAccessRestricted groupMembershipDenied : Prop) : Prop :=
  compelledArbitration ∨ courtAccessRestricted ∨ groupMembershipDenied

/-- Section 11.2. Clause prohibition, open-credit carveout and essential-element restriction. Notice periods modeled separately. -/
def unilateralAmendmentClauseProhibited
    (reservesUnilateralAmendment section129OpenCreditAmendment specifiesAmendableElements providesRequiredNotice providesRefusalRight essentialElement indeterminateTermService : Prop) : Prop :=
  reservesUnilateralAmendment ∧ ¬ section129OpenCreditAmendment ∧ (¬ specifiesAmendableElements ∨ ¬ providesRequiredNotice ∨ ¬ providesRefusalRight ∨ (essentialElement ∧ ¬ indeterminateTermService))

/-- Section 11.3. Default ban for fixed term with CCQ exceptions; written notice for indeterminate term modeled separately. -/
def fixedTermSequentialCancellationClauseProhibited
    (unilateralClause fixedTermSequentialService article1604 article2126 andArticle2129 : Prop) : Prop :=
  unilateralClause ∧ fixedTermSequentialService ∧ ¬ (article1604 ∨ (article2126 ∧ andArticle2129))

/-- Section 11.4. Bars partial or full contractual exclusion of CCQ arts. 2125 and 2129. -/
def enterpriseOrServiceResiliationExclusionProhibited
    (excludesAllOrPartOfArticles2125Or2129 : Prop) : Prop :=
  excludesAllOrPartOfArticles2125Or2129

/-- Section 12. No cost claim unless amount precisely indicated in contract. -/
def costClaimBar
    (claimedCost amountPreciselyStated : Prop) : Prop :=
  claimedCost ∧ ¬ amountPreciselyStated

/-- Section 13. Prohibits specified default charges, subject to accrued-interest, credit and automobile contract qualifications. -/
def defaultChargeStipulationProhibited
    (fixedOrPercentageChargeOnDefault accruedInterest creditContract autoSaleOrLongTermLease regulationRestoresProhibition : Prop) : Prop :=
  fixedOrPercentageChargeOnDefault ∧ ¬ accruedInterest ∧ ¬ creditContract ∧ (¬ autoSaleOrLongTermLease ∨ regulationRestoresProhibition)

/-- Section 14. Applies referenced procedures to enumerated clauses whether or not credit is involved. -/
def sections105To110Apply
    (merchantResolutoryClauseOrEquivalent forfeitureOfBenefitOfTermClause : Prop) : Prop :=
  merchantResolutoryClauseOrEquivalent ∨ forfeitureOfBenefitOfTermClause

/-- Section 15. Applies referenced protections to qualifying deferred-title sale. -/
def sections133To149Apply
    (merchantSaleToConsumer titleDeferredUntilPartOrAllPerformance : Prop) : Prop :=
  merchantSaleToConsumer ∧ titleDeferredUntilPartOrAllPerformance

/-- Section 16. Principal duty is stipulated delivery or service; presumption of performance on compliant commencement of sequential contract. -/
def principalPerformancePresumed
    (sequentialContract commencedPerformanceAsContracted : Prop) : Prop :=
  sequentialContract ∧ commencedPerformanceAsContracted

/-- Section 17. Mandatory consumer-favouring interpretation on doubt or ambiguity. -/
def interpretForConsumer
    (doubtOrAmbiguity : Prop) : Prop :=
  doubtOrAmbiguity

/-- Section 18. Clause binds merchant and can be invoked by consumer even if required in another instrument. -/
def importedMandatoryClauseBinds
    (insertedByMerchant requiredInAnotherContractOrDocument : Prop) : Prop :=
  insertedByMerchant ∧ requiredInAnotherContractOrDocument

/-- Section 1. Immovables are goods to the extent required by section 6.1. -/
def goods (movable section61Immovable : Prop) : Prop := movable ∨ section61Immovable

def representative (actsForMerchantOrManufacturer reasonableCauseCreatedByPrincipal : Prop) :
    Prop :=
  actsForMerchantOrManufacturer ∨ reasonableCauseCreatedByPrincipal

/-- Section 11.1. The consumer may agree to arbitrate after a dispute arises. -/
def laterArbitrationPermitted (disputeAfterContract consumerAgreesAfterDispute : Prop) : Prop :=
  disputeAfterContract ∧ consumerAgreesAfterDispute

/-- Section 11.2. The ordinary minimum advance notice period. -/
def advanceAmendmentNoticeTimely (daysBeforeEffectiveDate : Nat) : Prop :=
  30 ≤ daysBeforeEffectiveDate

/-- Section 11.2. For an adverse amendment, notice of refusal may be sent without cost. -/
def amendmentRefusalTimely (consumerBurdenIncreased merchantBurdenReduced : Prop)
    (daysAfterEffectiveDate : Nat) : Prop :=
  (consumerBurdenIncreased ∨ merchantBurdenReduced) ∧ daysAfterEffectiveDate ≤ 30

/-- Section 11.3. Prior written notice for an indeterminate sequential service contract. -/
def indeterminateCancellationNoticeCompliant (indeterminateSequentialService
    consumerNotInDefault writtenNotice : Prop) (daysBeforeCancellation : Nat) : Prop :=
  (indeterminateSequentialService ∧ consumerNotInDefault) →
    writtenNotice ∧ 60 ≤ daysBeforeCancellation

end QuebecLaw.ConsumerProtection.ScopeAndContractTerms
