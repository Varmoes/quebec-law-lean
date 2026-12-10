import Std

namespace QuebecLaw.QuebecPensionPlan.SwitzerlandAgreement

/-- The applicable agreement and arrangement must be verified for the event in question. -/
structure Applicability where
  verifiedTreatyText : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTreatyText ∧ a.verifiedTemporalScope

/-- Schedule I, Article 1. Treaty definition of Québec national. -/
def quebecNational (a : Applicability) (canadianCitizen residesInQuebec currentlyOrPreviouslySubjectToQuebecPlan : Prop) : Prop :=
  a.verified ∧ (canadianCitizen ∧ (residesInQuebec ∨ currentlyOrPreviouslySubjectToQuebecPlan))

/-- Schedule I, Article 2. Covered laws and later extensions, subject to six-month objection rule for new classes. -/
def materialScope (a : Applicability) (swissOldAgeSurvivorsLaw swissDisabilityLaw quebecPensionLaw amendsCoveredLaw extendsToNewCategory timelyObjection : Prop) : Prop :=
  a.verified ∧ (swissOldAgeSurvivorsLaw ∨ swissDisabilityLaw ∨ quebecPensionLaw ∨ (amendsCoveredLaw ∧ (extendsToNewCategory → ¬ timelyObjection)))

/-- Schedule I, Article 3. Nationality, derived family or survivor status, applicable legislation or accrued rights. -/
def personalScope (a : Applicability) (national derivedFamilyOrSurvivorRights subjectToPartyLaw accruedRightsUnderPartyLaw : Prop) : Prop :=
  a.verified ∧ (national ∨ derivedFamilyOrSurvivorRights ∨ subjectToPartyLaw ∨ accruedRightsUnderPartyLaw)

/-- Schedule I, Article 4. National treatment for covered persons under the relevant party's distinct eligibility scope. -/
def equalTreatment (a : Applicability) (coveredInApplicableParty treatyException equalObligationsAndBenefits : Prop) : Prop :=
  a.verified ∧ (coveredInApplicableParty ∧ ¬ treatyException → equalObligationsAndBenefits)

/-- Schedule I, Article 5. Protection against adverse changes solely because beneficiary resides outside relevant territory. -/
def exportBenefitProtection (a : Applicability) (quebecBenefit swissCashBenefit claimantUnder3A treatyException adverseChangeOnlyDueToResidence : Prop) : Prop :=
  a.verified ∧ ((quebecBenefit ∨ (swissCashBenefit ∧ claimantUnder3A)) ∧ ¬ treatyException → ¬ adverseChangeOnlyDueToResidence)

/-- Schedule I, Article 6. Self-employed workers remain under compulsory coverage of residence party. -/
def selfEmploymentCoverage (a : Applicability) (selfEmployedInOneOrBoth residesInParty subjectOnlyToResidenceLegislation : Prop) : Prop :=
  a.verified ∧ (selfEmployedInOneOrBoth ∧ residesInParty → subjectOnlyToResidenceLegislation)

/-- Schedule I, Article 7. Home coverage for expected detachment of up to five years. Exceptional extension requires justification, timely request and consent. -/
def detachmentCoverage (a : Applicability) (expectedYears : Nat) (employerHasBusinessLocation detachesToOtherParty justifiedExtension presentedBeforeExpiry receivingPartyConsented : Prop) : Prop :=
  a.verified ∧ (employerHasBusinessLocation ∧ detachesToOtherParty ∧ (expectedYears ≤ 5 ∨ (justifiedExtension ∧ presentedBeforeExpiry ∧ receivingPartyConsented)))

/-- Schedule I, Article 8. Both authorities may agree to exceptions to coverage provisions. -/
def mutualCoverageException (a : Applicability) (agreedByBothCompetentAuthorities concernsPartIII : Prop) : Prop :=
  a.verified ∧ (agreedByBothCompetentAuthorities ∧ concernsPartIII)

/-- Schedule I, Article 9. Québec totalizes non-overlapping insured periods to extent necessary for eligibility. -/
def quebecTotalization (a : Applicability) (insuredInBoth notEligibleOnQuebecPeriods nonOverlapping requiredForEntitlement : Prop) : Prop :=
  a.verified ∧ (insuredInBoth ∧ notEligibleOnQuebecPeriods ∧ nonOverlapping ∧ requiredForEntitlement)

/-- Schedule I, Article 10. After domestic entitlement fails, recognize Québec year with at least three certified Swiss months in its contributory period. -/
def quebecYearFromSwissPeriods (a : Applicability) (certifiedMonths : Nat) (failsDomesticEntitlement yearInQuebecContributoryPeriod : Prop) : Prop :=
  a.verified ∧ (failsDomesticEntitlement ∧ yearInQuebecContributoryPeriod ∧ 3 ≤ certifiedMonths)

/-- Schedule I, Article 11. Non-working Québec national with Swiss domicile and uninterrupted pre-disablement residence of at least one year. -/
def swissRehabilitationNonWorkingAdult (a : Applicability) (monthsSwissResidence : Nat) (quebecNational noGainfulEmployment swissDomicile continuousImmediatelyBeforeDisablement : Prop) : Prop :=
  a.verified ∧ (quebecNational ∧ noGainfulEmployment ∧ swissDomicile ∧ continuousImmediatelyBeforeDisablement ∧ 12 ≤ monthsSwissResidence)

/-- Schedule I, Article 12. Deem Swiss affiliation for eligible Québec national insured by QPP or residing in Québec under Old Age Security rules. -/
def deemedSwissOrdinaryPensionInsurance (a : Applicability) (ordinaryPensionRequiresAffiliation quebecNational quebecPlanInsuredAtEvent quebecResidenceUnderOldAgeSecurityAtEvent : Prop) : Prop :=
  a.verified ∧ (ordinaryPensionRequiresAffiliation ∧ quebecNational ∧ (quebecPlanInsuredAtEvent ∨ quebecResidenceUnderOldAgeSecurityAtEvent))

/-- Schedule I, Article 13. Domicile and continuous residence of ten years for old age or five for disability, survivor or replacement pension. -/
def extraordinarySwissPensionGate (a : Applicability) (continuousYears : Nat) (quebecNational retainsSwissDomicile immediatelyBeforeClaimMonth ordinaryOldAgeCategory survivorDisabilityOrReplacement : Prop) : Prop :=
  a.verified ∧ (quebecNational ∧ retainsSwissDomicile ∧ immediatelyBeforeClaimMonth ∧ ((ordinaryOldAgeCategory ∧ 10 ≤ continuousYears) ∨ (survivorDisabilityOrReplacement ∧ 5 ≤ continuousYears)))

/-- Schedule I, Article 14. Swiss domicile required for listed types of pensions, allowances and auxiliary measures. -/
def swissDomicileCondition (a : Applicability) (specifiedPensionOrBenefit retainsSwissDomicile : Prop) : Prop :=
  a.verified ∧ (specifiedPensionOrBenefit → retainsSwissDomicile)

/-- Schedule I, Article 15. Implementing arrangements and liaison designation. -/
def arrangeAdministrativeImplementation (a : Applicability) (competentAuthoritiesOrConsentedInstitutions arrangementsMade liaisonAgenciesDesignated : Prop) : Prop :=
  a.verified ∧ (competentAuthoritiesOrConsentedInstitutions → arrangementsMade ∧ liaisonAgenciesDesignated)

/-- Schedule I, Article 16. Transferred personal information confidential and used only under the agreement and covered legislation. -/
def confidentialityOfTransferredInformation (a : Applicability) (informationAboutPerson transferredUnderAgreement confidential usedOnlyForCoveredPurpose : Prop) : Prop :=
  a.verified ∧ (informationAboutPerson ∧ transferredUnderAgreement → confidential ∧ usedOnlyForCoveredPurpose)

/-- Schedule I, Article 17. Extend domestic whole or partial fee relief to covered documents used by other party. -/
def documentFeeRelief (a : Applicability) (domesticExemption correspondingAdministrativeDocument sameExemption : Prop) : Prop :=
  a.verified ∧ (domesticExemption ∧ correspondingAdministrativeDocument → sameExemption)

/-- Schedule I, Article 18. Application or document cannot be rejected because in other party's official language. -/
def noLanguageOnlyRejection (a : Applicability) (officialLanguageOfOtherParty rejectedSolelyForLanguage : Prop) : Prop :=
  a.verified ∧ (officialLanguageOfOtherParty → ¬ rejectedSolelyForLanguage)

/-- Schedule I, Article 19. Deem corresponding claim filed with other party on original receipt date under either trigger. -/
def crossBorderClaimSameReceipt (a : Applicability) (receiptDate otherDeemedReceiptDate : Nat) (afterCommencement correspondingBenefit askedOtherCoverage suppliedOtherPeriods : Prop) : Prop :=
  a.verified ∧ (afterCommencement ∧ correspondingBenefit ∧ (askedOtherCoverage ∨ suppliedOtherPeriods) ∧ receiptDate = otherDeemedReceiptDate)

/-- Schedule I, Article 20. Timely claim, notice or appeal presented to other party treated as presented to competent party. -/
def equivalentTimelyFiling (a : Applicability) (filedWithOtherParty withinOriginalDeadline deemedFiledWithCompetentParty : Prop) : Prop :=
  a.verified ∧ (filedWithOtherParty ∧ withinOriginalDeadline → deemedFiledWithCompetentParty)

/-- Schedule I, Article 21. Pay benefits in currency of responsible institution's country. -/
def paymentInInstitutionCurrency (a : Applicability) (benefitUnderUnderstanding paidInInstitutionCountryCurrency : Prop) : Prop :=
  a.verified ∧ (benefitUnderUnderstanding → paidInInstitutionCountryCurrency)

/-- Schedule I, Article 22. Unresolved dispute referred on request to four-member joint committee with two designees per party. -/
def disputeCommittee (a : Applicability) (quebecDesignees swissDesignees : Nat) (unresolvedByAuthorities eitherPartyRequested : Prop) : Prop :=
  a.verified ∧ (unresolvedByAuthorities ∧ eitherPartyRequested ∧ quebecDesignees = 2 ∧ swissDesignees = 2)

/-- Schedule I, Article 23. No benefit payments under treaty for pre-commencement periods and no lump-sum death benefit for prior death. -/
def transitionPaymentRestriction (a : Applicability) (paymentPeriodDate commencementDate : Nat) (lumpSumDeathBenefit deathBeforeCommencement : Prop) : Prop :=
  a.verified ∧ (commencementDate ≤ paymentPeriodDate ∧ ¬ (lumpSumDeathBenefit ∧ deathBeforeCommencement))

/-- Schedule I, Article 24. Attached Final Protocol forms integral part of agreement. -/
def finalProtocolIntegral (a : Applicability) (attachedFinalProtocol : Prop) : Prop :=
  a.verified ∧ (attachedFinalProtocol)

/-- Schedule I, Article 25. Agreement begins on first day of fourth month after last required written notice, using serial month numbers. -/
def commencementMonth (a : Applicability) (lastNoticeMonth commencementMonth commencementDay : Nat) (bothWrittenNotices : Prop) : Prop :=
  a.verified ∧ (bothWrittenNotices ∧ commencementMonth = lastNoticeMonth + 4 ∧ commencementDay = 1)

/-- Schedule I, Article 26. Previously acquired entitlement and payment rights survive denunciation. -/
def retainAcquiredRights (a : Applicability) (terminationByWrittenDenunciation previouslyAcquiredRight : Prop) : Prop :=
  a.verified ∧ (terminationByWrittenDenunciation ∧ previouslyAcquiredRight)

/-- Article 10(3). The flat-rate portion is adjusted by the Québec contribution
period over the applicable contributory period after successful totalization. -/
def quebecFlatRatePortion (a : Applicability)
    (ordinaryFlatRate quebecContributionPeriods contributoryPeriod prorated : Nat)
    (qualifiesByTotalization : Prop) : Prop :=
  a.verified ∧ qualifiesByTotalization ∧ 0 < contributoryPeriod ∧
    quebecContributionPeriods ≤ contributoryPeriod ∧
    prorated * contributoryPeriod = ordinaryFlatRate * quebecContributionPeriods

/-- Article 26(1). The agreement expires at the end of the year following the
year in which a party gave written notice of denunciation. -/
def denunciationEndYear (a : Applicability)
    (noticeYear endYear : Nat) (writtenNoticeByParty : Prop) : Prop :=
  a.verified ∧ writtenNoticeByParty ∧ endYear = noticeYear + 1

end QuebecLaw.QuebecPensionPlan.SwitzerlandAgreement
