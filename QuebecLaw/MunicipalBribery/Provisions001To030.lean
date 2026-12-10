namespace QuebecLaw.MunicipalBribery.Provisions001To030

/-- Verify historical applicability independently of the whole-Act repeal date. -/
def historicalMunicipalBriberyScope (historicalApplicabilityVerified : Prop) (triggerDate : Nat) :
    Prop :=
  historicalApplicabilityVerified ∧ triggerDate < 19880101

/-- F-6, s. 1: Ordinary five-year municipal office disqualification on qualifying conviction. -/
def historicalMunicipalBriberyFiveYearDisqualificationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (convictedBeforeCompetentCourt qualifyingInfluencePaymentOrAcceptance : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (convictedBeforeCompetentCourt ∧ qualifyingInfluencePaymentOrAcceptance)

/-- F-6, s. 2: Reduced eighteen-month period from first-instance judgment upon satisfying sentence. -/
def historicalMunicipalBriberyReducedDisqualificationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (coveredOffender allFineOrImprisonmentSentenceSatisfied : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (coveredOffender ∧ allFineOrImprisonmentSentenceSatisfied)

/-- F-6, s. 3: Contract or employment interest route to five-year disqualification. -/
def historicalMunicipalContractInterestDisqualificationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (municipalCouncilMember convictedUnderDivision qualifyingInterestInContractOrEmployment : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (municipalCouncilMember ∧ convictedUnderDivision ∧ qualifyingInterestInContractOrEmployment)

/-- F-6, s. 4: Contract commission or remuneration route to five-year disqualification. -/
def historicalMunicipalContractCommissionDisqualificationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (municipalCouncilMember convictedUnderDivision knowingDuringTerm qualifyingContractShareOrRemuneration : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (municipalCouncilMember ∧ convictedUnderDivision ∧ knowingDuringTerm ∧ qualifyingContractShareOrRemuneration)

/-- F-6, s. 5: Disqualification and action limited to mandate for qualifying amounts up to $50 yearly. -/
def historicalMunicipalSmallInterestMandateDurationLimitApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (qualifyingSection3Or4Interest : Prop) (annualAmountDollars date : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (qualifyingSection3Or4Interest ∧ annualAmountDollars ≤ 50 ∧ 19390415 ≤ date)

/-- F-6, s. 6: Suit may not be brought after five years from end of originating term. -/
def historicalMunicipalContractSuitOutsideFiveYearLimit (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (suitUnder3Or4 : Prop) (yearsAfterTermExpired : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (suitUnder3Or4 ∧ 5 < yearsAfterTermExpired)

/-- F-6, s. 7: Excludes shareholder from sections 3 and 4 under stated condition. -/
def historicalMunicipalBonaFideCompanyShareholderExclusionApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (shareholderInBonaFideIncorporatedCompany : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (shareholderInBonaFideIncorporatedCompany)

/-- F-6, s. 8: Bars holding paid office in represented municipality. -/
def historicalMunicipalCouncillorPaidOfficeIncompatibilityApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (aldermanOrCouncillor paidOfficeInRepresentedMunicipality : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (aldermanOrCouncillor ∧ paidOfficeInRepresentedMunicipality)

/-- F-6, s. 9: Resolution or petition by at least twenty electors for covered inquiry. -/
def historicalMunicipalMisconductInquiryInitiationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (councilResolution electorPetition coveredAllegation : Prop) (electors : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (coveredAllegation ∧ (councilResolution ∨ (electorPetition ∧ 20 ≤ electors)))

/-- F-6, s. 10: Ordinary officials to receive petition in relevant appellate division. -/
def historicalMunicipalInquiryOrdinaryReceivingJudgeGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (chiefOrSeniorAssociateChiefJustice residesInCoveredAppellateDivision : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (chiefOrSeniorAssociateChiefJustice ∧ residesInCoveredAppellateDivision)

/-- F-6, s. 11: Affidavit and $200 security, with different property thresholds. -/
def historicalMunicipalElectorPetitionSecurityAndAffidavitGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (isCity credibleRatepayerAffidavit : Prop) (rollAdjustedValueDollars securityDollars : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (credibleRatepayerAffidavit ∧ securityDollars = 200 ∧ 1000 ≤ rollAdjustedValueDollars ∧ (isCity → 5000 ≤ rollAdjustedValueDollars))

/-- F-6, s. 12: Designated judge gives accused notice before inquiry. -/
def historicalMunicipalInquiryNoticeGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (designatedJudge notifiedAccusation notifiedInquiryDate : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (designatedJudge ∧ notifiedAccusation ∧ notifiedInquiryDate)

/-- F-6, s. 13: Judge may award reimbursement to municipality or entitled party. -/
def historicalMunicipalInquiryReimbursementAwardAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (expensesOrLossesCausedByActs recipientEntitled : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (expensesOrLossesCausedByActs ∧ recipientEntitled)

/-- F-6, s. 14: Appeal within fifteen days of registration. -/
def historicalMunicipalInquiryAppealTimingGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (aggrievedPerson appealToCourtOfAppeal : Prop) (daysAfterJudgmentRegistration : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (aggrievedPerson ∧ appealToCourtOfAppeal ∧ daysAfterJudgmentRegistration ≤ 15)

/-- F-6, s. 15: Inquiry and judgment are judicial functions without added pay. -/
def historicalMunicipalInquiryNoAdditionalJudicialRemuneration (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (inquiryOrRenderingJudgmentUnderAct : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (inquiryOrRenderingJudgmentUnderAct)

/-- F-6, s. 16: Judge may summon material witness to specified time and place. -/
def historicalMunicipalInquiryWitnessSummonsAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (evidencePotentiallyMaterial summonsUnderJudgesHand statesTimeAndPlace : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (evidencePotentiallyMaterial ∧ summonsUnderJudgesHand ∧ statesTimeAndPlace)

/-- F-6, s. 17: Ordinary Superior Court enforcement treatment for nonappearance. -/
def historicalMunicipalInquiryWitnessNonappearanceProceedingsAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (personallyServedOrCopyLeftAtUsualResidence failedToAppearAtSpecifiedTimeAndPlace : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (personallyServedOrCopyLeftAtUsualResidence ∧ failedToAppearAtSpecifiedTimeAndPlace)

/-- F-6, s. 18: Three-day sworn written answer to judicial interrogatories. -/
def historicalMunicipalInquiryInterrogatoryAnswerTimingSatisfied (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (servedWrittenInterrogatories answeredInWritingBySwornAffidavit : Prop) (daysSinceInterrogatories : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (servedWrittenInterrogatories ∧ answeredInWritingBySwornAffidavit ∧ daysSinceInterrogatories ≤ 3)

/-- F-6, s. 19: Judge may examine subsequent transactions to determine remuneration for earlier service. -/
def historicalMunicipalInquirySubsequentPaymentTransactionsReviewAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (necessaryToDetermineLaterRemuneration : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (necessaryToDetermineLaterRemuneration)

/-- F-6, s. 20: Loss of office is no exemption from testimony. -/
def historicalMunicipalInquiryFormerOfficerStatusAloneNoTestimonialExemption (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (otherwiseCoveredMunicipalOfficerOrEmployee noLongerInOffice : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (otherwiseCoveredMunicipalOfficerOrEmployee ∧ noLongerInOffice)

/-- F-6, s. 21: Protected answer not usable in covered prosecution when judge issues qualifying certificate. -/
def historicalMunicipalInquiryCertifiedAnswerUseBar (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (answerAsWitness certifiedAccurateResponsiveAnswerAfterClaimingPrivilege prosecutionWithinStatutoryScope : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (answerAsWitness ∧ certifiedAccurateResponsiveAnswerAfterClaimingPrivilege ∧ prosecutionWithinStatutoryScope)

/-- F-6, s. 22: Right to be heard personally or by counsel, defend and produce witnesses. -/
def historicalMunicipalInquiryAccusedDefenceOpportunityApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (personAccusedBeforeJudgeUnderDivision : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (personAccusedBeforeJudgeUnderDivision)

/-- F-6, s. 23: Default first-class Superior Court tariff with adaptations if no government tariff. -/
def historicalMunicipalInquiryDefaultTariffApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (inquiryRelatedFee governmentSpecificTariffExists : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (inquiryRelatedFee ∧ ¬ governmentSpecificTariffExists)

/-- F-6, s. 24: Registration of judgment and archive filing of complete record. -/
def historicalMunicipalInquiryJudgmentAndRecordFilingSatisfied (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (judgmentRegisteredByCourtClerk completeRecordFiledInSuperiorCourtArchives : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (judgmentRegisteredByCourtClerk ∧ completeRecordFiledInSuperiorCourtArchives)

/-- F-6, s. 25: Elector or Attorney General, Superior Court penal action, and $100 initial deposit. -/
def historicalMunicipalBriberyPenalSuitInitialStandingAndDepositGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (electorOfMunicipality attorneyGeneral penalActionBeforeSuperiorCourt : Prop) (initialDepositDollars : Nat) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ ((electorOfMunicipality ∨ attorneyGeneral) ∧ penalActionBeforeSuperiorCourt ∧ initialDepositDollars = 100)

/-- F-6, s. 26: Payer may sue to recover covered official-service payments. -/
def historicalMunicipalOfficialPaymentRecoverySuitAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (paidMunicipalCouncilMember forOfficialServiceConcerningCouncilOrCommitteeBusiness : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (paidMunicipalCouncilMember ∧ forOfficialServiceConcerningCouncilOrCommitteeBusiness)

/-- F-6, s. 27: Expanded meaning includes county delegates and covered community councillors. -/
def historicalMunicipalCouncilMemberExpandedDefinitionGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (countyDelegate urbanOrRegionalCommunityCouncillor : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (countyDelegate ∨ urbanOrRegionalCommunityCouncillor)

/-- F-6, s. 28: Preserves other statutory or common-law recourse. -/
def historicalMunicipalBriberyOtherRecoursePreserved (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (recourseExistsUnderOtherActOrCommonLaw : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (recourseExistsUnderOtherActOrCommonLaw)

/-- F-6, s. 29: Declaration also terminates offices in other municipalities and extends disqualification for judgment period. -/
def historicalMunicipalBriberyDisqualificationExtendsToOtherMunicipalities (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (declaredDisqualifiedUnderAct : Prop) : Prop :=
  historicalMunicipalBriberyScope historicalApplicabilityVerified triggerDate ∧ (declaredDisqualifiedUnderAct)

end QuebecLaw.MunicipalBribery.Provisions001To030
