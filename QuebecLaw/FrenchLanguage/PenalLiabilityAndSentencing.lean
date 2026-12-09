namespace QuebecLaw.FrenchLanguage

/-- Section 208. Amounts are in the same unit and are the fines for a natural person
    for the same offence. The input classifies the director or officer as covered. -/
def directorOrOfficerFineBounds
    (coveredDirectorOrOfficerCommittedOffence : Bool) (minimum maximum : Nat) :
    Option (Nat × Nat) :=
  if coveredDirectorOrOfficerCommittedOffence then some (2 * minimum, 2 * maximum) else none

/-- Section 208.0.1. The count is the number of legally relevant days on which
    the established offence occurs or continues. -/
def continuingLanguageOffenceCount (days : Nat) : Nat := days

/-- Section 208.1. Covers a school service centre board member or school board commissioner. -/
def schoolOfficeDisqualificationApplies
    (convictedUnderSection78_1Or78_2 judgmentFinal withinFiveYearsOfFinality : Bool) : Bool :=
  convictedUnderSection78_1Or78_2 && judgmentFinal && withinFiveYearsOfFinality

/-- Section 208.2. -/
def prosecutorMustGiveWrittenNoticeOfSchoolEmployeeConviction
    (employedBySchoolBody convictedUnderSection78_1Or78_2 judgmentFinal : Bool) : Bool :=
  employedBySchoolBody && convictedUnderSection78_1Or78_2 && judgmentFinal

def schoolBodyMustSuspendWithoutPayForSixMonths (receivedStatutoryWrittenNotice : Bool) : Bool :=
  receivedStatutoryWrittenNotice

inductive LanguageOffenceParticipation where
  | actOrOmissionForPurposeOfAssistance
  | advice
  | encouragement
  | incitement
  | other

/-- Section 208.3. Covers an offence under the Act or regulations. -/
def participantAlsoCommitsLanguageOffence
    (participation : LanguageOffenceParticipation) (underlyingLanguageOffence : Bool) : Bool :=
  underlyingLanguageOffence && match participation with
    | .other => false
    | _ => true

/-- Section 208.4. The actor must be that party's agent, mandatary or employee. -/
def offenceProvedAgainstPartyThroughRepresentative
    (proofOfOffenceByCoveredRepresentative partyProvedDueDiligence
      partyProvedAllNecessaryCompliancePrecautions : Bool) : Bool :=
  proofOfOffenceByCoveredRepresentative &&
    !(partyProvedDueDiligence && partyProvedAllNecessaryCompliancePrecautions)

inductive LanguageOrderSource where
  | section128_3
  | section177

/-- Section 208.4.1. The qualifying affiant is determined respectively under
    the second paragraph of section 156.14 or under section 165.9. -/
def languageOrderCopyProvesOrder
    (source : LanguageOrderSource) (affidavitAttestsExactCopy affiantCoveredBySection156_14
      affiantCoveredBySection165_9 contraryEvidence : Bool) : Bool :=
  affidavitAttestsExactCopy && !contraryEvidence && match source with
    | .section128_3 => affiantCoveredBySection156_14
    | .section177 => affiantCoveredBySection165_9

/-- Section 208.4.2. The underlying offence concerns the entity or a covered agent,
    mandatary or employee in the identified relationship to the director. -/
def languageOffencePresumedAgainstDirector
    (directorOfConcernedEntity qualifyingUnderlyingOffence directorProvedDueDiligence
      directorProvedAllNecessaryPreventivePrecautions : Bool) : Bool :=
  directorOfConcernedEntity && qualifyingUnderlyingOffence &&
    !(directorProvedDueDiligence && directorProvedAllNecessaryPreventivePrecautions)

def partnershipPartnerPresumedDirector
    (partner specialPartner contraryEvidenceOfManagementAppointment : Bool) : Bool :=
  partner && !specialPartner && !contraryEvidenceOfManagementAppointment

structure LanguagePenaltyAggravatingFactorReview where
  seriousnessOfHarmOrRiskToSafetyConsidered : Bool
  intentNegligenceOrRecklessnessConsidered : Bool
  foreseeabilityOrIgnoredWarningsConsidered : Bool
  concealmentOrFailureToMitigateConsidered : Bool
  intentToIncreaseRevenuesOrReduceExpensesConsidered : Bool
  capacityAndFailureToTakeReasonableMeasuresConsidered : Bool

/-- Section 208.4.3. This covers the listed factors, which are non-exhaustive. -/
def LanguagePenaltyAggravatingFactorReview.consideredStatutoryFactors
    (facts : LanguagePenaltyAggravatingFactorReview) : Bool :=
  facts.seriousnessOfHarmOrRiskToSafetyConsidered &&
    facts.intentNegligenceOrRecklessnessConsidered &&
    facts.foreseeabilityOrIgnoredWarningsConsidered &&
    facts.concealmentOrFailureToMitigateConsidered &&
    facts.intentToIncreaseRevenuesOrReduceExpensesConsidered &&
    facts.capacityAndFailureToTakeReasonableMeasuresConsidered

/-- Section 208.4.4. The cap is distinct from the maximum ordinary fine. -/
def additionalLanguageFineWithinStatutoryLimit
    (prosecutorAppliedWithStatementOfOffence : Bool) (fine financialBenefitRealized : Nat) :
    Bool :=
  prosecutorAppliedWithStatementOfOffence && decide (fine ≤ financialBenefitRealized)

/-- Section 208.4.5. This applies to a fine above the statutory minimum or
    the timing of payment, not reduction of the statutory minimum. -/
def judgeMayConsiderInabilityToPayLanguagePenalty
    (settingAboveMinimumFineOrPaymentDeadline inabilityProvedByShowingAssetsAndLiabilities :
      Bool) : Bool :=
  settingAboveMinimumFineOrPaymentDeadline && inabilityProvedByShowingAssetsAndLiabilities

inductive LanguageProsecutionLimitationClass where
  | ordinary
  | section78_1Or78_2

/-- Section 208.5. Calendar deadlines are supplied, including the absolute five-year cap. -/
def languageProsecutionWithinLimitation
    (category : LanguageProsecutionLimitationClass)
    (withinTwoYearsOfOffence withinOneYearOfProsecutorsKnowledge
      noMoreThanFiveYearsSinceOffence : Bool) : Bool :=
  match category with
  | .ordinary => withinTwoYearsOfOffence
  | .section78_1Or78_2 => withinOneYearOfProsecutorsKnowledge && noMoreThanFiveYearsSinceOffence

end QuebecLaw.FrenchLanguage
