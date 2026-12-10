import Std

namespace QuebecLaw.HistoricalMunicipalRetirement.Provisions001To065

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedHistoricalTextForEvent : Prop
  verifiedHistoricalApplicabilityOrSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedHistoricalTextForEvent ∧ a.verifiedHistoricalApplicabilityOrSaving

/-- Section 1. A fraction of a credited year counts as a complete year, using cumulative whole months of verified service. -/
def creditedServiceWholeYears (a : Applicability) (creditedMonths statutoryYears : Nat) : Prop :=
  a.verified ∧ (statutoryYears = (creditedMonths + 11) / 12)

/-- Section 2. General retirement plan for municipal council members established from January 1, 1975. -/
def establishedGeneralPlan (a : Applicability) (dateKey : Nat) (localCouncilMember : Prop) : Prop :=
  a.verified ∧ (19750101 ≤ dateKey ∧ localCouncilMember)

/-- Section 9. Retraite Québec administers the general plan. -/
def generalPlanAdministrator (a : Applicability) (administratorIsRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (administratorIsRetraiteQuebec)

/-- Section 10. Pay sums into Caisse except amount needed immediately under Act. -/
def depositGeneralPlanFunds (a : Applicability) (sumReceivedUnderAct immediatelyNeededForPayments depositedAtCaisse : Prop) : Prop :=
  a.verified ∧ (sumReceivedUnderAct ∧ ¬ immediatelyNeededForPayments → depositedAtCaisse)

/-- Section 11. General allocation standards prescribed by Retraite Québec for Caisse consideration. -/
def planInvestmentAllocationStandards (a : Applicability) (fundsUnderSection10 standardsPrescribedByRetraiteQuebec takenIntoAccountByCaisse : Prop) : Prop :=
  a.verified ∧ (fundsUnderSection10 → standardsPrescribedByRetraiteQuebec ∧ takenIntoAccountByCaisse)

/-- Section 12. Caisse submits annual report and Retraite Québec communicates it. -/
def generalFundAnnualReport (a : Applicability) (annualFundReportToRetraiteQuebec reportCommunicatedToMunicipalities : Prop) : Prop :=
  a.verified ∧ (annualFundReportToRetraiteQuebec ∧ reportCommunicatedToMunicipalities)

/-- Section 23. Ordinary statutory vesting after eight credited years. -/
def ordinaryPensionVesting (a : Applicability) (creditedYears : Nat) : Prop :=
  a.verified ∧ (8 ≤ creditedYears)

/-- Section 24. Pension calculation considers participant and municipal contributions, transfers, redemptions and interest. -/
def generalPlanPensionInputs (a : Applicability) (participantContributions municipalityContributions transferAndRedemptionAmounts prescribedInterest regulatoryTerms : Prop) : Prop :=
  a.verified ∧ (participantContributions ∧ municipalityContributions ∧ transferAndRedemptionAmounts ∧ prescribedInterest ∧ regulatoryTerms)

/-- Section 25. Ordinary commencement upon application after age 60 and leaving council, or indicated later date. -/
def ordinaryPensionPayableDate (a : Applicability) (age applicationReceipt indicatedStart actualStart : Nat) (memberOfCouncil laterDateIndicated : Prop) : Prop :=
  a.verified ∧ (60 ≤ age ∧ ¬ memberOfCouncil ∧ ((laterDateIndicated ∧ applicationReceipt < indicatedStart ∧ actualStart = indicatedStart) ∨ (¬ laterDateIndicated ∧ actualStart = applicationReceipt)))

/-- Section 26. Lifetime pension paid monthly in arrears or in prescribed manner. -/
def lifetimePensionPayment (a : Applicability) (lifetime monthlyArrears otherPrescribedManner : Prop) : Prop :=
  a.verified ∧ (lifetime ∧ (monthlyArrears ∨ otherPrescribedManner))

/-- Section 27. Death before fifteen years of receipt triggers guarantee, with married or civil union spouse priority. -/
def pensionerGuaranteedPeriodDeath (a : Applicability) (elapsedReceiptMonths : Nat) (pensionerDied eligibleMarriedOrCivilUnionSpouse heirs spouseExists : Prop) : Prop :=
  a.verified ∧ (pensionerDied ∧ elapsedReceiptMonths < 180 ∧ (eligibleMarriedOrCivilUnionSpouse ∨ (heirs ∧ ¬ spouseExists)))

/-- Section 28. Application-based refund with prescribed interest on leaving council before entitlement. -/
def refundBeforeVesting (a : Applicability) (ceasedCouncilMembership pensionRightAcquired applied : Prop) : Prop :=
  a.verified ∧ (ceasedCouncilMembership ∧ ¬ pensionRightAcquired ∧ applied)

/-- Section 30. Survivor or heirs route upon death at age 60 or later after vesting and before payment. -/
def deathAfterAge60BeforeCommencement (a : Applicability) (age : Nat) (died pensionRightAcquired pensionAlreadyPayable qualifiedRecipient : Prop) : Prop :=
  a.verified ∧ (60 ≤ age ∧ died ∧ pensionRightAcquired ∧ ¬ pensionAlreadyPayable ∧ qualifiedRecipient)

/-- Section 30.1. Lump sum principal equals accumulated account on vested participant’s death before 60. -/
def deathBeforeAge60AfterVesting (a : Applicability) (age accumulatedAccount lumpSumPrincipal : Nat) (died pensionRightAcquired qualifiedRecipient : Prop) : Prop :=
  a.verified ∧ (age < 60 ∧ died ∧ pensionRightAcquired ∧ qualifiedRecipient ∧ lumpSumPrincipal = accumulatedAccount)

/-- Section 31. Act benefits are unassignable and unseizable. -/
def generalBenefitsProtected (a : Applicability) (payableUnderAct unassignable unseizable : Prop) : Prop :=
  a.verified ∧ (payableUnderAct → unassignable ∧ unseizable)

/-- Section 32. Pay covered reimbursement no later than 180th day after application receipt. -/
def reimbursementPaymentDeadline (a : Applicability) (daysFromReceipt : Nat) (entitled prescribedApplication receivedByRetraiteQuebec paid : Prop) : Prop :=
  a.verified ∧ (entitled ∧ prescribedApplication ∧ receivedByRetraiteQuebec → paid ∧ daysFromReceipt ≤ 180)

/-- Section 41.4. Accrued-benefit statement upon application after covered family proceeding starts. -/
def familyProceedingBenefitStatement (a : Applicability) (qualifyingProceedingIntroduced memberOrFormerMemberAndSpouse prescribedApplication : Prop) : Prop :=
  a.verified ∧ (qualifyingProceedingIntroduced ∧ memberOrFormerMemberAndSpouse ∧ prescribedApplication)

/-- Section 41.5. Accrued benefits established under prescribed partition or assignment rules. -/
def benefitValuationForPartition (a : Applicability) (forPartitionOrAssignment usesRegulatoryRules : Prop) : Prop :=
  a.verified ∧ (forPartitionOrAssignment → usesRegulatoryRules)

/-- Section 41.6. Retraite Québec pays sums awarded to spouse on prescribed application. -/
def payFamilyPartitionSums (a : Applicability) (amountAwardedToSpouse prescribedApplication paidByRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (amountAwardedToSpouse ∧ prescribedApplication → paidByRetraiteQuebec)

/-- Section 41.7. Spouse partition sums, interest and benefits created with them protected. -/
def partitionFundsProtection (a : Applicability) (spouseAmountInterestOrResultingBenefit inalienable unseizable : Prop) : Prop :=
  a.verified ∧ (spouseAmountInterestOrResultingBenefit → inalienable ∧ unseizable)

/-- Section 41.8. Reduce or adjust subsequent payments following spousal partition under regulations. -/
def adjustAccruedBenefitAfterSpousalPayment (a : Applicability) (spouseAwardPaid payableByReasonOfMembership adjustedInPrescribedManner : Prop) : Prop :=
  a.verified ∧ (spouseAwardPaid ∧ payableByReasonOfMembership → adjustedInPrescribedManner)

/-- Section 41.9. Covered partition extinguishes other spousal benefits unless spouses resume living together. -/
def partitionExtinguishesOtherSpouseClaims (a : Applicability) (separationFromBedAndBoard accruedBenefitIncluded familyPatrimonyPartitionObtained resumedCohabitation : Prop) : Prop :=
  a.verified ∧ (separationFromBedAndBoard ∧ accruedBenefitIncluded ∧ familyPatrimonyPartitionObtained ∧ ¬ resumedCohabitation)

/-- Section 42. Regulations take effect upon Gazette publication or prescribed later date. Archived repealed subparagraphs excluded. -/
def regulationCommencement (a : Applicability) (publicationDate effectDate : Nat) (publishedInGazette : Prop) : Prop :=
  a.verified ∧ (publishedInGazette ∧ publicationDate ≤ effectDate)

/-- Section 42.0.1. Continuation of general plan benefits through supplementary plan after fund exhaustion. -/
def supplementaryPaymentWhenFundExhausted (a : Applicability) (generalFundExhausted supplementaryEstablishedByGovernment sameTermsOfPayment : Prop) : Prop :=
  a.verified ∧ (generalFundExhausted ∧ supplementaryEstablishedByGovernment ∧ sameTermsOfPayment)

/-- Section 42.0.2. Retraite Québec administers supplementary benefits plan. -/
def supplementaryPlanAdministrator (a : Applicability) (administratorIsRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (administratorIsRetraiteQuebec)

/-- Section 42.1. Named municipal affairs portfolio administers Act. -/
def responsibleMinister (a : Applicability) (ministerOfNamedMunicipalAffairsPortfolio : Prop) : Prop :=
  a.verified ∧ (ministerOfNamedMunicipalAffairsPortfolio)

end QuebecLaw.HistoricalMunicipalRetirement.Provisions001To065
