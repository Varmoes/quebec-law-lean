import Std

namespace QuebecLaw.TaxationAct.Provisions7441To7640

/-- I-3, s. 1063. Models discretionary revocation on application under paragraph a. -/
def revocationOnApplication (verifiedApplicableVersion : Prop)
    (registrationRecognizedOrAuthorized coveredOrganization applied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registrationRecognizedOrAuthorized ∧ coveredOrganization ∧ applied)

/-- I-3, s. 1064. Models prior registered-mail notice and its on-application exception. -/
def registeredMailNoticeRequired (verifiedApplicableVersion : Prop)
    (organizationUnder1063 revocationOnApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (organizationUnder1063 ∧ ¬ revocationOnApplication)

/-- I-3, s. 1065. Models when the Minister may publish the Gazette notice. -/
def mayPublishRevocationNotice (verifiedApplicableVersion : Prop)
    (onApplication contested contestPeriodExpired finalJudgment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (onApplication ∨ (¬ contested ∧ contestPeriodExpired) ∨ (contested ∧ finalJudgment))

/-- I-3, s. 1065.0.1. Models effective date of automatic revocation for a listed qualified donee. -/
def revocationOnListing (verifiedApplicableVersion : Prop)
    (qualifiedDonee listedEntity : Prop) (listingDate revocationDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedDonee ∧ listedEntity ∧ listingDate = revocationDate)

/-- I-3, s. 1065.1. Models Québec recognition of the specified federal revocation or annulment. -/
def federalRevocationOrAnnulmentRecognized (verifiedApplicableVersion : Prop)
    (charity specifiedFederalDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (charity ∧ specifiedFederalDisposition)

/-- I-3, s. 1079.1. Models the two gifting arrangement branches. -/
def giftingArrangementBranch (verifiedApplicableVersion : Prop)
    (reasonableOnRepresentations giftOrContributionOfAcquiredProperty limitedRecourseDebtRelatedToGift : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableOnRepresentations ∧ (giftOrContributionOfAcquiredProperty ∨ limitedRecourseDebtRelatedToGift))

/-- I-3, s. 1079.2. Models the promoter's prescribed identifier application duty. -/
def shelterApplicationRequired (verifiedApplicableVersion : Prop)
    (promoter applicationAlreadyMade : Prop) : Prop :=
  verifiedApplicableVersion ∧ (promoter ∧ ¬ applicationAlreadyMade)

/-- I-3, s. 1079.3. Models statutory prerequisites to issuing a tax shelter identifier. -/
def identifierIssuanceRequired (verifiedApplicableVersion : Prop)
    (applicationReceived prescribedInformationReceived prescribedAmountReceived satisfactoryRecordsUndertaking : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationReceived ∧ prescribedInformationReceived ∧ prescribedAmountReceived ∧ satisfactoryRecordsUndertaking)

/-- I-3, s. 1079.4. Models the identification-number and calendar-year gates on selling or issuing a shelter or accepting consideration. -/
def shelterSaleGate (verifiedApplicableVersion : Prop)
    (numberIssuedBefore designatedCalendarYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (numberIssuedBefore ∧ designatedCalendarYear)

/-- I-3, s. 1079.5. Models the first two disclosure duties on a tax shelter promoter. -/
def promoterNumberDuties (verifiedApplicableVersion : Prop)
    (reasonableEffortsToProvide prominentlyDisplayedOnEarningsStatements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableEffortsToProvide ∧ prominentlyDisplayedOnEarningsStatements)

/-- I-3, s. 1079.6. Models the filing gate and alternative federal number for other claimants. -/
def shelterClaimFilingGate (verifiedApplicableVersion : Prop)
    (residentIndividualAtInvestment prescribedFiling quebecNumber federalNumber : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedFiling ∧ (quebecNumber ∨ (¬ residentIndividualAtInvestment ∧ federalNumber)))

/-- I-3, s. 1079.6.1. Models the deduction, claim and deemed-payment bar arising from unpaid specified penalties or interest. -/
def blockedByUnpaidShelterPenalty (verifiedApplicableVersion : Prop)
    (qualifyingPenaltyOrInterest existsUnpaidBalance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPenaltyOrInterest ∧ existsUnpaidBalance)

/-- I-3, s. 1079.7. Models the information-return trigger and prior filing exception. -/
def shelterInformationReturnRequired (verifiedApplicableVersion : Prop)
    (promoter residentConsiderationOrMandate alreadyFiled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (promoter ∧ residentConsiderationOrMandate ∧ ¬ alreadyFiled)

/-- I-3, s. 1079.7.1. Models the ordinary deadline at the end of February in the following calendar year. -/
def shelterReturnTimely (verifiedApplicableVersion : Prop)
    (filedDay followingFebruaryEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedDay ≤ followingFebruaryEnd)

/-- I-3, s. 1079.7.2. Models the earlier deadline on discontinuance. -/
def discontinuedShelterReturnTimely (verifiedApplicableVersion : Prop)
    (filedDay ordinaryDeadline cessationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedDay ≤ min ordinaryDeadline (cessationDay + 30))

/-- I-3, s. 1079.7.3. Models the deadline for sending each person their portion of the return. -/
def shelterReturnCopyTimely (verifiedApplicableVersion : Prop)
    (copyDay filingDeadline : Nat) : Prop :=
  verifiedApplicableVersion ∧ (copyDay ≤ filingDeadline)

/-- I-3, s. 1079.7.4. Models alternative triggers for a tax shelter promoter penalty. -/
def shelterPenaltyTrigger (verifiedApplicableVersion : Prop)
    (falseApplicationInformation preIdentifierIssueSaleOrConsideration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (falseApplicationInformation ∨ preIdentifierIssueSaleOrConsideration)

/-- I-3, s. 1079.7.4.1. Models the demand noncompliance trigger. -/
def shelterDemandPenaltyTrigger (verifiedApplicableVersion : Prop)
    (returnRequired failureToComplyWithSection39Demand : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnRequired ∧ failureToComplyWithSection39Demand)

/-- I-3, s. 1079.7.5. Models the scope of the modified assessment and recovery rules for a partnership penalty. -/
def partnershipShelterPenaltyProcedure (verifiedApplicableVersion : Prop)
    (partnership penaltyUnder1079_7_4Or4_1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ penaltyUnder1079_7_4Or4_1)

/-- I-3, s. 1079.8. Models when Tax Administration Act sections 38 to 40.1 extend to the tax shelter. -/
def shelterApplicationInspection (verifiedApplicableVersion : Prop)
    (applicationUnder1079_2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationUnder1079_2)

/-- I-3, s. 1079.8.1. Models the two branches of the adviser definition. -/
def adviserDefinition (verifiedApplicableVersion : Prop)
    (personOrPartnership assistsDesignOrImplementation commercializesOrPromotes : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personOrPartnership ∧ (assistsDesignOrImplementation ∨ commercializesOrPromotes))

/-- I-3, s. 1079.8.2. Models attribution of an associated or related party’s adviser contract. -/
def associatedAdviserContractAttribution (verifiedApplicableVersion : Prop)
    (adviserContract enteredByAssociatedCorporationOrRelatedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adviserContract ∧ enteredByAssociatedCorporationOrRelatedPerson)

/-- I-3, s. 1079.8.3. Models deemed membership through an interposed partnership. -/
def indirectPartnershipMember (verifiedApplicableVersion : Prop)
    (memberOfInterposed interposedMemberOfTarget : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberOfInterposed ∧ interposedMemberOfTarget)

/-- I-3, s. 1079.8.4. Models the taxpayer’s A + B formula. -/
def taxpayerTransactionIncomeImpact (verifiedApplicableVersion : Prop)
    (a b incomeImpact : Int) : Prop :=
  verifiedApplicableVersion ∧ (incomeImpact = a + b)

/-- I-3, s. 1079.8.5. Models the alternative thresholds on conditional remuneration transactions. -/
def conditionalRemunerationDisclosureThreshold (verifiedApplicableVersion : Prop)
    (conditionalRemuneration : Prop) (benefit taxpayerImpact partnershipImpact : Nat) : Prop :=
  verifiedApplicableVersion ∧ (conditionalRemuneration ∧ (25000 ≤ benefit ∨ 100000 ≤ taxpayerImpact ∨ 100000 ≤ partnershipImpact))

/-- I-3, s. 1079.8.6. Models the alternative confidential-transaction thresholds. -/
def confidentialDisclosureThreshold (verifiedApplicableVersion : Prop)
    (confidentialTransaction : Prop) (benefit taxpayerImpact partnershipImpact : Nat) : Prop :=
  verifiedApplicableVersion ∧ (confidentialTransaction ∧ (25000 ≤ benefit ∨ 100000 ≤ taxpayerImpact ∨ 100000 ≤ partnershipImpact))

/-- I-3, s. 1079.8.6.1. Models the alternative contractual-protection thresholds. -/
def contractualProtectionDisclosureThreshold (verifiedApplicableVersion : Prop)
    (contractualProtection : Prop) (benefit taxpayerImpact partnershipImpact : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contractualProtection ∧ (25000 ≤ benefit ∨ 100000 ≤ taxpayerImpact ∨ 100000 ≤ partnershipImpact))

/-- I-3, s. 1079.8.6.2. Models the taxpayer filing obligation when the statutory scope conditions are met. -/
def specifiedTransactionDisclosureScope (verifiedApplicableVersion : Prop)
    (specifiedTransaction taxpayerOrPartnershipMember eligibleUnderSecondParagraph : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedTransaction ∧ taxpayerOrPartnershipMember ∧ eligibleUnderSecondParagraph)

/-- I-3, s. 1079.8.6.3. Models combined form and substance resemblance to a published transaction. -/
def adviserTransactionSimilarityGate (verifiedApplicableVersion : Prop)
    (adviserOrPromoter commercializesOrPromotes similarForm similarSubstance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adviserOrPromoter ∧ commercializesOrPromotes ∧ similarForm ∧ similarSubstance)

/-- I-3, s. 1079.8.6.4. Models the 90-day outer deadline and filing method for nominee-contract disclosure. -/
def nomineeContractDisclosureTiming (verifiedApplicableVersion : Prop)
    (contractDate disclosureDay : Nat) (byRegisteredMailSeparateCover prescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disclosureDay ≤ contractDate + 90 ∧ byRegisteredMailSeparateCover ∧ prescribedForm)

/-- I-3, s. 1079.8.7. Models the scope of voluntary transaction disclosure. -/
def voluntaryTransactionDisclosure (verifiedApplicableVersion : Prop)
    (beganInTaxationYearOrFiscalPeriod byTaxpayerOrPartnership timelyAndPrescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beganInTaxationYearOrFiscalPeriod ∧ byTaxpayerOrPartnership ∧ timelyAndPrescribed)

/-- I-3, s. 1079.8.7.1. Models the historic voluntary enterprise disclosure window using YYYYMMDD format and the no-prior-disclosure gate. -/
def enterpriseVoluntaryDisclosureWindow (verifiedApplicableVersion : Prop)
    (eligibleEnterpriseRelatedPerson previouslyDisclosed : Prop) (filingDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleEnterpriseRelatedPerson ∧ ¬ previouslyDisclosed ∧ 20190918 ≤ filingDate ∧ filingDate ≤ 20200421)

/-- I-3, s. 1079.8.8. Models attribution of a partner’s disclosure to other members. -/
def memberDisclosureAttributed (verifiedApplicableVersion : Prop)
    (disclosureByPartner otherMemberOfSamePartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disclosureByPartner ∧ otherMemberOfSamePartnership)

/-- I-3, s. 1079.8.9. Models formal transmission requirements. -/
def transactionInformationReturnForm (verifiedApplicableVersion : Prop)
    (sentToMinister separateCover registeredMail prescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sentToMinister ∧ separateCover ∧ registeredMail ∧ prescribedForm)

/-- I-3, s. 1079.8.10. Models the ordinary on-or-before deadline using the applicable taxpayer or partnership due day. -/
def ordinaryTransactionReturnDeadline (verifiedApplicableVersion : Prop)
    (filingDay returnDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filingDay ≤ returnDueDay)

/-- I-3, s. 1079.8.10.1. Models the later-of deadline for specified transactions. -/
def specifiedTransactionReturnDeadline (verifiedApplicableVersion : Prop)
    (filingDay ministerDeterminedDay publicationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filingDay ≤ max (ministerDeterminedDay + 60) (publicationDay + 120))

/-- I-3, s. 1079.8.10.2. Models the later-of deadline for advisers and promoters. -/
def promotedTransactionReturnDeadline (verifiedApplicableVersion : Prop)
    (filingDay firstPromotionOrCommercialization publicationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filingDay ≤ max (firstPromotionOrCommercialization + 60) (publicationDay + 120))

/-- I-3, s. 1079.8.11. Models compliance deeming after the Minister’s 120-day period to seek additional information. -/
def deemedCompliantTransactionReturn (verifiedApplicableVersion : Prop)
    (qualifyingReturnSent ministerRequestedInformationWithin120Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingReturnSent ∧ ¬ ministerRequestedInformationWithin120Days)

/-- I-3, s. 1079.8.12. Models the condition for the express non-admission rule under Title I of Book XI. -/
def disclosureDoesNotAdmitApplication (verifiedApplicableVersion : Prop)
    (bookDisclosure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bookDisclosure)

/-- I-3, s. 1079.8.13. Models the basic late disclosure penalty and cap. -/
def ordinaryDisclosurePenalty (verifiedApplicableVersion : Prop)
    (daysLate penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < daysLate ∧ penaltyDollars = min 100000 (10000 + 1000 * (daysLate - 1)))

/-- I-3, s. 1079.8.13.1. Models the first-paragraph late disclosure penalty and cap. -/
def specifiedTransactionDisclosurePenalty (verifiedApplicableVersion : Prop)
    (daysLate penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < daysLate ∧ penaltyDollars = min 100000 (10000 + 1000 * (daysLate - 1)))

/-- I-3, s. 1079.8.13.2. Models the first-paragraph promoter or adviser late disclosure penalty and cap. -/
def promoterDisclosurePenalty (verifiedApplicableVersion : Prop)
    (daysLate penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < daysLate ∧ penaltyDollars = min 100000 (10000 + 1000 * (daysLate - 1)))

/-- I-3, s. 1079.8.13.3. Models the nominee-disclosure penalty and cap. -/
def nomineeDisclosurePenalty (verifiedApplicableVersion : Prop)
    (daysLate penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < daysLate ∧ penaltyDollars = min 5000 (1000 + 100 * (daysLate - 1)))

/-- I-3, s. 1079.8.14. Models the legal scope of applying corporate assessment and recovery provisions to penalty-incurring partnerships. -/
def disclosurePenaltyPartnershipProcedure (verifiedApplicableVersion : Prop)
    (partnership listedDisclosurePenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ listedDisclosurePenalty)

/-- I-3, s. 1079.8.15. Models threshold conditions for reopening despite expiration under s. 1010. -/
def transactionReassessmentInitialGate (verifiedApplicableVersion : Prop)
    (qualifyingTaxpayer taxConsequencesFromCoveredTransaction requiredReturnLate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingTaxpayer ∧ taxConsequencesFromCoveredTransaction ∧ requiredReturnLate)

/-- I-3, s. 1079.8.15.1. Models threshold conditions for the special nominee reassessment power. -/
def nomineeReassessmentInitialGate (verifiedApplicableVersion : Prop)
    (partyOrMemberInPartyPartnership taxConsequencesFromTransaction requiredNomineeReturnMissing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyOrMemberInPartyPartnership ∧ taxConsequencesFromTransaction ∧ requiredNomineeReturnMissing)

/-- I-3, s. 1079.8.15.2. Models the extended meaning of transaction in the uncertain-treatment Title. -/
def uncertainTreatmentArrangementIncluded (verifiedApplicableVersion : Prop)
    (arrangement event : Prop) : Prop :=
  verifiedApplicableVersion ∧ (arrangement ∨ event)

/-- I-3, s. 1079.8.15.3. Models the corporation’s filing scope and due date. -/
def uncertainTaxTreatmentReturnDue (verifiedApplicableVersion : Prop)
    (liableUnderPart federalInformationReturnRequired : Prop) (filingDay filingDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (liableUnderPart ∧ federalInformationReturnRequired ∧ filingDay ≤ filingDueDay)

/-- I-3, s. 1079.8.15.4. Models the trigger for non-admission treatment of the uncertain tax return. -/
def uncertainReturnNonAdmission (verifiedApplicableVersion : Prop)
    (filedUnder1079_8_15_3 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedUnder1079_8_15_3)

/-- I-3, s. 1079.8.15.5. Models the penalty beginning on day two and capped at $5,000. -/
def uncertainTreatmentPenalty (verifiedApplicableVersion : Prop)
    (omissionDays penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (penaltyDollars = min 5000 (100 * (omissionDays - 1)))

/-- I-3, s. 1079.8.15.6. Models the statutory due diligence defence against the omission penalty. -/
def uncertainTreatmentDueDiligenceDefence (verifiedApplicableVersion : Prop)
    (returnRequired reasonablyPrudentCareDiligenceSkill : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnRequired ∧ reasonablyPrudentCareDiligenceSkill)

/-- I-3, s. 1079.8.15.7. Models the trigger for modified application of Tax Administration Act ss. 38–40.1. -/
def uncertainReturnInvestigationPowersApply (verifiedApplicableVersion : Prop)
    (requiredToFileUnder1079_8_15_3 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToFileUnder1079_8_15_3)

/-- I-3, s. 1079.8.15.8. Models the foreign funds or incorporeal property branch subject to exclusions. -/
def foreignFundsBranch (verifiedApplicableVersion : Prop)
    (fundsOrIncorporealProperty situatedDepositedOrHeldOutsideCanada statutoryExclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundsOrIncorporealProperty ∧ situatedDepositedOrHeldOutsideCanada ∧ ¬ statutoryExclusion)

/-- I-3, s. 1079.8.15.9. Models the periods and membership conditions for attribution through an interposed partnership. -/
def foreignPropertyIndirectMemberGate (verifiedApplicableVersion : Prop)
    (personAtInterposedEnd interposedAtGivenEnd : Prop) (interposedFirst interposedLast givenLast : Nat) : Prop :=
  verifiedApplicableVersion ∧ (personAtInterposedEnd ∧ interposedAtGivenEnd ∧ interposedFirst ≤ givenLast ∧ givenLast ≤ interposedLast)

/-- I-3, s. 1079.8.15.10. Models the strictly greater-than $100,000 cost threshold for a designated Québec entity resident in Canada. -/
def foreignPropertyThreshold (verifiedApplicableVersion : Prop)
    (designatedQuebecEntity canadianResidence : Prop) (aggregateCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (designatedQuebecEntity ∧ canadianResidence ∧ 100000 < aggregateCost)

/-- I-3, s. 1079.8.15.11. Models the fault and filing prerequisites of the penalty. -/
def foreignReturnFailurePenaltyGate (verifiedApplicableVersion : Prop)
    (returnRequired failedFormOrTime knowingly grossNegligence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnRequired ∧ failedFormOrTime ∧ (knowingly ∨ grossNegligence))

/-- I-3, s. 1079.8.15.12. Models the additional penalty threshold for failures continuing beyond 24 months. -/
def continuedForeignReturnFailurePenaltyGate (verifiedApplicableVersion : Prop)
    (priorSection1079_8_15_11Penalty qualifyingFailureContinues : Prop) (months : Nat) : Prop :=
  verifiedApplicableVersion ∧ (priorSection1079_8_15_11Penalty ∧ qualifyingFailureContinues ∧ 24 < months)

/-- I-3, s. 1079.8.15.13. Models the false statement or omission and statutory fault branches. -/
def foreignReturnFalseStatementFault (verifiedApplicableVersion : Prop)
    (requiredReturn falseStatementOrOmission participatesOrAcquiesces knowingly grossNegligence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredReturn ∧ falseStatementOrOmission ∧ participatesOrAcquiesces ∧ (knowingly ∨ grossNegligence))

/-- I-3, s. 1079.8.15.14. Models attribution of the member’s act or omission to the partnership. -/
def memberActAttributedToPartnership (verifiedApplicableVersion : Prop)
    (partnershipReturnRequired memberActOrOmissionConcernsReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnershipReturnRequired ∧ memberActOrOmissionConcernsReturn)

/-- I-3, s. 1079.8.15.15. Models the corporation-style application of listed assessment and recovery provisions to partnership penalties. -/
def foreignReturnPartnershipPenaltyProcedure (verifiedApplicableVersion : Prop)
    (partnership qualifyingPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ qualifyingPenalty)

/-- I-3, s. 1079.8.16. Models the construction-contract definition. -/
def constructionContractDefinition (verifiedApplicableVersion : Prop)
    (performedInQuebec constructionWork buildingActLicenceRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (performedInQuebec ∧ constructionWork ∧ buildingActLicenceRequired)

/-- I-3, s. 1079.8.17. Models the bid-to-seven-days-after-start window. -/
def constructionCertificatePeriod (verifiedApplicableVersion : Prop)
    (bidDay workStartDay checkedDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (bidDay ≤ checkedDay ∧ checkedDay ≤ workStartDay + 7)

/-- I-3, s. 1079.8.18. Models the certificate copy acquisition window. -/
def constructionContractorCertificateWindow (verifiedApplicableVersion : Prop)
    (bidDay workStartDay obtainedDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (bidDay ≤ obtainedDay ∧ obtainedDay ≤ workStartDay + 7)

/-- I-3, s. 1079.8.19. Models tax filing and payment prerequisites to certification. -/
def constructionCertificateIssuanceGate (verifiedApplicableVersion : Prop)
    (filedRequiredReturnsAndReports noOverdueAmountOrQualifyingArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedRequiredReturnsAndReports ∧ noOverdueAmountOrQualifyingArrangement)

/-- I-3, s. 1079.8.20. Models the $2,500 penalty branch when contract cost cannot be established. -/
def subcontractorUnknownCostPenalty (verifiedApplicableVersion : Prop)
    (qualificationFailure priceUndeterminable : Prop) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualificationFailure ∧ priceUndeterminable ∧ penaltyDollars = 2500)

/-- I-3, s. 1079.8.21. Models the unknown-cost penalty branch for failure to obtain or validate a certificate. -/
def contractorUnknownCostPenalty (verifiedApplicableVersion : Prop)
    (copyOrValidityFailure priceUndeterminable : Prop) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (copyOrValidityFailure ∧ priceUndeterminable ∧ penaltyDollars = 2500)

/-- I-3, s. 1079.8.22. Models the contractor’s percentage penalty with statutory floor and cap for integral dollar percentage amounts. -/
def authenticityFailurePenalty (verifiedApplicableVersion : Prop)
    (authenticityFailure : Prop) (cost penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authenticityFailure ∧ 200 * penaltyDollars = max 50000 (min 250000 cost))

/-- I-3, s. 1079.8.23. Models the notice prerequisite for the specified construction penalties. -/
def constructionPenaltyNoticeGate (verifiedApplicableVersion : Prop)
    (ministerialNoticeByRegisteredMail concernsTitleFailure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerialNoticeByRegisteredMail ∧ concernsTitleFailure)

/-- I-3, s. 1079.8.24. Models penalty doubling following a qualifying repeat failure. -/
def constructionRepeatFailureDoublesPenalty (verifiedApplicableVersion : Prop)
    (failureInThreeYearsAfterNotice : Prop) (otherwisePenalty repeatPenalty : Nat) : Prop :=
  verifiedApplicableVersion ∧ (failureInThreeYearsAfterNotice ∧ repeatPenalty = 2 * otherwisePenalty)

/-- I-3, s. 1079.8.34.1. Models the two decree gateways to maintenance work. -/
def maintenanceWorkDefinition (verifiedApplicableVersion : Prop)
    (montrealDecreeApplies quebecDecreeApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (montrealDecreeApplies ∨ quebecDecreeApplies)

/-- I-3, s. 1079.8.34.2. Models alternative triggers for maintaining a valid certificate during work. -/
def maintenanceCertificateContractGate (verifiedApplicableVersion : Prop)
    (contractAfter2020 indeterminateTerm previousContractQualifiesByIndeterminateTerm : Prop) (currentAndCalendarYearTotal priorCalendarYearTotal : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contractAfter2020 ∧ (indeterminateTerm ∨ previousContractQualifiesByIndeterminateTerm ∨ 10000 ≤ currentAndCalendarYearTotal ∨ 10000 ≤ priorCalendarYearTotal))

/-- I-3, s. 1079.8.34.3. Models initial and replacement certificate deadlines. -/
def maintenanceCertificateCopyDeadline (verifiedApplicableVersion : Prop)
    (firstCertificate : Bool) (copyDay workStartDay previousValidityEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (copyDay ≤ (if firstCertificate then workStartDay else previousValidityEnd + 1))

/-- I-3, s. 1079.8.34.4. Models the ordinary issuance conditions and added prerequisite for an employer partnership. -/
def maintenanceCertificateIssuanceGate (verifiedApplicableVersion : Prop)
    (allRequiredFilings noOverdueAmountOrQualifyingArrangement registeredEmployerPartnership memberEmployerObligationsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allRequiredFilings ∧ noOverdueAmountOrQualifyingArrangement ∧ (registeredEmployerPartnership → memberEmployerObligationsMet))

/-- I-3, s. 1079.8.34.5. Models the subcontractor’s quarterly percentage formula, floor and cap when integral in dollars. -/
def maintenanceSubcontractorQuarterPenalty (verifiedApplicableVersion : Prop)
    (noncomplianceDays taxExclusiveQuarterBill penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < noncomplianceDays ∧ 500 * penaltyDollars = max 87500 (min 475000 (taxExclusiveQuarterBill * noncomplianceDays)))

/-- I-3, s. 1079.8.34.6. Models the $350 minimum quarterly business penalty. -/
def maintenanceBusinessQuarterFloor (verifiedApplicableVersion : Prop)
    (quarterlyFailure : Prop) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (quarterlyFailure ∧ 350 ≤ penaltyDollars)

/-- I-3, s. 1079.8.34.7. Models penalty doubling following a qualifying repeat failure. -/
def maintenanceRepeatFailureDoublesPenalty (verifiedApplicableVersion : Prop)
    (failureInThreeYearsAfterNotice : Prop) (otherwisePenalty repeatPenalty : Nat) : Prop :=
  verifiedApplicableVersion ∧ (failureInThreeYearsAfterNotice ∧ repeatPenalty = 2 * otherwisePenalty)

/-- I-3, s. 1079.8.35. Models the two ordinary fine ranges for a certificate offence. -/
def firstCertificateOffenceFine (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 5000 else 15000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 30000 else 100000))

/-- I-3, s. 1079.8.36. Models the specified administrative penalty bar with its prior-imposition exception. -/
def penaltyBarAfterConviction (verifiedApplicableVersion : Prop)
    (certificateOffenceConviction penaltyAlreadyImposedWhenProceedingsBegan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateOffenceConviction ∧ ¬ penaltyAlreadyImposedWhenProceedingsBegan)

/-- I-3, s. 1079.8.37. Models the outer eight-year penal prescription window for the certificate offence. -/
def certificateProceedingsWithinEightYears (verifiedApplicableVersion : Prop)
    (offenceDay proceedingDay eightYearAnniversary : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceDay ≤ proceedingDay ∧ proceedingDay ≤ eightYearAnniversary)

/-- I-3, s. 1079.8.38. Models the scope of modified application of Tax Administration Act ss. 38 and 39.2. -/
def certificateBookAuditProvisionsApply (verifiedApplicableVersion : Prop)
    (matterUnderCertificateBook : Prop) : Prop :=
  verifiedApplicableVersion ∧ (matterUnderCertificateBook)

/-- I-3, s. 1079.8.39. Models the trigger for modified corporate penalty procedure. -/
def certificatePenaltyEntityProcedure (verifiedApplicableVersion : Prop)
    (partnershipOrConsortium listedCertificatePenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnershipOrConsortium ∧ listedCertificatePenalty)

/-- I-3, s. 1079.8.40. Models the condition excluding application of Tax Administration Act ss. 12.0.2 and 12.0.3 to the resulting amount. -/
def specifiedCollectionRulesDisapplied (verifiedApplicableVersion : Prop)
    (assessmentDueToThisBook : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assessmentDueToThisBook)

/-- I-3, s. 1079.8.41. Models when the employee’s affidavit supplies rebuttable proof concerning certification or authenticity. -/
def certificateAffidavitRebuttableProof (verifiedApplicableVersion : Prop)
    (employeeEntrustedWithRegisters analyzedRegisters unableToDetermineCertificateOrAuthenticity contraryProof : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeEntrustedWithRegisters ∧ analyzedRegisters ∧ unableToDetermineCertificateOrAuthenticity ∧ ¬ contraryProof)

/-- I-3, s. 1079.8.42. Models dispensing with proof of the employee’s signature and status on a qualifying affidavit. -/
def affidavitSignatureStatusProofDispensed (verifiedApplicableVersion : Prop)
    (qualifyingAffidavitUnder1079_8_41 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAffidavitUnder1079_8_41)

/-- I-3, s. 1079.8.43. Models the statutory denial purpose directed at avoidance transactions associated with misuse or abuse. -/
def antiAvoidanceStatedDenialPurpose (verifiedApplicableVersion : Prop)
    (avoidanceTransaction misuseOrAbuse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (avoidanceTransaction ∧ misuseOrAbuse)

/-- I-3, s. 1079.9. Models the promoter definition’s activity, consideration and importance criteria. -/
def antiAvoidancePromoter (verifiedApplicableVersion : Prop)
    (commercializationPromotionOrSupport considerationReceivedOrReceivableByCoveredParty significantRole : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commercializationPromotionOrSupport ∧ considerationReceivedOrReceivableByCoveredParty ∧ significantRole)

/-- I-3, s. 1079.9.1. Models whether corporate deeming applies for the specified relationship tests. -/
def promoterRelationshipDeemedCorporation (verifiedApplicableVersion : Prop)
    (partnership relationshipDeterminationForPromoterOrPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ relationshipDeterminationForPromoterOrPenalty)

/-- I-3, s. 1079.10. Models the purpose and reasonableness criteria for a tax benefit adjustment. -/
def avoidanceAdjustmentPurpose (verifiedApplicableVersion : Prop)
    (avoidanceTransaction reasonableConsequences denyOtherwiseArisingTaxBenefit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (avoidanceTransaction ∧ reasonableConsequences ∧ denyOtherwiseArisingTaxBenefit)

/-- I-3, s. 1079.11. Models the tax-benefit and main-purpose limbs of the definition. -/
def avoidanceTransactionPurposeGate (verifiedApplicableVersion : Prop)
    (otherwiseBenefitFromTransaction otherwiseBenefitFromContainingSeries reasonableMainListedPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((otherwiseBenefitFromTransaction ∨ otherwiseBenefitFromContainingSeries) ∧ reasonableMainListedPurpose)

/-- I-3, s. 1079.12. Models the misuse branch of the limitation on the general anti-avoidance rule. -/
def misuseBranch (verifiedApplicableVersion : Prop)
    (reasonableFinding misuseOfStatutorilyListedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableFinding ∧ misuseOfStatutorilyListedProvisions)

/-- I-3, s. 1079.13. Models the power to allow or disallow relevant deduction, exemption or exclusion amounts. -/
def adjustmentMayAllowOrDisallowDeduction (verifiedApplicableVersion : Prop)
    (reasonableAntiAvoidanceDetermination deductionExemptionOrExclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableAntiAvoidanceDetermination ∧ deductionExemptionOrExclusion)

/-- I-3, s. 1079.13.1. Models the 50% penalty with statutory exceptions supplied. -/
def avoidancePenaltyAmount (verifiedApplicableVersion : Prop)
    (benefitDenied : Int) (deniedUnder1079_10 exceptionApplies : Prop) (penalty : Int) : Prop :=
  verifiedApplicableVersion ∧ (deniedUnder1079_10 ∧ ¬ exceptionApplies ∧ 2 * penalty = benefitDenied)

/-- I-3, s. 1079.13.2. Models the direct-transaction branch of the 100% promoter penalty. -/
def promoterDirectBenefitDenialPenalty (verifiedApplicableVersion : Prop)
    (benefitDeniedUnder1079_10 particularPersonCarriedOut qualifiedPromoter : Prop) (totalConsideration penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (benefitDeniedUnder1079_10 ∧ particularPersonCarriedOut ∧ qualifiedPromoter ∧ penaltyDollars = totalConsideration)

/-- I-3, s. 1079.13.3. Models the membership and overlapping fiscal period prerequisites. -/
def promoterPenaltyInterposedMemberGate (verifiedApplicableVersion : Prop)
    (personMemberAtInterposedPeriodEnd interposedMemberAtOtherPeriodEnd : Prop) (interposedStart interposedEnd otherEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (personMemberAtInterposedPeriodEnd ∧ interposedMemberAtOtherPeriodEnd ∧ interposedStart ≤ otherEnd ∧ otherEnd ≤ interposedEnd)

/-- I-3, s. 1079.13.4. Models modified corporate procedure for partnerships with the promoter penalty. -/
def promoterPartnershipPenaltyProcedure (verifiedApplicableVersion : Prop)
    (partnership penaltyUnder1079_13_2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ penaltyUnder1079_13_2)

/-- I-3, s. 1079.14. Models the 180-day request window following a qualifying notice sent to another person. -/
def avoidanceRequestTimely (verifiedApplicableVersion : Prop)
    (qualifyingNoticeToAnotherPerson : Prop) (noticeDay requestDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingNoticeToAnotherPerson ∧ noticeDay ≤ requestDay ∧ requestDay ≤ noticeDay + 180)

/-- I-3, s. 1079.15. Models the permitted routes for determining tax consequences under this title. -/
def avoidanceNoticeGate (verifiedApplicableVersion : Prop)
    (assessmentNotice determinationNoticeUnder1006_1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assessmentNotice ∨ determinationNoticeUnder1006_1)

/-- I-3, s. 1079.15.1. Models the threshold for extended assessment where transaction disclosure was not made. -/
def antiAvoidanceReassessmentInitialGate (verifiedApplicableVersion : Prop)
    (appliesUnder1079_10 noCompliantTransactionReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesUnder1079_10 ∧ noCompliantTransactionReturn)

/-- I-3, s. 1079.15.1.1. Models conditions of the special enterprise-filing reassessment branch. -/
def voluntaryEnterpriseFilingReassessmentGate (verifiedApplicableVersion : Prop)
    (appliesUnder1079_10 mandatoryReturnNotRequired noOrdinaryVoluntaryReturn filedEnterpriseVoluntaryReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesUnder1079_10 ∧ mandatoryReturnNotRequired ∧ noOrdinaryVoluntaryReturn ∧ filedEnterpriseVoluntaryReturn)

/-- I-3, s. 1079.15.2. Models when a formal demand affects the assessment time limit. -/
def antiAvoidanceDemandAffectsLimit (verifiedApplicableVersion : Prop)
    (appliesUnder1079_10 eligibleFormalDemandForYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesUnder1079_10 ∧ eligibleFormalDemandForYear)

/-- I-3, s. 1079.16. Models the transaction-relationship limitation applicable to the resulting assessment. -/
def assessmentUponAvoidanceRequest (verifiedApplicableVersion : Prop)
    (requestUnder1079_14 assessReasonablyRelatedToTransaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestUnder1079_14 ∧ assessReasonablyRelatedToTransaction)

/-- I-3, s. 1082.0.1. Models when s. 1079.9.1 applies to relatedness or association. -/
def shamRelatedPartyRulesApply (verifiedApplicableVersion : Prop)
    (relationshipDeterminationUnderShamTitle : Prop) : Prop :=
  verifiedApplicableVersion ∧ (relationshipDeterminationUnderShamTitle)

/-- I-3, s. 1082.0.2. Models the taxpayer sham penalty trigger and $25,000 floor. -/
def shamTaxpayerPenaltyFloor (verifiedApplicableVersion : Prop)
    (taxConsequencesFromSham assessedOrReassessed : Prop) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxConsequencesFromSham ∧ assessedOrReassessed ∧ 25000 ≤ penaltyDollars)

/-- I-3, s. 1082.0.3. Models the direct branch applying 100% to relevant consideration. -/
def shamDirectPromoterOrAdviserPenalty (verifiedApplicableVersion : Prop)
    (taxConsequencesFromSham assessedOrReassessed transactionByParticularPerson qualifiedPromoterOrAdviser : Prop) (totalConsideration penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxConsequencesFromSham ∧ assessedOrReassessed ∧ transactionByParticularPerson ∧ qualifiedPromoterOrAdviser ∧ penaltyDollars = totalConsideration)

/-- I-3, s. 1082.0.4. Models threshold requirements for reassessment after the ordinary limit. -/
def shamExtendedAssessmentGate (verifiedApplicableVersion : Prop)
    (personDescribedInSecondParagraph shamTaxConsequences : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personDescribedInSecondParagraph ∧ shamTaxConsequences)

/-- I-3, s. 1082.0.5. Models the formal-demand gate affecting the assessment period for sham transactions. -/
def shamDemandAffectsLimit (verifiedApplicableVersion : Prop)
    (shamTaxConsequences eligibleFormalDemandForYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shamTaxConsequences ∧ eligibleFormalDemandForYear)

/-- I-3, s. 1082.1. Models the threshold for including a conferred benefit. -/
def benefitIncomeInclusionGate (verifiedApplicableVersion : Prop)
    (benefitConferred notAlreadyIncluded includibleIfPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitConferred ∧ notAlreadyIncluded ∧ includibleIfPayment)

/-- I-3, s. 1082.2. Models when a party is deemed to have conferred no benefit on the other party. -/
def ordinaryArmsLengthTransactionDeeming (verifiedApplicableVersion : Prop)
    (armLength bonaFide separateTransaction noExistingOrFutureObligationPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (armLength ∧ bonaFide ∧ separateTransaction ∧ noExistingOrFutureObligationPayment)

/-- I-3, s. 1082.3. Models the inclusion of arrangements and events as transactions. -/
def transferPricingArrangementIncluded (verifiedApplicableVersion : Prop)
    (arrangement event : Prop) : Prop :=
  verifiedApplicableVersion ∧ (arrangement ∨ event)

/-- I-3, s. 1082.4. Models the non-arm’s-length terms branch triggering the adjustment rule. -/
def transferPricingNonArmLengthTermsBranch (verifiedApplicableVersion : Prop)
    (coveredNonResidentParticipant termsDifferFromArmLength : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredNonResidentParticipant ∧ termsDifferFromArmLength)

/-- I-3, s. 1082.4.1. Models the ordering of initial amounts, adjustment and subsequent application. -/
def transferPricingStepOrder (verifiedApplicableVersion : Prop)
    (initialOrder adjustmentOrder applicationOrder : Nat) : Prop :=
  verifiedApplicableVersion ∧ (initialOrder < adjustmentOrder ∧ adjustmentOrder < applicationOrder)

/-- I-3, s. 1082.9. Models deemed membership in the other partnership for the transfer-pricing Title. -/
def transferPricingIndirectMember (verifiedApplicableVersion : Prop)
    (personMemberOfInterposed interposedMemberOfOtherPartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personMemberOfInterposed ∧ interposedMemberOfOtherPartnership)

/-- I-3, s. 1082.10. Models the foreign affiliate debt gate for excluding an interest adjustment. -/
def foreignAffiliateInterestException (verifiedApplicableVersion : Prop)
    (canadianCorporateCreditor controlledAffiliateThroughoutDebtPeriod debtUnder127_13_aOr_b : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianCorporateCreditor ∧ controlledAffiliateThroughoutDebtPeriod ∧ debtUnder127_13_aOr_b)

/-- I-3, s. 1082.10.1. Models the exclusion of the guarantee consideration from s. 1082.4 when all conditions are met. -/
def foreignAffiliateGuaranteeExceptionScope (verifiedApplicableVersion : Prop)
    (canadianCorporateParent qualifiedGuarantee statutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianCorporateParent ∧ qualifiedGuarantee ∧ statutoryConditionsMet)

/-- I-3, s. 1082.13. Models the approval criterion for another transfer-pricing adjustment. -/
def ministerialOpinionForOtherAdjustment (verifiedApplicableVersion : Prop)
    (otherThanIncreasesToStatutoryAdjustments ministerFindsAppropriate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherThanIncreasesToStatutoryAdjustments ∧ ministerFindsAppropriate)

/-- I-3, s. 1086. Models the Government’s power to make regulations prescribing proof of facts pertinent to assessment. -/
def regulationMayPrescribeAssessmentProof (verifiedApplicableVersion : Prop)
    (subjectMatterAssessmentFactProof : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subjectMatterAssessmentFactProof)

/-- I-3, s. 1086.9. Models use of the Part I taxation year with the s. 779 modification. -/
def advanceTaxationYearDefinition0 (verifiedApplicableVersion : Prop)
    (yearUnderPartOneWithout779 taxationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYear = yearUnderPartOneWithout779)

/-- I-3, s. 1086.10. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax0 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.11. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment0 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange0 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (otherwiseProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ otherwiseProvided)

/-- I-3, s. 1086.12.1. Models Québec residence and the 183-day confinement limit for eligible spouses. -/
def advanceCreditSpouseAdditionalTests (verifiedApplicableVersion : Prop)
    (statutoryEligibleSpouse residentQuebecAtRelevantTime : Prop) (confinementDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (statutoryEligibleSpouse ∧ residentQuebecAtRelevantTime ∧ confinementDays ≤ 183)

/-- I-3, s. 1086.12.2. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax1 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.12.3. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment1 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12.4. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange1 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (inconsistent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ inconsistent)

/-- I-3, s. 1086.12.5. Models use of the Part I taxation year with the s. 779 modification. -/
def advanceTaxationYearDefinition1 (verifiedApplicableVersion : Prop)
    (yearUnderPartOneWithout779 taxationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYear = yearUnderPartOneWithout779)

/-- I-3, s. 1086.12.6. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax2 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.12.7. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment2 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12.8. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange2 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (inconsistent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ inconsistent)

/-- I-3, s. 1086.12.9. Models use of the Part I taxation year with the s. 779 modification. -/
def advanceTaxationYearDefinition2 (verifiedApplicableVersion : Prop)
    (yearUnderPartOneWithout779 taxationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYear = yearUnderPartOneWithout779)

/-- I-3, s. 1086.12.10. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax3 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.12.11. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment3 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12.12. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange3 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (otherwiseProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ otherwiseProvided)

/-- I-3, s. 1086.12.13. Models use of the Part I taxation year with the s. 779 modification. -/
def advanceTaxationYearDefinition3 (verifiedApplicableVersion : Prop)
    (yearUnderPartOneWithout779 taxationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYear = yearUnderPartOneWithout779)

/-- I-3, s. 1086.12.14. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax4 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.12.15. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment4 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12.16. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange4 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (otherwiseProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ otherwiseProvided)

/-- I-3, s. 1086.12.17. Models use of the Part I taxation year with the s. 779 modification. -/
def advanceTaxationYearDefinition4 (verifiedApplicableVersion : Prop)
    (yearUnderPartOneWithout779 taxationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxationYear = yearUnderPartOneWithout779)

/-- I-3, s. 1086.12.18. Models the sum of qualifying advances as tax under this Part. -/
def advancePaymentTax5 (verifiedApplicableVersion : Prop)
    (advancesUnderCitedSections : List Nat) (tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tax = advancesUnderCitedSections.sum)

/-- I-3, s. 1086.12.19. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment5 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.12.20. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange5 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (otherwiseProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ otherwiseProvided)

/-- I-3, s. 1086.13. Models when the incorporated replacement-share definitions apply. -/
def replacementShareDefinitionsApply (verifiedApplicableVersion : Prop)
    (contextRequiresDifferentMeaning : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ contextRequiresDifferentMeaning)

/-- I-3, s. 1086.14. Models the replacement-share shortfall gate including the s. 1086.18 exception. -/
def ordinaryReplacementShareShortfall (verifiedApplicableVersion : Prop)
    (participationYear exemptUnder1086_18 : Prop) (timelyPurchases required : Nat) : Prop :=
  verifiedApplicableVersion ∧ (participationYear ∧ ¬ exemptUnder1086_18 ∧ timelyPurchases < required)

/-- I-3, s. 1086.15. Models the 15% replacement-share charge with statutory variables for determinate integral tax amounts and a positive denominator. -/
def replacementShareTaxCalculation (verifiedApplicableVersion : Prop)
    (a b c d tax : Int) : Prop :=
  verifiedApplicableVersion ∧ (c < 15 ∧ 100 * tax * (15 - c) = 15 * (a - b - d * (15 - c)))

/-- I-3, s. 1086.15.1. Models the inclusive 2023–2026 completion-year range using YYYYMMDD format. -/
def replacementShareTransitionalCompletionDate (verifiedApplicableVersion : Prop)
    (completionDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (20221231 < completionDate ∧ completionDate < 20270101)

/-- I-3, s. 1086.15.2. Models the six statutory taxation-year cases as completion years 2023–2026 followed by one of the next three years. -/
def replacementShareCompletionYearPairs (verifiedApplicableVersion : Prop)
    (year completionYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2023 ≤ completionYear ∧ completionYear ≤ 2026 ∧ completionYear < year ∧ year ≤ completionYear + 3)

/-- I-3, s. 1086.16. Models the acquisition shortfall where Canadian residence ceases. -/
def residenceCessationShareShortfall (verifiedApplicableVersion : Prop)
    (ceasedCanadianResidence exemptUnder1086_18 : Prop) (residentPeriodPurchases required : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ceasedCanadianResidence ∧ ¬ exemptUnder1086_18 ∧ residentPeriodPurchases < required)

/-- I-3, s. 1086.17. Models the share-acquisition shortfall trigger on death. -/
def deathShareShortfall (verifiedApplicableVersion : Prop)
    (died exceptionUnder776_1_5_0_5 exemptUnder1086_18 : Prop) (sharePurchases required : Nat) : Prop :=
  verifiedApplicableVersion ∧ (died ∧ ¬ exceptionUnder776_1_5_0_5 ∧ ¬ exemptUnder1086_18 ∧ sharePurchases < required)

/-- I-3, s. 1086.17.1. Models when the special split calculation for qualifying original shares applies. -/
def replacementShareSpecialRateGate (verifiedApplicableVersion : Prop)
    (notAcquired connectedToOriginalShareUnder776_1_1_b acquiredOriginalInSpecifiedPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notAcquired ∧ connectedToOriginalShareUnder776_1_1_b ∧ acquiredOriginalInSpecifiedPeriod)

/-- I-3, s. 1086.18. Models the exemption condition for an available redemption request by day 60. -/
def replacementShareRedemptionException (verifiedApplicableVersion : Prop)
    (yearInSecondParagraph canRequestRedemptionOutsideExcludedDivision : Prop) (yearEnd requestRightDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ yearInSecondParagraph ∧ canRequestRedemptionOutsideExcludedDivision ∧ requestRightDay ≤ yearEnd + 60)

/-- I-3, s. 1086.18.1. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment6 (verifiedApplicableVersion : Prop)
    (paymentDay balanceDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentDay ≤ balanceDueDay)

/-- I-3, s. 1086.18.2. Models incorporation of the integer-numbered sections in the initial 1000–1014 range subject to the Part qualification. -/
def advanceProcedureFirstRange6 (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) (inconsistent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1000 ≤ sectionNumber ∧ sectionNumber ≤ 1014 ∧ ¬ inconsistent)

end QuebecLaw.TaxationAct.Provisions7441To7640
