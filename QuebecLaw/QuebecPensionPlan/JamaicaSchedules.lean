namespace QuebecLaw.QuebecPensionPlan.JamaicaSchedules

inductive Party where
  | quebec | jamaica
  deriving DecidableEq

/-- Verify that the archived agreement or arrangement applies to the facts. -/
structure Applicability where
  verifiedTreatyApplicability : Prop

/-- R-9, r. 25, Schedule 1, art. 1. Defines covered nationality. -/
def nationalDefinition (law : Applicability)
    (canadianCitizen residentInQuebec jamaicanCitizen : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((canadianCitizen ∧ residentInQuebec) ∨ jamaicanCitizen)

/-- R-9, r. 25, Schedule 1, art. 2. Identifies covered Québec legislation and Jamaican benefits. -/
def ordinaryMaterialScope (law : Applicability)
    (quebecPlan jamaicanInsurance specifiedJamaicanBenefit : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (quebecPlan ∨ (jamaicanInsurance ∧ specifiedJamaicanBenefit))

/-- R-9, r. 25, Schedule 1, art. 3. Models the five ordinary coverage classes. -/
def personalScope (law : Applicability)
    (national refugee stateless subjectToPartyLegislation rightsAcquired : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (national ∨ refugee ∨ stateless ∨ subjectToPartyLegislation ∨ rightsAcquired)

/-- R-9, r. 25, Schedule 1, art. 4. Equal treatment unless agreement provides otherwise. -/
def equalTreatment (law : Applicability)
    (coveredPerson treatyException treatedLikeNational : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((coveredPerson ∧ ¬ treatyException) → treatedLikeNational)

/-- R-9, r. 25, Schedule 1, art. 5. Bars reduction solely for presence in the other territory. -/
def protectedExport (law : Applicability)
    (acquiredBenefit inOtherTerritory exceptionApplies reducedSolelyForResidence : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((acquiredBenefit ∧ inOtherTerritory ∧ ¬ exceptionApplies) → ¬ reducedSolelyForResidence)

/-- R-9, r. 25, Schedule 1, art. 6. Applies employment-territory law by default. -/
def territorialEmploymentRule (law : Applicability)
    (exceptionApplies : Prop)
    (workParty applicableParty : Party) : Prop :=
  law.verifiedTreatyApplicability ∧ (¬ exceptionApplies ∧ applicableParty = workParty)

/-- R-9, r. 25, Schedule 1, art. 7. Applies residence law to qualifying self-employment. -/
def selfEmploymentResidenceRule (law : Applicability)
    (worksOnOwnAccountInOtherOrBoth : Prop)
    (residenceParty applicableParty : Party) : Prop :=
  law.verifiedTreatyApplicability ∧ (worksOnOwnAccountInOtherOrBoth ∧ applicableParty = residenceParty)

/-- R-9, r. 25, Schedule 1, art. 8. Ordinary 36-month secondment and approved continuation gateway. -/
def secondmentContinuesOriginalCoverage (law : Applicability)
    (temporarilySeconded bothInstitutionsApprove : Prop)
    (months : Nat) : Prop :=
  law.verifiedTreatyApplicability ∧ (temporarilySeconded ∧ (months ≤ 36 ∨ (36 < months ∧ bothInstitutionsApprove)))

/-- R-9, r. 25, Schedule 1, art. 9. Models ranked connecting factors for qualifying transport personnel. -/
def internationalTransportApplicableLaw (law : Applicability)
    (mainlyWorksInResidence branchInDifferentParty : Bool)
    (residence branch registeredOffice applicable : Party) : Prop :=
  law.verifiedTreatyApplicability ∧ (applicable = (if mainlyWorksInResidence then residence else if branchInDifferentParty then branch else registeredOffice))

/-- R-9, r. 25, Schedule 1, art. 10. Applies the employing Party's law to the cross-border posting branch. -/
def governmentPostedEmployee (law : Applicability)
    (assignedAcrossBorderByParty : Prop)
    (employingParty applicable : Party) : Prop :=
  law.verifiedTreatyApplicability ∧ (assignedAcrossBorderByParty ∧ applicable = employingParty)

/-- R-9, r. 25, Schedule 1, art. 11. Derogation by common agreement for articles 6–10. -/
def jointDerogation (law : Applicability)
    (bothCompetentAuthoritiesAgreed : Prop)
    (article : Nat) : Prop :=
  law.verifiedTreatyApplicability ∧ (bothCompetentAuthoritiesAgreed ∧ 6 ≤ article ∧ article ≤ 10)

/-- R-9, r. 25, Schedule 1, art. 12. Models core totalization gateway for non-overlapping periods. -/
def totalizationGateway (law : Applicability)
    (insuredUnderBoth insufficientUnderOwnLaw nonOverlapping neededForEntitlement : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (insuredUnderBoth ∧ insufficientUnderOwnLaw ∧ nonOverlapping ∧ neededForEntitlement)

/-- R-9, r. 25, Schedule 1, art. 13. Québec institution uses domestic calculation where domestic qualification suffices. -/
def quebecDomesticEntitlement (law : Applicability)
    (subjectToBoth qualifiesWithoutTotalization valuedUnderQuebecLaw : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((subjectToBoth ∧ qualifiesWithoutTotalization) → valuedUnderQuebecLaw)

/-- R-9, r. 25, Schedule 1, art. 14. Jamaican institution uses domestic calculation where domestic qualification suffices. -/
def jamaicaDomesticEntitlement (law : Applicability)
    (subjectToBoth qualifiesWithoutTotalization valuedUnderJamaicanLaw : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((subjectToBoth ∧ qualifiesWithoutTotalization) → valuedUnderJamaicanLaw)

/-- R-9, r. 25, Schedule 1, art. 15. Gateway to considering third-party coverage periods. -/
def thirdPartyTotalization (law : Applicability)
    (notEligibleAfterBilateralTotalization thirdPartyTreatyWithEach bothTreatiesProvideTotalization : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (notEligibleAfterBilateralTotalization ∧ thirdPartyTreatyWithEach ∧ bothTreatiesProvideTotalization)

/-- R-9, r. 25, Schedule 1, art. 16. Joint arrangement supplies implementation terms and liaison designations. -/
def implementingArrangement (law : Applicability)
    (jointArrangement establishesTerms designatesBothLiaisonAgencies : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (jointArrangement ∧ establishesTerms ∧ designatesBothLiaisonAgencies)

/-- R-9, r. 25, Schedule 1, art. 17. Required information and no-cost assistance subject to the reimbursement exception. -/
def mutualAssistance (law : Applicability)
    (necessaryInformation shared assistanceGiven reimbursementException chargedForAssistance : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((necessaryInformation → shared) ∧ assistanceGiven ∧ (¬ reimbursementException → ¬ chargedForAssistance))

/-- R-9, r. 25, Schedule 1, art. 18. Protects exchanged information and limits purposes absent legally required disclosure. -/
def protectedExchangeOfInformation (law : Applicability)
    (interInstitutionalDisclosure legallyRequiredDisclosure confidential understandingUseOnly : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((interInstitutionalDisclosure ∧ ¬ legallyRequiredDisclosure) → (confidential ∧ understandingUseOnly))

/-- R-9, r. 25, Schedule 1, art. 19. Direct, charge-free payment in convertible currency. -/
def directCashBenefits (law : Applicability)
    (cashBenefit paidDirectly noPaymentCharges convertibleCurrency : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (cashBenefit → (paidDirectly ∧ noPaymentCharges ∧ convertibleCurrency))

/-- R-9, r. 25, Schedule 1, art. 20. Exempts required documents from diplomatic or consular authentication. -/
def authenticationExemption (law : Applicability)
    (requiredDocument diplomaticOrConsularAuthenticationRequired : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (requiredDocument → ¬ diplomaticOrConsularAuthenticationRequired)

/-- R-9, r. 25, Schedule 1, art. 21. Domestic claim may count under the other Party based on request or disclosed insurance. -/
def deemedMatchingClaim (law : Applicability)
    (filedAfterCommencement asksMatchingTreatment reportsOtherInsurance : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (filedAfterCommencement ∧ (asksMatchingTreatment ∨ reportsOtherInsurance))

/-- R-9, r. 25, Schedule 1, art. 22. Timely filing with counterpart preserves the presentation date. -/
def timelyCrossBorderPresentation (law : Applicability)
    (withinTime correspondingOtherAuthority : Prop)
    (actualDate deemedDate : Nat) : Prop :=
  law.verifiedTreatyApplicability ∧ (withinTime ∧ correspondingOtherAuthority ∧ deemedDate = actualDate)

/-- R-9, r. 25, Schedule 1, art. 23. Precludes invalidation solely because of other-territory preparation. -/
def foreignExpertReport (law : Applicability)
    (reportUnderArticle23 preparedInOtherTerritory rejectedSolelyForLocation : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((reportUnderArticle23 ∧ preparedInOtherTerritory) → ¬ rejectedSolelyForLocation)

/-- R-9, r. 25, Schedule 1, art. 24. Reimburse qualifying new reports and share existing information without charge. -/
def reimbursementAndExistingInformation (law : Applicability)
    (qualifyingNewReport reimbursed existingInformation sharedWithoutCharge : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((qualifyingNewReport → reimbursed) ∧ (existingInformation → sharedWithoutCharge))

/-- R-9, r. 25, Schedule 1, art. 25. Classifies direct cross-border communication of decisions. -/
def directDecisionCommunication (law : Applicability)
    (tribunalOrInstitutionDecision recipientResidesInOtherTerritory : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (tribunalOrInstitutionDecision ∧ recipientResidesInOtherTerritory)

/-- R-9, r. 25, Schedule 1, art. 26. Bars payments for periods before commencement. -/
def transitionalPaymentFloor (law : Applicability)
    (benefitPeriodDate commencementDate : Nat) : Prop :=
  law.verifiedTreatyApplicability ∧ (commencementDate ≤ benefitPeriodDate)

/-- R-9, r. 25, Schedule 1, art. 27. Protects acquired rights upon termination by denunciation. -/
def acquiredRightsAfterDenunciation (law : Applicability)
    (terminatedByDenunciation previouslyAcquired rightContinues : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ ((terminatedByDenunciation ∧ previouslyAcquired) → rightContinues)

/-- R-9, r. 25, Schedule 2, art. 1. Uses the signed understanding and incorporates its definitions. -/
def incorporatedDefinitions (law : Applicability)
    (referencesJune1988Understanding otherTermsMatchUnderstandingArticle1 : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (referencesJune1988Understanding ∧ otherTermsMatchUnderstandingArticle1)

/-- R-9, r. 25, Schedule 2, art. 2. Recognizes the named and subsequently designated agencies. -/
def liaisonAgencyDesignation (law : Applicability)
    (originalNamedAgency laterAuthorizedAgency : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (originalNamedAgency ∨ laterAuthorizedAgency)

/-- R-9, r. 25, Schedule 2, art. 3. Issuing and copying coverage certificates. -/
def crossBorderCoverageCertificate (law : Applicability)
    (coverageContinuesInOtherTerritory withinArticles7To11 copySentToOtherLiaison : Prop)
    (coverageParty issuingAgencyParty : Party) : Prop :=
  law.verifiedTreatyApplicability ∧ (coverageContinuesInOtherTerritory ∧ withinArticles7To11 ∧ issuingAgencyParty = coverageParty ∧ copySentToOtherLiaison)

/-- R-9, r. 25, Schedule 2, art. 4. Two alternative claim filing channels. -/
def claimFilingChannel (law : Applicability)
    (filedWithEitherLiaison filedWithApplicableCompetentInstitution : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (filedWithEitherLiaison ∨ filedWithApplicableCompetentInstitution)

/-- R-9, r. 25, Schedule 2, art. 5. Annual transmission of expert fee statements. -/
def annualReportFeeStatement (law : Applicability)
    (procuredAtOtherInstitutionExpense statementSentAtYearEnd : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (procuredAtOtherInstitutionExpense → statementSentAtYearEnd)

/-- R-9, r. 25, Schedule 2, art. 6. Affirms common determination of necessary forms. -/
def jointForms (law : Applicability)
    (necessaryDocument determinedByCommonAgreement : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (necessaryDocument → determinedByCommonAgreement)

/-- R-9, r. 25, Schedule 2, art. 7. Annual exchange of counts and payment amounts by benefit category. -/
def annualPaymentStatistics (law : Applicability)
    (exchangedInAgreedForm includesCountsByCategory includesAmountsByCategory : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (exchangedInAgreedForm ∧ includesCountsByCategory ∧ includesAmountsByCategory)

/-- R-9, r. 25, Schedule 2, art. 8. Arrangement follows understanding commencement and denunciation. -/
def synchronizedArrangementStatus (law : Applicability)
    (agreementDate arrangementDate : Nat)
    (agreementDenounced arrangementDenounced : Prop) : Prop :=
  law.verifiedTreatyApplicability ∧ (arrangementDate = agreementDate ∧ (agreementDenounced → arrangementDenounced))

end QuebecLaw.QuebecPensionPlan.JamaicaSchedules
