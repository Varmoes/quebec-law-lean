namespace QuebecLaw.LabourCode

/-- C-27, s. 101. The applicable T-15.1 rule is incorporated with necessary modifications. -/
structure GrievanceAwardEffects where
  appealAvailable : Bool
  bindsParties : Bool
  bindsEmployee : Bool
  adaptedSection51Applies : Bool
  deriving DecidableEq, Repr

def grievanceAwardEffects (employeeConcerned : Bool) : GrievanceAwardEffects :=
  ⟨false, true, employeeConcerned, true⟩

/-- C-27, s. 101.2. -/
def grievanceAwardFormCompliant (givesReasons written arbitratorSigned : Bool) : Bool :=
  givesReasons && written && arbitratorSigned

/-- C-27, s. 101.3. -/
def grievanceAdvisementSecrecyRequired
    (arbitratorOrAssessor beforeDateOfAward : Bool) : Bool :=
  arbitratorOrAssessor && beforeDateOfAward

/-- C-27, s. 101.5. The default clock starts at the last sitting's end or,
if there were no sittings, when advisement begins. -/
def grievanceAwardDeadline
    (defaultClockStartDay : Nat) (collectiveAgreementDeadlineDay : Option Nat)
    (extensionDays : Option Nat) (partiesConsentInWritingBeforeDefaultDeadline : Bool) : Nat :=
  match collectiveAgreementDeadlineDay with
  | some day => day
  | none =>
    defaultClockStartDay + 90 +
      (if partiesConsentInWritingBeforeDefaultDeadline then extensionDays.getD 0 else 0)

def grievanceAwardTimely (awardDay deadlineDay : Nat) : Bool := awardDay ≤ deadlineDay

/-- C-27, s. 101.6. Both documents must qualify as duplicate originals or true copies. -/
def grievanceAwardDistributionCompliant
    (twoQualifyingDocumentsFiledWithMinister allPartiesSentCopyAtSameTime : Bool) : Bool :=
  twoQualifyingDocumentsFiledWithMinister && allPartiesSentCopyAtSameTime

/-- C-27, s. 101.7. A petition is required and the remedial order is discretionary. -/
def tribunalMayOrderGrievanceAwardCompletion
    (partyPetition awardTimely filingAndTransmissionCompliant : Bool) : Bool :=
  partyPetition && (!awardTimely || !filingAndTransmissionCompliant)

/-- C-27, s. 101.8. These are necessary conditions on arbitrator entitlement to fees and expenses. -/
def grievanceAwardFeeConditionsMet (awardTimely proofOfSendingToMinisterProducedToParties : Bool) :
    Bool :=
  awardTimely && proofOfSendingToMinisterProducedToParties

/-- C-27, s. 101.9. Retention runs from filing rather than rendition. -/
def grievanceAwardRecordRetentionYears : Nat := 2

def grievanceAwardRecordRetentionRequired (yearsSinceFiling : Nat) : Bool :=
  yearsSinceFiling < grievanceAwardRecordRetentionYears

/-- C-27, s. 102. This route excludes grievances and potential s. 107 disputes. -/
def section102DisagreementCovered
    (duringCollectiveAgreement isGrievance isPotentialSection107Dispute : Bool) : Bool :=
  duringCollectiveAgreement && !isGrievance && !isPotentialSection107Dispute

def section102SettlementMeetsAgreementRequirement
    (agreementProvidesForSettlement settledAsAndToExtentProvided : Bool) : Bool :=
  agreementProvidesForSettlement && settledAsAndToExtentProvided

def section102ImportsArbitrationRules (coveredDisagreement submittedToArbitration : Bool) : Bool :=
  coveredDisagreement && submittedToArbitration

/-- C-27, s. 103. Consultation attaches to the remuneration and expense regulation. -/
def remunerationRegulationProcedureMet (consultedStatutoryAdvisoryCommittee : Bool) : Bool :=
  consultedStatutoryAdvisoryCommittee

def governmentMayRegulateToImplementChapterIV (deemsRegulationNecessary : Bool) : Bool :=
  deemsRegulationNecessary

/-- C-27, s. 104. Publication is a necessary condition for commencement. -/
def arbitrationRegulationPublicationConditionMet (publishedInQuebecOfficialGazette : Bool) :
    Bool :=
  publishedInQuebecOfficialGazette

inductive Section105Occupation where
  | policeOfficer | firefighter | other
  deriving DecidableEq, Repr

/-- C-27, s. 105. Contracted fire protection deeming extends to firefighters only. -/
def section105StrikeProhibited (occupation : Section105Occupation)
    (directlyEmployedByMunicipalityOrBoard employedByQualifyingFireProtectionContractor : Bool) :
    Bool :=
  match occupation with
  | .policeOfficer => directlyEmployedByMunicipalityOrBoard
  | .firefighter =>
    directlyEmployedByMunicipalityOrBoard || employedByQualifyingFireProtectionContractor
  | .other => false

/-- C-27, s. 106. Both certification and acquisition of the s. 58 right are required. -/
def section106StrikeProhibited
    (associationOfAffectedEmployeesCertified rightToStrikeAcquiredUnder58 : Bool) : Bool :=
  !associationOfAffectedEmployeesCertified || !rightToStrikeAcquiredUnder58

/-- C-27, s. 107. Either a missing revision clause or failure of s. 106 bars
a strike during the collective agreement under this section. -/
def section107StrikeProhibited
    (duringCollectiveAgreement revisionByPartiesClause section106ConditionsMet : Bool) : Bool :=
  duringCollectiveAgreement && !(revisionByPartiesClause && section106ConditionsMet)

inductive Section108Conduct where
  | order | encourage | support | other
  deriving DecidableEq, Repr

/-- C-27, s. 108. The slowdown must be designed to limit production. -/
def section108SlowdownConductProhibited
    (employeeAssociationOrPersonActingForItOrEmployeeGroup slowdownDesignedToLimitProduction : Bool)
    (conduct : Section108Conduct) : Bool :=
  employeeAssociationOrPersonActingForItOrEmployeeGroup && slowdownDesignedToLimitProduction &&
    conduct != .other

end QuebecLaw.LabourCode
