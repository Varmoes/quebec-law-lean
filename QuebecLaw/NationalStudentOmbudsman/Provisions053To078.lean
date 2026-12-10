namespace QuebecLaw.NationalStudentOmbudsman.Provisions053To078

/-- Verify the applicability of the 2026-06-11 archive edition. -/
structure Applicability where
  verifiedArchivedEdition : Prop

/-- Undertaking one of the acts named in §53 or §56 in accordance with the Act
is verified externally. This classification includes reporting, filing a
complaint, cooperating in processing and accompanying the reporter or complainant. -/
def participationImmunity (law : Applicability)
    (qualifyingParticipation goodFaith : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ qualifyingParticipation ∧ goodFaith

def officialActImmunity (law : Applicability)
    (coveredOmbudsmanOrStaff actingInFunctions goodFaith : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ coveredOmbudsmanOrStaff ∧ actingInFunctions ∧ goodFaith

/-- §54 distinguishes the full publication from a good-faith extract or summary. -/
def civilPublicationBar (law : Applicability)
    (coveredCompletePublication coveredExtractOrSummary goodFaith : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (coveredCompletePublication ∨ (coveredExtractOrSummary ∧ goodFaith))

/-- §55. Judicial review and injunction bar outside questions of jurisdiction. -/
def reviewOrInjunctionBar (law : Applicability)
    (coveredOmbudsmanOrStaff actingInFunctions qualifyingProceeding jurisdictionQuestion : Prop) :
    Prop :=
  law.verifiedArchivedEdition ∧ coveredOmbudsmanOrStaff ∧ actingInFunctions ∧
    qualifyingProceeding ∧ ¬ jurisdictionQuestion

/-- §56. Reprisals for protected participation and threats to dissuade participation. -/
def reprisalProhibited (law : Applicability)
    (actOfReprisal qualifyingParticipation goodFaith threatToDissuadeQualifyingGoodFaithAct : Prop) :
    Prop :=
  law.verifiedArchivedEdition ∧
    ((actOfReprisal ∧ qualifyingParticipation ∧ goodFaith) ∨ threatToDissuadeQualifyingGoodFaithAct)

def presumedReprisal (law : Applicability)
    (classifiedEmploymentMeasure classifiedDeprivationOrDifferentialTreatment
      suspendedOrExpelledReportingOrComplainingStudent : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (classifiedEmploymentMeasure ∨
    classifiedDeprivationOrDifferentialTreatment ∨ suspendedOrExpelledReportingOrComplainingStudent)

/-- §57. Timing and core required content of the complaint officer's annual report. -/
def officerReportComplies (law : Applicability)
    (sentToNationalBySep30 precedingSchoolYear regionalCountsAndNature
      durationAndCorrectiveFollowUp separateBullyingOrViolence
      distinctSexualViolenceReportsAndComplaints : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ sentToNationalBySep30 ∧ precedingSchoolYear ∧
    regionalCountsAndNature ∧ durationAndCorrectiveFollowUp ∧ separateBullyingOrViolence ∧
    distinctSexualViolenceReportsAndComplaints

def regionalInformationComplies (law : Applicability)
    (sentToNationalByOct31 sufficientForNationalReport : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ sentToNationalByOct31 ∧ sufficientForNationalReport

/-- §59. Core report contents and separate classifications are provided as facts. -/
def nationalReportComplies (law : Applicability)
    (sentToMinisterByDec31 precedingSchoolYear perRegionReporting separateBullyingOrViolence
      distinctSexualViolenceReportsAndComplaints separateRegionalObservationsAndIssues : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ sentToMinisterByDec31 ∧ precedingSchoolYear ∧ perRegionReporting ∧
    separateBullyingOrViolence ∧ distinctSexualViolenceReportsAndComplaints ∧
    separateRegionalObservationsAndIssues

def nationalReportTablingTimely (law : Applicability)
    (assemblySittingAtReceipt : Bool) (daysAfterReceipt daysAfterResumption : Nat) : Prop :=
  law.verifiedArchivedEdition ∧
    (if assemblySittingAtReceipt then daysAfterReceipt ≤ 30 else daysAfterResumption ≤ 30)

/-- §60. Collective recommendations made in the annual report. -/
def collectiveRecommendationPermitted (law : Applicability)
    (inAnnualReport aboutCoveredServices consideredUseful : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ inAnnualReport ∧ aboutCoveredServices ∧ consideredUseful

/-- §61. Conditions on any asset selected for complaint examination. -/
def informationAssetComplies (law : Applicability)
    (recordKeepingStandards capturesPrescribedInformation : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ recordKeepingStandards ∧ capturesPrescribedInformation

/-- §62. Complaints register and regulated form, content, access and preservation. -/
def complaintRegisterRegulatoryScope (law : Applicability)
    (use form content access preservation : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (use ∨ form ∨ content ∨ access ∨ preservation)

/-- §63. Minister determines the manner of application for other institutions. -/
def otherInstitutionRulesRequired (law : Applicability)
    (educationWithinMinisterialJurisdiction withinStatutoryExclusions : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ educationWithinMinisterialJurisdiction ∧ ¬ withinStatutoryExclusions

/-- §64. A school board is included with necessary adaptations. -/
def coveredSchoolServiceCentre (law : Applicability)
    (schoolServiceCentre schoolBoard : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolServiceCentre ∨ schoolBoard)

def fiscalYearEnd (law : Applicability) (month day : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ month = 3 ∧ day = 31

/-- §66. Conduct includes attempts. Reasons include compliance with the Act,
exercise of a right under it and reporting conduct that contravenes it. -/
def intimidationOrReprisalOffence (law : Applicability)
    (threatIntimidationReprisalOrAttempt becauseOfStatutorilyProtectedConduct : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ threatIntimidationReprisalOrAttempt ∧
    becauseOfStatutorilyProtectedConduct

/-- §67. Inspector hindrance or an attempt in the performance of duties. -/
def inspectorHindranceOffence (law : Applicability)
    (hindranceOrAttempt inspectorPerformingInspectionFunctions : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ hindranceOrAttempt ∧ inspectorPerformingInspectionFunctions

inductive FineProvision where
  | intimidationOrReprisal
  | inspectorHindrance

/-- Inclusive fine amounts in dollars. Offence and subsequent-offence status
are verified separately. -/
def fineRange (law : Applicability) (provision : FineProvision)
    (naturalPerson subsequentOffence : Bool) (amount : Nat) : Prop :=
  let (minimum, maximum) :=
    match provision, naturalPerson with
    | .intimidationOrReprisal, true => (2000, 20000)
    | .intimidationOrReprisal, false => (10000, 250000)
    | .inspectorHindrance, true => (500, 5000)
    | .inspectorHindrance, false => (1500, 15000)
  let multiplier := if subsequentOffence then 2 else 1
  law.verifiedArchivedEdition ∧ minimum * multiplier ≤ amount ∧ amount ≤ maximum * multiplier

end QuebecLaw.NationalStudentOmbudsman.Provisions053To078
