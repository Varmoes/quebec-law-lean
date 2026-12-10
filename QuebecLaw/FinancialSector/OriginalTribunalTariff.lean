namespace QuebecLaw.FinancialSector.OriginalTribunalTariff

inductive ApplicationKind where
  | underFormerSection93 | other
  deriving DecidableEq

def filingDutyCents : ApplicationKind → Nat
  | .underFormerSection93 => 50000
  | .other => 10000

def appealRecordChargeCents : Nat := 5000

inductive ServiceMethod where
  | byBailiff (tariffFeesAndExpensesCents : Nat)
  | byPublicNotice

def serviceChargeCents : ServiceMethod → Nat
  | .byBailiff expenses => 2000 + expenses
  | .byPublicNotice => 7500

def depositionChargeCents (amountUnderOrder2253_83 : Nat) : Nat :=
  amountUnderOrder2253_83

def witnessIndemnityCents (amountUnderWitnessRegulation : Nat) : Nat :=
  amountUnderWitnessRegulation

inductive ReproductionMedium where
  | photocopiedPage | printedPage | microfilmPage | microfichePage
  | produceNegative | photograph | slide | videocassette | audiocassette

def unitReproductionChargeCents : ReproductionMedium → Nat
  | .photocopiedPage | .printedPage | .microfilmPage | .microfichePage => 30
  | .produceNegative => 595
  | .photograph => 400
  | .slide => 120
  | .videocassette => 5000
  | .audiocassette => 1175

def audioRecordingCentsPerHour : Nat := 3325

def manualComputerizedTranscriptionCentsPerHour : Nat := 2000

def transmissionChargeCents (actualBoardExpenseCents : Nat) : Nat :=
  actualBoardExpenseCents

def thirdPartyDocumentChargeCents (actualPaymentCents : Nat) : Nat :=
  actualPaymentCents

def originalTariffChargeAfterExemptionCents (formerAgency : Bool) (otherwisePayableCents : Nat) :
    Nat :=
  if formerAgency then 0 else otherwisePayableCents

def originalTariffCommencementDate : Nat := 20040722

def originalTariffMayBeApplied (originalVersionGoverns : Prop) (date : Nat) : Prop :=
  originalVersionGoverns ∧ originalTariffCommencementDate ≤ date

end QuebecLaw.FinancialSector.OriginalTribunalTariff
