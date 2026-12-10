import Std

namespace QuebecLaw.FinancialDistribution.HistoricalDamageInsuranceTraining

/-- Archived D-9.2, r. 12 text. Independently verify applicability to the
relevant historical facts. Dates are Gregorian YYYYMMDD. -/
structure ArchivedApplicability where
  relevantDate : Nat
  onOrAfterArchiveTextDate : 20120901 ≤ relevantDate
  beforeReplacement : relevantDate < 20140219
  applicableTextIndependentlyVerified : Prop
  verified : applicableTextIndependentlyVerified

/-- Section 1. -/
def appliesToRepresentative (_scope : ArchivedApplicability)
    (amfCertificateAuthorizesDamageInsuranceOrClaimsAdjustment : Prop) : Prop :=
  amfCertificateAuthorizesDamageInsuranceOrClaimsAdjustment

/-- Section 2, whole-hour training. -/
def professionalDevelopmentUnits (_scope : ArchivedApplicability)
    (recognizedHours : Nat) : Nat :=
  recognizedHours

/-- Sections 3–4. Revoked categories are excluded. -/
inductive RecognizedClass where
  | administration | insuranceTechniques | law | professionalDevelopment | compliance

def mustRecognizeTraining (_scope : ArchivedApplicability) (_class : RecognizedClass)
    (listedSubject deliveredUnderSection316Agreement : Prop) : Prop :=
  listedSubject ∧ deliveredUnderSection316Agreement

/-- Section 4.1. The total includes the specialist and compliance counts;
the other five units may be from any recognized class. -/
def fullPeriodPDUsSatisfied (_scope : ArchivedApplicability)
    (total qualifyingTechnicalAdministrativeOrLaw compliance : Nat) : Prop :=
  20 ≤ total ∧ 12 ≤ qualifyingTechnicalAdministrativeOrLaw ∧ 3 ≤ compliance

def newlyCertifiedPDURequirement (_scope : ArchivedApplicability)
    (completeCertifiedMonths : Nat) (heldCertificateLessThanSixMonths : Bool) : Nat :=
  if heldCertificateLessThanSixMonths then 0 else completeCertifiedMonths

def postExamExemptionApplies (_scope : ArchivedApplicability)
    (memberObtainedCertificateAfterPrescribedExams withinTwelveMonthsAfterExams : Prop) : Prop :=
  memberObtainedCertificateAfterPrescribedExams ∧ withinTwelveMonthsAfterExams

/-- Section 5. -/
def marketingActivityCannotCount (_scope : ArchivedApplicability)
    (promotesInsurerProduct motivatesRepresentativesToSellProduct : Prop) : Prop :=
  promotesInsurerProduct ∨ motivatesRepresentativesToSellProduct

/-- Section 6. -/
def chamberMayExcuseForSuperiorForce (_scope : ArchivedApplicability)
    (unableToComplyDueToSuperiorForce reliesOnlyOnExcludedLicenceOrDisciplineEvent : Prop) : Prop :=
  unableToComplyDueToSuperiorForce ∧ ¬ reliesOnlyOnExcludedLicenceOrDisciplineEvent

/-- Section 7. -/
def affectedRepresentativeMayParticipate (_scope : ArchivedApplicability)
    (chamberRecognizedTraining actsAsTrainerInstructorOrFacilitator : Prop) : Prop :=
  chamberRecognizedTraining ∧ ¬ actsAsTrainerInstructorOrFacilitator

/-- Section 8. -/
def carryForwardLimit (_scope : ArchivedApplicability) (excessPDUs : Nat) : Nat :=
  min excessPDUs 5

/-- Section 9. -/
def attestationRetentionComplies (_scope : ArchivedApplicability)
    (retainedDuringReferencePeriod retainedThroughFollowingYear : Prop) : Prop :=
  retainedDuringReferencePeriod ∧ retainedThroughFollowingYear

/-- Sections 10–12, dates in the calendar year following the period. -/
def attestationDeadline (_scope : ArchivedApplicability) (followingYear : Nat) : Nat :=
  followingYear * 10000 + 115

def defaultNoticeDate (_scope : ArchivedApplicability) (followingYear : Nat) : Nat :=
  followingYear * 10000 + 130

def cureDeadline (_scope : ArchivedApplicability) (followingYear : Nat) : Nat :=
  followingYear * 10000 + 331

inductive Edition where
  | french | english

def cureClassCrossReference (_scope : ArchivedApplicability) : Edition → Nat
  | .french => 4
  | .english => 3

/-- Section 13. -/
def chamberMustIssueNonComplianceNotice (_scope : ArchivedApplicability)
    (curePeriodEnded requiredPDUsStillMissing : Prop) : Prop :=
  curePeriodEnded ∧ requiredPDUsStillMissing

/-- Section 14. -/
def chamberMustNotifyAuthority (_scope : ArchivedApplicability)
    (sentSection13Notice : Prop) : Prop :=
  sentSection13Notice

/-- Section 15. -/
def trainerPDUs (_scope : ArchivedApplicability) (assignedUnits : Nat)
    (otherwiseEligibleTrainer alreadyClaimedForActivity : Bool) : Nat :=
  if otherwiseEligibleTrainer && !alreadyClaimedForActivity then 2 * assignedUnits else 0

end QuebecLaw.FinancialDistribution.HistoricalDamageInsuranceTraining
