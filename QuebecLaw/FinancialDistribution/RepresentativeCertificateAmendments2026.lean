namespace QuebecLaw.FinancialDistribution.RepresentativeCertificateAmendments2026

/-- Section 8. Dates use the numeric encoding YYYYMMDD. Verify applicability
    of this version separately for a proceeding or transaction. -/
def commenced (date : Nat) : Prop := 20260916 ≤ date

/-- Sections 1 and 3. The amended work condition requires validity whenever
    the respective work condition applies. -/
def workConditionComplies (date : Nat) (conditionApplies valid : Prop) : Prop :=
  commenced date → conditionApplies → valid

inductive Edition where
  | french
  | english

inductive TrainingField where
  | damageInsurance
  | claimsAdjustment
  | mortgageBrokerage
  deriving DecidableEq

/-- Section 2. The published French and English lists differ in item 5. -/
def itemFiveField (edition : Edition) (field : TrainingField) : Prop :=
  field = .damageInsurance ∨ field = match edition with
    | .french => .claimsAdjustment
    | .english => .mortgageBrokerage

def itemFiveAttestation (date : Nat) (edition : Edition) (field : TrainingField)
    (recognized providerAgreement attestation : Prop) : Prop :=
  commenced date ∧ itemFiveField edition field ∧ recognized ∧ providerAgreement ∧ attestation

def minimumQualificationProcedure (date : Nat)
    (informationOnline examinationApplication completionEvidenceWithApplication : Prop) : Prop :=
  commenced date → informationOnline ∧ (examinationApplication → completionEvidenceWithApplication)

/-- Section 4, new section 53. The destination and source of any certificate
    or authorization and correspondence of sector are included in the facts. -/
def certificateRecognitionConditions (date : Nat)
    (otherCanadianJurisdiction trainingIfApplicable prescribedExams outsideQuebecExam
      proofToAuthority validEquivalentAuthorization certificateApplication : Prop) : Prop :=
  commenced date ∧ otherCanadianJurisdiction ∧ trainingIfApplicable ∧ prescribedExams ∧
    (outsideQuebecExam → proofToAuthority) ∧ validEquivalentAuthorization ∧ certificateApplication

/-- Section 4, new section 53.1. Counts qualifying months within the 36 months
    before the application established by the insurer's detailed attestation. -/
def insurerClaimsAdjusterConditions (date qualifyingMonths : Nat)
    (otherCanadianJurisdiction correspondingWork noRegulatorySupervision
      authorizedInsurer certificateApplication detailedAttestation prescribedExams : Prop) : Prop :=
  commenced date ∧ otherCanadianJurisdiction ∧ correspondingWork ∧ noRegulatorySupervision ∧
    authorizedInsurer ∧ certificateApplication ∧ detailedAttestation ∧
    24 ≤ qualifyingMonths ∧ prescribedExams

/-- Section 4, new section 53.2. Timeliness concerns the two incorporated
    conditions, while successful probation is a separate condition. -/
def formerAuthorizationCandidateConditions (date : Nat)
    (surrenderedOrNotRenewed learningAndExamsTimely applicationTimely successfulProbation : Prop) :
    Prop :=
  commenced date ∧ surrenderedOrNotRenewed ∧ learningAndExamsTimely ∧
    applicationTimely ∧ successfulProbation

/-- Section 5. The subject of the amended document requirement is probity. -/
def probityDocumentComplies (date : Nat) (requirementApplies concernsHonesty : Prop) : Prop :=
  commenced date → requirementApplies → concernsHonesty

/-- Section 6. The amended alternatives include the governing rules of operation. -/
def section57AuthorityOrRules (date : Nat) (authority rulesOfOperation : Prop) : Prop :=
  commenced date ∧ (authority ∨ rulesOfOperation)

/-- Section 7. The amended cross-reference reaches the fund claim eligibility
    and contribution regulation in addition to the existing rule. -/
def section65CrossReferenceApplies (date : Nat) (section65Applies : Prop) : Prop :=
  commenced date ∧ section65Applies

end QuebecLaw.FinancialDistribution.RepresentativeCertificateAmendments2026
