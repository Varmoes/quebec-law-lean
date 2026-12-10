namespace QuebecLaw.FinancialCooperatives.HistoricalSavingsAndCreditUnionsTariff

/-- Original O.C. 1703-91, s. 1. The four categories of formalities in the original schedule. -/
inductive FeeCategory where
  | incorporationAmalgamationWindingUpOrDissolution
  | amendmentOrUpdateOfArticles
  | incorporationCertificateCorrectionOrLocalAddressChange
  | registeredDocumentCopiesAttestationOrInspectorCertificate
  deriving DecidableEq

/-- Original O.C. 1703-91, s. 1. Historical amounts in Canadian dollars. -/
def originalFeeDollars : FeeCategory → Nat
  | .incorporationAmalgamationWindingUpOrDissolution => 200
  | .amendmentOrUpdateOfArticles => 100
  | .incorporationCertificateCorrectionOrLocalAddressChange => 50
  | .registeredDocumentCopiesAttestationOrInspectorCertificate => 30

/-- The original fee schedule was operative from commencement until the 1993 amendment. -/
def originalFeeVersionApplies
    (dateYYYYMMDD : Nat) (verifiedApplicableOriginalTariff : Prop) : Prop :=
  19920108 ≤ dateYYYYMMDD ∧ dateYYYYMMDD < 19930401 ∧ verifiedApplicableOriginalTariff

/-- Original O.C. 1703-91, s. 2. The fee becomes payable on applying for a covered formality. -/
def feeDueAtApplication (coveredApplicant coveredFormality applicationMade : Prop) : Prop :=
  coveredApplicant ∧ coveredFormality ∧ applicationMade

/-- Original O.C. 1703-91, s. 3. The fifteenth day after December 24, 1991. -/
def originalCommencementYYYYMMDD : Nat :=
  19920108

end QuebecLaw.FinancialCooperatives.HistoricalSavingsAndCreditUnionsTariff
