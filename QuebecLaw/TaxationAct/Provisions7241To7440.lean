namespace QuebecLaw.TaxationAct.Provisions7241To7440

/-- Establish the applicable tax year, statutory edition, and any savings before using a scoped rule. -/
def inApplicableEdition (editionVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ scopedRule

/-- I-3, s. 1045.0.1. Five percent plus one percent per complete month capped at twelve months for qualifying artwork disposal. -/
def section1045_0_1 (unpaidTax completeMonths : Nat) : Nat × Nat :=
  ((5 + min 12 completeMonths) * unpaidTax, 100)

/-- I-3, s. 1045.0.1.1. Special claim-preparer penalty cannot stack with the Tax Administration Act penalty for the same statement or omission. -/
def section1045_0_1_1 (falsePreparerInformation penaltyUnder59_0_2 : Prop) : Prop :=
  falsePreparerInformation ∧ ¬ penaltyUnder59_0_2

/-- I-3, s. 1045.0.1.2. Prudent-person standard for the claim preparer’s penalty defence. -/
def section1045_0_1_2 (reasonableCareDiligenceAndSkill : Prop) : Prop :=
  reasonableCareDiligenceAndSkill

/-- I-3, s. 1045.0.1.3. Claim preparer is paid or agrees to consideration for preparation or assistance, excluding employee duties. -/
def section1045_0_1_3 (agreedToConsideration preparesOrAssists employmentDuties : Prop) : Prop :=
  agreedToConsideration ∧ preparesOrAssists ∧ ¬ employmentDuties

/-- I-3, s. 1045.0.1.4. Import of §§1005–1014 as though the partnership were a corporation. -/
def section1045_0_1_4 (partnershipIncursCoveredPenalty : Prop) (sectionNumber : Nat) : Prop :=
  partnershipIncursCoveredPenalty ∧ 1005 ≤ sectionNumber ∧ sectionNumber ≤ 1014

/-- I-3, s. 1049. Participation in a false statement or omission with knowledge or gross negligence. -/
def section1049 (falseStatementOrOmission participation knew grossNegligence : Prop) : Prop :=
  falseStatementOrOmission ∧ participation ∧ (knew ∨ grossNegligence)

/-- I-3, s. 1049.0.0.1. Base $1,000 plus $100 daily from day two, capped at $5,000 once a violation is established. -/
def section1049_0_0_1 (daysContinuing : Nat) : Nat :=
  min 5000 (1000 + 100 * (daysContinuing - 1))

/-- I-3, s. 1049.0.1. Twenty-five percent of the renunciation excess. -/
def section1049_0_1 (verifiedRenunciationExcess : Nat) : Nat × Nat :=
  (25 * verifiedRenunciationExcess, 100)

/-- I-3, s. 1049.0.1.0.1. Late filing beyond the 24-month cutoff in the delayed-statement branch. -/
def section1049_0_1_0_1 (filingDay dayAfter24Months : Nat) : Prop :=
  dayAfter24Months < filingDay

/-- I-3, s. 1049.0.1.1. Twenty-five percent of the excess of required assistance over reported assistance. -/
def section1049_0_1_1 (unreportedAssistance : Nat) : Nat × Nat :=
  (25 * unreportedAssistance, 100)

/-- I-3, s. 1049.0.3. Alternative culpable-conduct branches under the relevant fiscal legislation. -/
def section1049_0_3 (tantamountToIntentional indifferent wilfulRecklessOrWantonDisregard : Prop) : Prop :=
  tantamountToIntentional ∨ indifferent ∨ wilfulRecklessOrWantonDisregard

/-- I-3, s. 1049.0.4. Two ways a subordinate’s conduct can count as participation. -/
def section1049_0_4 (causedSubordinateConduct knewOfSubordinateConduct madeReasonablePreventionAttempt : Prop) : Prop :=
  causedSubordinateConduct ∨ (knewOfSubordinateConduct ∧ ¬ madeReasonablePreventionAttempt)

/-- I-3, s. 1049.0.5. Penalty floor and the lesser of the alternative caps. -/
def section1049_0_5 (hypotheticalOtherPenalty grossCompensation : Nat) : Nat :=
  max 1000 (min hypotheticalOtherPenalty (100000 + grossCompensation))

/-- I-3, s. 1049.0.5.1. Third-party statement and knowledge gates for the cooperative-investment rule. -/
def section1049_0_5_1 (falseStatement relevantCooperativePurpose knew orWouldKnowButForCulpability : Prop) : Prop :=
  falseStatement ∧ relevantCooperativePurpose ∧ (knew ∨ orWouldKnowButForCulpability)

/-- I-3, s. 1049.0.6. Good-faith reliance alone does not establish culpable conduct. -/
def section1049_0_6 (advisor goodFaithReliance onlyConductWasRelianceOrConsequentOmission : Prop) : Prop :=
  advisor ∧ goodFaithReliance ∧ onlyConductWasRelianceOrConsequentOmission

/-- I-3, s. 1049.0.7. Clerical or secretarial services alone are excluded, except bookkeeping. -/
def section1049_0_7 (onlyService clericalOrSecretarial bookkeeping : Prop) : Prop :=
  onlyService ∧ clericalOrSecretarial ∧ ¬ bookkeeping

/-- I-3, s. 1049.0.8. Exclude applicable earlier assessed penalties from gross compensation. -/
def section1049_0_8 (grossCompensation eligibleEarlierPenalties : Nat) : Nat :=
  grossCompensation - eligibleEarlierPenalties

/-- I-3, s. 1049.0.9. Vacated assessment deemed null from its original time. -/
def section1049_0_9 (assessmentVacated : Bool) (assessmentTime : Nat) : Option Nat :=
  if assessmentVacated then some assessmentTime else none

/-- I-3, s. 1049.0.10. Employee exclusion from third-party penalties for covered uses of the statement. -/
def section1049_0_10 (worksForOtherPerson specifiedEmployee coveredStatementUse : Prop) : Prop :=
  worksForOtherPerson ∧ ¬ specifiedEmployee ∧ coveredStatementUse

/-- I-3, s. 1049.0.11. Import of §§1005–1014 as though the partnership were a corporation. -/
def section1049_0_11 (partnershipIncursCoveredPenalty : Prop) (sectionNumber : Nat) : Prop :=
  partnershipIncursCoveredPenalty ∧ 1005 ≤ sectionNumber ∧ sectionNumber ≤ 1014

/-- I-3, s. 1049.3. Forty percent of the verified qualifying investment amount. -/
def section1049_3 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.4. Forty percent of the verified qualifying investment amount. -/
def section1049_4 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.4.1. Forty percent of the lesser of the two verified statutory amounts. -/
def section1049_4_1 (adjustedPurchaseOrRedemption proratedInvestment : Nat) : Nat × Nat :=
  (40 * min adjustedPurchaseOrRedemption proratedInvestment, 100)

/-- I-3, s. 1049.5. Forty percent of the lesser of the two verified statutory amounts. -/
def section1049_5 (adjustedPurchaseOrRedemption proratedInvestment : Nat) : Nat × Nat :=
  (40 * min adjustedPurchaseOrRedemption proratedInvestment, 100)

/-- I-3, s. 1049.5.1. Ministerial discretion to cancel or reduce the transaction penalty if excessive. -/
def section1049_5_1 (coveredPenalty ministerConsidersExcessive : Prop) : Prop :=
  coveredPenalty ∧ ministerConsidersExcessive

/-- I-3, s. 1049.5.2. Reduced figure deemed the penalty for applicable purposes of the Part. -/
def section1049_5_2 (ministerReducedParticularPenalty applicablePartPurpose : Prop) : Prop :=
  ministerReducedParticularPenalty ∧ applicablePartPurpose

/-- I-3, s. 1049.6. Forty percent of the verified qualifying investment amount. -/
def section1049_6 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.7. Forty percent of the verified qualifying investment amount. -/
def section1049_7 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.8. Forty percent of the covered payment, capped at forty percent of the verified investment. -/
def section1049_8 (coveredPayment qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * min coveredPayment qualifiedInvestment, 100)

/-- I-3, s. 1049.9. Forty percent of the verified qualifying investment amount. -/
def section1049_9 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.9.1. Forty percent of the verified qualifying investment amount. -/
def section1049_9_1 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.10. Forty percent of the covered payment, capped at forty percent of the verified investment. -/
def section1049_10 (coveredPayment qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * min coveredPayment qualifiedInvestment, 100)

/-- I-3, s. 1049.10.1. Forty percent of the covered payment, capped at forty percent of the verified investment. -/
def section1049_10_1 (coveredPayment qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * min coveredPayment qualifiedInvestment, 100)

/-- I-3, s. 1049.10.2. Annuitant deemed a shareholder for the three specified penalty provisions. -/
def section1049_10_2 (registeredPlanOrFundTrustIsShareholder personIsAnnuitant : Prop) : Prop :=
  registeredPlanOrFundTrustIsShareholder ∧ personIsAnnuitant

/-- I-3, s. 1049.11. Forty percent of the verified qualifying investment amount. -/
def section1049_11 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.11.1. Forty percent of the verified qualifying investment amount. -/
def section1049_11_1 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.11.1.2. Forty percent of the verified qualifying investment amount. -/
def section1049_11_1_2 (qualifiedInvestment : Nat) : Nat × Nat :=
  (40 * qualifiedInvestment, 100)

/-- I-3, s. 1049.11.1.3. Add the amount renounced under §965.31.5 that is attributable to the investment. -/
def section1049_11_1_3 (investment attributableRenunciation : Nat) : Nat :=
  investment + attributableRenunciation

/-- I-3, s. 1049.12. 50% of the reduction portion that brings equity below the statutory 80% threshold. -/
def section1049_12 (portionReducingEquityBelowThreshold : Nat) : Nat × Nat :=
  (50 * portionReducingEquityBelowThreshold, 100)

/-- I-3, s. 1049.12.1. 30% of the reduction portion that brings equity below the statutory 80% threshold. -/
def section1049_12_1 (portionReducingEquityBelowThreshold : Nat) : Nat × Nat :=
  (30 * portionReducingEquityBelowThreshold, 100)

/-- I-3, s. 1049.13. Half of the covered securities issued or sold without a valid qualification certificate. -/
def section1049_13 (amountSoldWithoutValidCertificate : Nat) : Nat × Nat :=
  (50 * amountSoldWithoutValidCertificate, 100)

/-- I-3, s. 1049.13.1. Half of the covered securities issued or sold without a valid qualification certificate. -/
def section1049_13_1 (amountSoldWithoutValidCertificate : Nat) : Nat × Nat :=
  (50 * amountSoldWithoutValidCertificate, 100)

/-- I-3, s. 1049.14. 50% of the verified amount for the ordinary pre-June 24, 2009 redemption branch. -/
def section1049_14 (coveredRedemptionAmount : Nat) : Nat × Nat :=
  (50 * coveredRedemptionAmount, 100)

/-- I-3, s. 1049.14.0.1. 30% of the verified amount for the ordinary pre-June 24, 2009 redemption branch. -/
def section1049_14_0_1 (coveredRedemptionAmount : Nat) : Nat × Nat :=
  (30 * coveredRedemptionAmount, 100)

/-- I-3, s. 1049.14.0.2. Lesser of thirty percent of issue proceeds and the verified dividend-side aggregate. -/
def section1049_14_0_2 (issueProceeds verifiedDividendPenalty : Nat) : Nat × Nat :=
  (min (30 * issueProceeds) (100 * verifiedDividendPenalty), 100)

/-- I-3, s. 1049.14.2. Twenty-five percent of covered adjusted cost in the false-eligibility branch. -/
def section1049_14_2 (coveredAdjustedCost : Nat) : Nat × Nat :=
  (25 * coveredAdjustedCost, 100)

/-- I-3, s. 1049.14.3. Sixty-day Canadian exchange listing failure gate for a qualifying prospectus event. -/
def section1049_14_3 (daysAfterProspectusEvent : Nat) (listedOnDesignatedCanadianExchange : Prop) : Prop :=
  60 < daysAfterProspectusEvent ∧ ¬ listedOnDesignatedCanadianExchange

/-- I-3, s. 1049.14.4. Issue and qualifying repurchase or redemption within the statutory window. -/
def section1049_14_4 (eligibleIssue verifiedRepurchaseInWindow statutoryShareExcluded : Prop) : Prop :=
  eligibleIssue ∧ verifiedRepurchaseInWindow ∧ ¬ statutoryShareExcluded

/-- I-3, s. 1049.14.5. Equivalent redemption finding and covered prior issue, subject to the share exclusion. -/
def section1049_14_5 (ministerFindsEquivalentRedemption coveredPriorIssue statutoryShareExcluded : Prop) : Prop :=
  ministerFindsEquivalentRedemption ∧ coveredPriorIssue ∧ ¬ statutoryShareExcluded

/-- I-3, s. 1049.14.6. Covered stock savings plan issue and verified event under the provision. -/
def section1049_14_6 (eligibleIssue qualifyingLaterEvent : Prop) : Prop :=
  eligibleIssue ∧ qualifyingLaterEvent

/-- I-3, s. 1049.14.7. Cross-referenced penalty and planned or completed transaction as inputs to discretionary stay. -/
def section1049_14_7 (coveredPenalty verifiedShareIssuePlanOrAction : Prop) : Prop :=
  coveredPenalty ∧ verifiedShareIssuePlanOrAction

/-- I-3, s. 1049.14.8. Replacement issuance must meet the statutory share conditions. -/
def section1049_14_8 (issuedShares satisfyStatutoryShareConditions : Prop) : Prop :=
  issuedShares ∧ satisfyStatutoryShareConditions

/-- I-3, s. 1049.14.9. Special treatment following a §1049.14.7 penalty stay for the relevant year. -/
def section1049_14_9 (ministerStayedPenalty qualifyingTaxationYear : Prop) : Prop :=
  ministerStayedPenalty ∧ qualifyingTaxationYear

/-- I-3, s. 1049.14.10. Particular penalty reduced to the statutory excess when lower. -/
def section1049_14_10 (ordinaryPenalty verifiedExcess : Nat) : Nat :=
  min ordinaryPenalty verifiedExcess

/-- I-3, s. 1049.14.11. Ministerial discretion to cancel or reduce an excessive corporate penalty. -/
def section1049_14_11 (coveredCorporatePenalty ministerConsidersExcessive : Prop) : Prop :=
  coveredCorporatePenalty ∧ ministerConsidersExcessive

/-- I-3, s. 1049.14.12. Reduced penalty amount deemed determined under the corresponding section for applicable purposes. -/
def section1049_14_12 (verifiedReduction applicablePartPurpose : Prop) : Prop :=
  verifiedReduction ∧ applicablePartPurpose

/-- I-3, s. 1049.14.13. Twenty-five percent of hypothetical adjusted cost for covered Québec distributions. -/
def section1049_14_13 (hypotheticalAdjustedCost : Nat) : Nat × Nat :=
  (25 * hypotheticalAdjustedCost, 100)

/-- I-3, s. 1049.14.14. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.14. -/
def section1049_14_14 (adjustedCostExcess : Nat) : Nat × Nat :=
  (25 * adjustedCostExcess, 100)

/-- I-3, s. 1049.14.15. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.15. -/
def section1049_14_15 (adjustedCostExcess : Nat) : Nat × Nat :=
  (25 * adjustedCostExcess, 100)

/-- I-3, s. 1049.14.16. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.16. -/
def section1049_14_16 (verifiedProportionOfExcess : Nat) : Nat × Nat :=
  (25 * verifiedProportionOfExcess, 100)

/-- I-3, s. 1049.14.17. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.17. -/
def section1049_14_17 (verifiedProportionOfExcess : Nat) : Nat × Nat :=
  (25 * verifiedProportionOfExcess, 100)

/-- I-3, s. 1049.14.18. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.18. -/
def section1049_14_18 (verifiedStatutoryExcess : Nat) : Nat × Nat :=
  (25 * verifiedStatutoryExcess, 100)

/-- I-3, s. 1049.14.19. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.19. -/
def section1049_14_19 (verifiedStatutoryExcess : Nat) : Nat × Nat :=
  (25 * verifiedStatutoryExcess, 100)

/-- I-3, s. 1049.14.20. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.20. -/
def section1049_14_20 (verifiedStatutoryExcess : Nat) : Nat × Nat :=
  (25 * verifiedStatutoryExcess, 100)

/-- I-3, s. 1049.14.21. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.21. -/
def section1049_14_21 (verifiedStatutoryExcess : Nat) : Nat × Nat :=
  (25 * verifiedStatutoryExcess, 100)

/-- I-3, s. 1049.14.22. Twenty-five percent of the verified penalty base for the undertaking failure in §1049.14.22. -/
def section1049_14_22 (hypotheticalAmountUnder965_129 : Nat) : Nat × Nat :=
  (25 * hypotheticalAmountUnder965_129, 100)

/-- I-3, s. 1049.14.23. Daily report omission penalty of $25 up to $10,000. -/
def section1049_14_23 (daysContinuing : Nat) : Nat :=
  min 10000 (25 * daysContinuing)

/-- I-3, s. 1049.14.24. Fixed $100,000 penalty when the corporation obtained designation by false representations under §965.88. -/
def section1049_14_24 (obtainedByFalseRepresentation : Bool) : Nat :=
  if obtainedByFalseRepresentation then 100000 else 0

/-- I-3, s. 1049.14.25. Penalty account balance net of eligible earlier allocations. -/
def section1049_14_25 (penaltyAccount precedingAllocations : Nat) : Nat :=
  penaltyAccount - precedingAllocations

/-- I-3, s. 1049.14.26. Penalty computation as statutory A less statutory B. -/
def section1049_14_26 (verifiedA verifiedB : Int) : Int :=
  verifiedA - verifiedB

/-- I-3, s. 1049.14.27. Penalty computation as statutory A less statutory B. -/
def section1049_14_27 (verifiedA verifiedB : Int) : Int :=
  verifiedA - verifiedB

/-- I-3, s. 1049.14.28. Penalty computation as statutory A less statutory B. -/
def section1049_14_28 (verifiedA verifiedB : Int) : Int :=
  verifiedA - verifiedB

/-- I-3, s. 1049.14.29. Penalty computation as statutory A less statutory B. -/
def section1049_14_29 (verifiedA verifiedB : Int) : Int :=
  verifiedA - verifiedB

/-- I-3, s. 1049.14.30. Eligible investment and officer knowledge of excess assignments as inputs to solidary liability. -/
def section1049_14_30 (eligibleInvestment reasonablyBelievedOfficerKnewExcess : Prop) : Prop :=
  eligibleInvestment ∧ reasonablyBelievedOfficerKnewExcess

/-- I-3, s. 1049.14.31. Eligible investment, qualifying certificate revocation and awareness gate. -/
def section1049_14_31 (eligibleInvestment certificateRevokedForSpecifiedFalsehood reasonablyBelievedOfficerAware : Prop) : Prop :=
  eligibleInvestment ∧ certificateRevokedForSpecifiedFalsehood ∧ reasonablyBelievedOfficerAware

/-- I-3, s. 1049.14.32. Minister’s assessment power covers amounts payable under the two solidary liability provisions. -/
def section1049_14_32 (underSection : String) : Prop :=
  underSection = "1049.14.30" ∨ underSection = "1049.14.31"

/-- I-3, s. 1049.14.33. Direct solidary payer reduces joint liability by the amount paid. -/
def section1049_14_33 (solidaryAmount assessedCorporationPayment : Nat) : Nat :=
  solidaryAmount - assessedCorporationPayment

/-- I-3, s. 1049.15. FTQ branch imposes 20% before May 10, 1996 and 15% otherwise. -/
def section1049_15 (firstPurchaseDate paid : Nat) : Nat × Nat :=
  ((if firstPurchaseDate < 19960510 then 20 else 15) * paid, 100)

/-- I-3, s. 1049.33. One hundred dollars per refusal pay period for a covered written report. -/
def section1049_33 (payPeriodsRefused : Nat) : Nat :=
  100 * payPeriodsRefused

/-- I-3, s. 1049.34. Fixed $200 when the employee fails to provide the covered logbook copy in time. -/
def section1049_34 (failedToProvideOnTime : Bool) : Nat :=
  if failedToProvideOnTime then 200 else 0

/-- I-3, s. 1050. Minister bears burden of establishing covered penalty facts in a challenge. -/
def section1050 (contestationOrAppealUnderTheTaxAdministrationAct pertainsToPenalty : Prop) : Prop :=
  contestationOrAppealUnderTheTaxAdministrationAct ∧ pertainsToPenalty

/-- I-3, s. 1051. Overpayment of tax, interest or penalty as excess over the amount exigible. -/
def section1051 (paid exigible : Nat) : Nat :=
  paid - exigible

/-- I-3, s. 1051.1. Covered provisional payments, reasonably expected excess and a ministerial undue hardship finding. -/
def section1051_1 (qualifyingInstalments reasonablyExpectedTaxLess ministerFindsUndueHardship : Prop) : Prop :=
  qualifyingInstalments ∧ reasonablyExpectedTaxLess ∧ ministerFindsUndueHardship

/-- I-3, s. 1051.2. Discretionary refund may cover all or part of the verified excess. -/
def section1051_2 (proposedRefund excess : Nat) : Prop :=
  proposedRefund ≤ excess

/-- I-3, s. 1051.3. Amount treated as paid after excluding amounts reasonably considered refunded under §1051.2. -/
def section1051_3 (provisionalAccount reasonablyRefunded : Nat) : Nat :=
  provisionalAccount - reasonablyRefunded

/-- I-3, s. 1052. Interest period runs from the latest applicable start day to refund or crediting day. -/
def section1052 (applicableStartDays : List Nat) (refundOrApplicationDay : Nat) : Nat × Nat :=
  (applicableStartDays.foldl max 0, refundOrApplicationDay)

/-- I-3, s. 1053. Option exercise branch for special overpayment timing under §1052. -/
def section1053 (overpaymentPortion attributableToLaterQualifyingOptionExercise : Prop) : Prop :=
  overpaymentPortion ∧ attributableToLaterQualifyingOptionExercise

/-- I-3, s. 1053.0.1. Counterfactual tax payable for §1052 interest where the qualified artwork inclusion applies. -/
def section1053_0_1 (taxAbsentArtInclusion : Nat) : Nat :=
  taxAbsentArtInclusion

/-- I-3, s. 1053.0.1.1. Interest begins on day 46 after filing the prescribed form and ends on refund or application. -/
def section1053_0_1_1 (filingDay refundOrApplicationDay : Nat) : Nat × Nat :=
  (filingDay + 46, refundOrApplicationDay)

/-- I-3, s. 1053.0.4. Special 2007 interest branch begins May 15, 2008 for timely application. -/
def section1053_0_4 (taxationYear applicationDate : Nat) : Prop :=
  taxationYear = 2007 ∧ applicationDate ≤ 20080630

/-- I-3, s. 1053.2. Qualified corporate overpayment branch for interest before the statutory return. -/
def section1053_2 (qualifiedCorporation refundOrApplicationUnder771_5_1 periodBeforeReturn : Prop) : Prop :=
  qualifiedCorporation ∧ refundOrApplicationUnder771_5_1 ∧ periodBeforeReturn

/-- I-3, s. 1054. Capital loss branch takes the lesser of the two verified statutory candidates. -/
def section1054 (statutoryLimit provedLoss : Nat) : Nat :=
  min statutoryLimit provedLoss

/-- I-3, s. 1055. First-year disposition and excess losses for the capital property branch. -/
def section1055 (graduatedRateEstate representativeDisposedInFirstYear lossesExceedGains : Prop) : Prop :=
  graduatedRateEstate ∧ representativeDisposedInFirstYear ∧ lossesExceedGains

/-- I-3, s. 1055.1. Graduated-rate estate, first-year right exercise or disposition and timely election. -/
def section1055_1 (graduatedRateEstate qualifyingRightExercisedOrDisposedInFirstYear properTimelyElection : Prop) : Prop :=
  graduatedRateEstate ∧ qualifyingRightExercisedOrDisposedInFirstYear ∧ properTimelyElection

/-- I-3, s. 1055.1.1. Substitute one-half for one-quarter when the specified §725.2 deduction applied in the year of death. -/
def section1055_1_1 (coveredAmount : Nat) : Nat × Nat :=
  (coveredAmount, 2)

/-- I-3, s. 1055.1.2. Covered representative payment deemed paid in the deceased taxpayer’s last taxation year. -/
def section1055_1_2 (graduatedRateEstate paymentOtherwiseDeductibleUnder78_1 timelyConditions : Prop) : Prop :=
  graduatedRateEstate ∧ paymentOtherwiseDeductibleUnder78_1 ∧ timelyConditions

/-- I-3, s. 1055.1.3. Repayment of qualifying benefits previously included by the deceased taxpayer. -/
def section1055_1_3 (graduatedRateEstate coveredBenefitRepaid previouslyIncludedInIncome : Prop) : Prop :=
  graduatedRateEstate ∧ coveredBenefitRepaid ∧ previouslyIncludedInIncome

/-- I-3, s. 1055.2. Corporate assignment or hypothec of a statutory claim does not bind the State. -/
def section1055_2 (corporateClaim assignmentOrHypothec : Prop) : Prop :=
  corporateClaim ∧ assignmentOrHypothec

/-- I-3, s. 1056.4. Application deadline is ten calendar years from the end of the applicable taxation year or fiscal period. -/
def section1056_4 (applicationDay tenYearDeadline : Nat) (prescribedElection : Prop) : Prop :=
  prescribedElection ∧ applicationDay ≤ tenYearDeadline

/-- I-3, s. 1056.4.0.1. Written and resident-at-relevant-time requirements with three calendar years after the filing-due date. -/
def section1056_4_0_1 (applicationDay threeYearDeadline : Nat) (written residentAtRelevantTime : Prop) : Prop :=
  written ∧ residentAtRelevantTime ∧ applicationDay ≤ threeYearDeadline

/-- I-3, s. 1056.4.1. Section 1121.12 allocation deemed a prescribed election. -/
def section1056_4_1 (allocationSource : String) : Prop :=
  allocationSource = "1121.12"

/-- I-3, s. 1056.5. Granted application triggers penalty determination and notice of assessment. -/
def section1056_5 (applicationUnder1056_4 granted : Prop) : Prop :=
  applicationUnder1056_4 ∧ granted

/-- I-3, s. 1056.6. One hundred dollars per complete month up to $5,000 for a granted application. -/
def section1056_6 (completeMonths : Nat) : Nat :=
  min 5000 (100 * completeMonths)

/-- I-3, s. 1056.7. Election or amended election deemed timely under the extension or amendment branch. -/
def section1056_7 (extensionOrPermissionToAmend electionOrAmendedElection : Prop) : Prop :=
  extensionOrPermissionToAmend ∧ electionOrAmendedElection

/-- I-3, s. 1056.8. Three ministerial decision branches requiring reassessment and redetermination. -/
def section1056_8 (extension amendmentPermission revocationPermission : Prop) : Prop :=
  extension ∨ amendmentPermission ∨ revocationPermission

end QuebecLaw.TaxationAct.Provisions7241To7440
