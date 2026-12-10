namespace QuebecLaw.MiningTax.Provisions226To269

/-- Independently verify that the archived edition governs the facts. -/
structure Edition where
  applies : Prop

/-- I-0.4, s. 94. Subjects within the supplementary regulation-making power. -/
def supplementaryRegulationSubject
    (edition : Edition)
    (prescribesEvidenceOfAssessmentFacts prescribesMeasuresRequiredToApplyAct : Prop) : Prop :=
  edition.applies ∧ (prescribesEvidenceOfAssessmentFacts ∨ prescribesMeasuresRequiredToApplyAct)

/-- I-0.4, s. 94. Default commencement on Gazette publication,
    or on a later date specified by the regulation. Dates are valid YYYYMMDD codes. -/
def regulationCommencementMatches
    (edition : Edition) (publicationDate effectiveDate : Nat) (laterDate : Option Nat) : Prop :=
  edition.applies ∧ effectiveDate = max publicationDate (laterDate.getD publicationDate)

/-- I-0.4, s. 94. A published regulation can apply from the start of a fiscal year
    beginning in the calendar year in which the regulation was made if it so provides. -/
def regulationMayApplyFromFiscalYearStart
    (edition : Edition) (regulationPublished regulationProvidesForEarlierApplication : Prop)
    (yearMade fiscalYearStartCalendarYear : Nat) : Prop :=
  edition.applies ∧ regulationPublished ∧ regulationProvidesForEarlierApplication ∧
    fiscalYearStartCalendarYear = yearMade

/-- I-0.4, s. 96. The statute names the Minister of Revenue. The archived note records
    that the Minister of Finance exercises the functions under O.C. 1160-2025.
    Applicability of that assignment is verified separately. -/
def financeMinisterExercisesRevenueMinisterFunctions
    (edition : Edition) (assignmentUnderOrder1160Applies : Prop) : Prop :=
  edition.applies ∧ assignmentUnderOrder1160Applies

end QuebecLaw.MiningTax.Provisions226To269
