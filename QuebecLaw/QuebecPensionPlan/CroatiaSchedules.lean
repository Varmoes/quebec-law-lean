import Std

namespace QuebecLaw.QuebecPensionPlan.CroatiaSchedules

inductive Party where
  | quebec
  | croatia
  deriving DecidableEq

/-- Schedule I, art. 1. Models the three routes to a Québec period of insurance. -/
def quebecInsuranceYear (verifiedApplicableScheduleText : Prop)
    (madeContribution receivedDisabilityPension creditedEquivalentYear : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (madeContribution ∨ receivedDisabilityPension ∨ creditedEquivalentYear)

/-- Schedule I, art. 2. Models coverage of extensions to beneficiary classes subject to notice within three months of publication. -/
def newBeneficiaryClassCoverage (verifiedApplicableScheduleText : Prop)
    (extendsExistingSystem timelyOptOutNotice : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (extendsExistingSystem ∧ ¬ timelyOptOutNotice)

/-- Schedule I, art. 3. Models basic personal scope. -/
def personCovered (verifiedApplicableScheduleText : Prop)
    (subjectToPartyStatutes gainedRights treatyException : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ ((subjectToPartyStatutes ∨ gainedRights) ∧ ¬ treatyException)

/-- Schedule I, art. 4. Models equal treatment in administration of a party’s laws. -/
def equalTreatment (verifiedApplicableScheduleText : Prop)
    (personWithinArticle3 exceptionApplies treatedEquallyToNational : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (personWithinArticle3 ∧ ¬ exceptionApplies → treatedEquallyToNational)

/-- Schedule I, art. 5. Models export and the sole-ground bar on changes. -/
def exportToOtherParty (verifiedApplicableScheduleText : Prop)
    (benefitAcquired residesOrSojournsInOtherTerritory exceptionApplies payableThere changedSolelyForLocation : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (benefitAcquired ∧ residesOrSojournsInOtherTerritory ∧ ¬ exceptionApplies → payableThere ∧ ¬ changedSolelyForLocation)

/-- Schedule I, art. 6. Models the default exclusive work-territory rule. -/
def ordinaryWorkTerritoryRule (verifiedApplicableScheduleText : Prop)
    (workTerritory governingParty : Party) (exceptionApplies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (¬ exceptionApplies → governingParty = workTerritory)

/-- Schedule I, art. 7. Models self-employed workers covered exclusively by the residence party. -/
def crossBorderSelfEmployment (verifiedApplicableScheduleText : Prop)
    (residence governingParty : Party) (selfEmployedInOtherOrBothTerritories : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (selfEmployedInOtherOrBothTerritories → governingParty = residence)

/-- Schedule I, art. 8. Models the 60-month limit and approval route for extension. -/
def continuedHomeCoverageForPosting (verifiedApplicableScheduleText : Prop)
    (verifiedCrossBorderDetachment bothInstitutionsApproveExtension : Prop) (months : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (verifiedCrossBorderDetachment ∧ (months ≤ 60 ∨ bothInstitutionsApproveExtension))

/-- Schedule I, art. 9. Models priority of principal-work residence, qualifying branch and carrier head office, for verified covered air/sea travelling personnel. -/
def travelStaffGoverningParty (verifiedApplicableScheduleText : Prop)
    (residence office governingParty : Party) (branch : Option Party) (worksWhollyOrMainlyInResidence : Bool) : Prop :=
  verifiedApplicableScheduleText ∧ (governingParty = (if worksWhollyOrMainlyInResidence then residence else branch.getD office))

/-- Schedule I, art. 10. Models the outside posting rule for government service. -/
def postedGovernmentWorkerLaw (verifiedApplicableScheduleText : Prop)
    (employingParty governingParty : Party) (assignedToPostInOtherTerritory : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (assignedToPostInOtherTerritory → governingParty = employingParty)

/-- Schedule I, art. 11. Models article range and common agreement for derogations. -/
def derogationByCommonAgreement (verifiedApplicableScheduleText : Prop)
    (bothCompetentAuthoritiesAgree : Prop) (article : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (bothCompetentAuthoritiesAgree ∧ 6 ≤ article ∧ article ≤ 10)

/-- Schedule I, art. 12. Models the benefit regimes included in Title III. -/
def benefitsCoveredByTitleIII (verifiedApplicableScheduleText : Prop)
    (benefitUnderQPP benefitUnderCroatianPensionOrDisabilityStatutes : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (benefitUnderQPP ∨ benefitUnderCroatianPensionOrDisabilityStatutes)

/-- Schedule I, art. 13. Models the overlap removal on verified common-unit coverage periods. -/
def totalizedCoverageUnits (verifiedApplicableScheduleText : Prop)
    (bilateralInsurance localEligibilityInsufficient : Prop) (unitsHere unitsThere overlap counted : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (bilateralInsurance ∧ localEligibilityInsufficient ∧ overlap ≤ min unitsHere unitsThere ∧ counted + overlap = unitsHere + unitsThere)

/-- Schedule I, art. 14. Models the 90-day recognition threshold within a calendar year. -/
def quebecRecognitionOfCroatianYear (verifiedApplicableScheduleText : Prop)
    (independentEntitlementAbsent certifiedByCroatia yearInQuebecContributoryPeriod : Prop) (creditedDays : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (independentEntitlementAbsent ∧ certifiedByCroatia ∧ yearInQuebecContributoryPeriod ∧ 90 ≤ creditedDays)

/-- Schedule I, art. 15. Models twelve deemed months per Québec period in the totalization branch. -/
def croatianRecognitionOfQuebecPeriods (verifiedApplicableScheduleText : Prop)
    (verifiedQuebecPeriods creditedMonths : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (creditedMonths = 12 * verifiedQuebecPeriods)

/-- Schedule I, art. 16. Models the gate for considering third-party insurance periods. -/
def thirdPartyInsuranceConsideration (verifiedApplicableScheduleText : Prop)
    (bilateralTotalizationInsufficient linkedToBothByTotalizationInstruments : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (bilateralTotalizationInsufficient ∧ linkedToBothByTotalizationInstruments)

/-- Schedule I, art. 17. Models the arrangement mandate and required designations. -/
def administrativeArrangementMandate (verifiedApplicableScheduleText : Prop)
    (competentAuthoritiesAgree arrangementSetsTerms designatesLiaisonAgencies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (competentAuthoritiesAgree ∧ arrangementSetsTerms ∧ designatesLiaisonAgencies)

/-- Schedule I, art. 18. Models corresponding Title III claim and receipt date deeming. -/
def deemedCrossBorderClaim (verifiedApplicableScheduleText : Prop)
    (filedAfterEntryInForce requestedCrossBorderClaim disclosedOtherPeriodsAtFiling : Prop) (firstReceipt deemedReceipt : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (filedAfterEntryInForce ∧ (requestedCrossBorderClaim ∨ disclosedOtherPeriodsAtFiling) ∧ deemedReceipt = firstReceipt)

/-- Schedule I, art. 19. Models direct cash payment in a permitted currency without deductions. -/
def paymentWithoutCharges (verifiedApplicableScheduleText : Prop)
    (paidDirectly locallyFreelyConvertibleOrRequiredHomeCurrency : Prop) (charges : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (paidDirectly ∧ locallyFreelyConvertibleOrRequiredHomeCurrency ∧ charges = 0)

/-- Schedule I, art. 20. Models timely corresponding-authority filing, preserved date and immediate forwarding. -/
def crossBorderTimelyFiling (verifiedApplicableScheduleText : Prop)
    (filedWithCorrespondingOtherAuthority forwardedImmediately : Prop) (filedDate deadline deemedDate : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (filedWithCorrespondingOtherAuthority ∧ filedDate ≤ deadline ∧ deemedDate = filedDate ∧ forwardedImmediately)

/-- Schedule I, art. 21. Models geographic non-invalidation of the examination report. -/
def crossBorderMedicalReportValidity (verifiedApplicableScheduleText : Prop)
    (madeInOtherTerritory rejectedSolelyForLocation : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (madeInOtherTerritory → ¬ rejectedSolelyForLocation)

/-- Schedule I, art. 22. Models exemption from diplomatic or similar authentication. -/
def documentationAuthenticationExemption (verifiedApplicableScheduleText : Prop)
    (treatyDocument diplomaticOrConsularOrSimilarAuthenticationRequired : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (treatyDocument → ¬ diplomaticOrConsularOrSimilarAuthenticationRequired)

/-- Schedule I, art. 23. Models the default confidentiality and purpose limit. -/
def exchangedInformationConfidentiality (verifiedApplicableScheduleText : Prop)
    (coveredInformation communicatedAcrossInstitutions disclosureRequired confidential usedOnlyForTreaty : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (coveredInformation ∧ communicatedAcrossInstitutions ∧ ¬ disclosureRequired → confidential ∧ usedOnlyForTreaty)

/-- Schedule I, art. 24. Models necessary information exchange and free administrative assistance. -/
def mutualAdministrativeAssistance (verifiedApplicableScheduleText : Prop)
    (informationRequiredForApplication agencyCommunicatesIt assistanceWithoutCharge : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ ((informationRequiredForApplication → agencyCommunicatesIt) ∧ assistanceWithoutCharge)

/-- Schedule I, art. 25. Models reimbursement of produced reports and no charge for transmitting existing information. -/
def medicalReportReimbursement (verifiedApplicableScheduleText : Prop)
    (reportProducedUnderArticle21 alreadyHeldInformationOnly reimbursementRequired : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ ((reportProducedUnderArticle21 → reimbursementRequired) ∧ (alreadyHeldInformationOnly → ¬ reimbursementRequired))

/-- Schedule I, art. 26. Models the languages for inter-agency communications. -/
def permittedCommunicationLanguage (verifiedApplicableScheduleText : Prop)
    (isFrench isCroatian : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (isFrench ∨ isCroatian)

/-- Schedule I, art. 27. Models referral upon request when the dispute remains unresolved. -/
def unresolvedDisputeArbitration (verifiedApplicableScheduleText : Prop)
    (amicableResolutionFailed onePartyRequests arbitrationRequired : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (amicableResolutionFailed ∧ onePartyRequests → arbitrationRequired)

/-- Schedule I, art. 28. Models the pre-entry bar on paid periods. -/
def noPaymentForPreEntryPeriod (verifiedApplicableScheduleText : Prop)
    (verifiedEntryDate periodDate : Nat) (rightToPaymentUnderTreaty : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (periodDate < verifiedEntryDate → ¬ rightToPaymentUnderTreaty)

/-- Schedule I, art. 29. Models effective entry on the first day of the following month using continuous month numbers. -/
def treatyEntryMonth (verifiedApplicableScheduleText : Prop)
    (lastNoticeMonth effectiveMonth : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (effectiveMonth = lastNoticeMonth + 1)

/-- Schedule II, art. 1. Models the arrangement’s incorporation of treaty definitions. -/
def arrangementDefinitionInheritance (verifiedApplicableScheduleText : Prop)
    (otherDefinedTerm usesTreatyArticle1Meaning : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (otherDefinedTerm → usesTreatyArticle1Meaning)

/-- Schedule II, art. 2. Models the named Québec office route and Québec’s later designation authority. -/
def quebecLiaisonDesignation (verifiedApplicableScheduleText : Prop)
    (historicalDesignatedOffice subsequentCompetentAuthorityDesignee : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (historicalDesignatedOffice ∨ subsequentCompetentAuthorityDesignee)

/-- Schedule II, art. 3. Models which party’s liaison agency issues the certificate. -/
def certificateOfCrossBorderCoverage (verifiedApplicableScheduleText : Prop)
    (subjectToLaw issuerParty : Party) (workingAcrossBorder underArticles7To11 : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (workingAcrossBorder ∧ underArticles7To11 → issuerParty = subjectToLaw)

/-- Schedule II, art. 4. Models the alternate filing offices for Title III benefit claims. -/
def benefitClaimReceivingOffice (verifiedApplicableScheduleText : Prop)
    (filedAtEitherLiaisonAgency filedAtInstitutionOfApplicableParty : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (filedAtEitherLiaisonAgency ∨ filedAtInstitutionOfApplicableParty)

/-- Schedule II, art. 5. Models annual statement, amount and attachment duties for cross-party costs. -/
def annualReimbursementStatement (verifiedApplicableScheduleText : Prop)
    (paymentOrExamOnBehalf atCalendarYearEnd statementSentToOtherLiaison containsAmountOwed supportingDocumentsAttached : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (paymentOrExamOnBehalf ∧ atCalendarYearEnd → statementSentToOtherLiaison ∧ containsAmountOwed ∧ supportingDocumentsAttached)

/-- Schedule II, art. 6. Models common determination of necessary forms or documents. -/
def agreedProceduralForms (verifiedApplicableScheduleText : Prop)
    (necessaryForArrangement jointlyDeterminedByInstitutionsAndAgencies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (necessaryForArrangement → jointlyDeterminedByInstitutionsAndAgencies)

/-- Schedule II, art. 7. Models content and format if agencies elect to exchange statistics. -/
def annualAggregateStatistics (verifiedApplicableScheduleText : Prop)
    (liaisonExchangesStats agreedFormat numberAndTotalByBenefitCategory : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (liaisonExchangesStats → agreedFormat ∧ numberAndTotalByBenefitCategory)

/-- Schedule II, art. 8. Models common start and duration for verified dates when a finite end is considered. -/
def sameTermAsTreaty (verifiedApplicableScheduleText : Prop)
    (treatyStart treatyEnd arrangementStart arrangementEnd : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (treatyStart = arrangementStart ∧ treatyEnd = arrangementEnd)

end QuebecLaw.QuebecPensionPlan.CroatiaSchedules
