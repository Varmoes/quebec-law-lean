import Std.Internal.Rat

namespace QuebecLaw.AccessAndPrivacy.AccessFees

open Std.Internal (Rat)

inductive FeeSource where
  | scheduleOne | scheduleTwo | specialChapter
  deriving DecidableEq

def feeSource (specialChapter manualTranscription : Bool) : FeeSource :=
  if specialChapter then .specialChapter
  else if manualTranscription then .scheduleTwo else .scheduleOne

def regulationApplies (mayBeOfferedForSale : Prop) : Prop := ¬ mayBeOfferedForSale

def ordinaryExemptionCents : Nat := 975

def feeAfterExemption (accessRecognized specialChapter : Bool) (feeCents : Nat) : Nat :=
  if accessRecognized && !specialChapter then feeCents - ordinaryExemptionCents else feeCents

def thirdPartyFee (accessRecognized : Bool) (paidToThirdPartyCents : Nat) : Nat :=
  feeAfterExemption accessRecognized false paidToThirdPartyCents

def transmissionCostFee (accessRecognized : Bool) (disbursedCents : Nat) : Nat :=
  feeAfterExemption accessRecognized false disbursedCents

def depositAvailable (estimatedCents : Nat) : Prop := 10000 ≤ estimatedCents

def depositAmount (estimatedCents : Nat) : Rat := (Int.ofNat estimatedCents : Rat) / 2

inductive PaymentStage where
  | beforeTranscription | beforeReproduction | beforeTransmission | onDelivery
  deriving DecidableEq

def fullPaymentMayBeRequired (fixedFee : Prop) : PaymentStage → Prop
  | .beforeTranscription => False
  | .beforeReproduction | .beforeTransmission => fixedFee
  | .onDelivery => True

def computerizedSeriesFee (actualCents seconds : Nat) : Nat :=
  min actualCents (130 * seconds)

def roundingIncrementCents (indexedCents : Rat) : Option Nat :=
  if indexedCents ≤ 100 then some 1
  else if indexedCents ≤ 1000 then some 5
  else if indexedCents ≤ 5000 then some 25
  else none

def rateApplied (priorCents rateOfIncrease : Rat) : Rat :=
  priorCents * (1 + rateOfIncrease)

inductive HighwayRecord where
  | personalFile (holderRequestsOwnFile : Bool)
  | accidentReport

def highwayRecordFee : HighwayRecord → Nat
  | .personalFile true => 0
  | .personalFile false => 1575
  | .accidentReport => 2000

def postedLicenceListFee (names : Nat) : Nat := max 2500 names

def individualizedFileFee (files : Nat) : Nat :=
  5 * min files 50000 + min (files - 50000) 450000

def computerizedAggregateFee (seconds : Nat) (individualDataFiles : Option Nat) : Nat :=
  max 10000 (130 * seconds) + (individualDataFiles.map individualizedFileFee).getD 0

inductive MunicipalRecord where
  | incidentOrAccidentReport | plan | assessmentExtract (units : Nat)
  | byLaw (pages : Nat) | financialReport | taxpayerOrInhabitantList (names : Nat)
  | electorOrReferendumList (names : Nat) | otherPhotocopy (pages : Nat)
  | typewrittenOrHandwritten (pages : Nat)

def municipalRecordFee : MunicipalRecord → Nat
  | .incidentOrAccidentReport => 2000
  | .plan => 495
  | .assessmentExtract units => 57 * units
  | .byLaw pages => min 3500 (49 * pages)
  | .financialReport => 400
  | .taxpayerOrInhabitantList names | .electorOrReferendumList names => names
  | .otherPhotocopy pages => 49 * pages
  | .typewrittenOrHandwritten pages => 495 * pages

inductive RadiologicalFilm where
  | eightByTen | tenByTwelve | elevenByFourteen | fourteenByFourteen | fourteenBySeventeen

def filmMaterialFee : RadiologicalFilm → Nat
  | .eightByTen => 170
  | .tenByTwelve => 260
  | .elevenByFourteen => 340
  | .fourteenByFourteen => 415
  | .fourteenBySeventeen => 500

def filmReproductionAndDevelopmentFee : Nat := 400

inductive RegistrarRecord where
  | lettersPatent | supplementaryLettersPatent | articles | prospectusOrAnnualReport
  | certificate | licence | motionOrRegulation

def uncertifiedRegistrarCopyFee (_record : RegistrarRecord) : Nat := 1575

inductive RevokedInstrument where
  | insuranceApplication | automobileInformation | greatSealTariff

def revokedUnderScheduleIII : RevokedInstrument → Nat → Prop
  | .insuranceApplication, n => n = 320
  | .automobileInformation, n => 1 ≤ n ∧ n ≤ 3
  | .greatSealTariff, n => n = 2

inductive ReproductionMedium where
  | paperPage | photographicNegative | photoEightByTen | photoFiveBySeven | slide
  | planSquareMetre | videoThreeQuarter | videoHalf | videoQuarter60 | videoQuarter120
  | audioCassette | diskette | computerTape | microfilm16 | microfilm35 | sticker

structure ReproductionRate where
  baseCents : Nat
  recordingCentsPerHour : Nat

def scheduleOneRate : ReproductionMedium → ReproductionRate
  | .paperPage => ⟨49, 0⟩
  | .photographicNegative => ⟨975, 0⟩
  | .photoEightByTen => ⟨780, 0⟩
  | .photoFiveBySeven => ⟨595, 0⟩
  | .slide => ⟨205, 0⟩
  | .planSquareMetre => ⟨220, 0⟩
  | .videoThreeQuarter => ⟨7760, 8596⟩
  | .videoHalf => ⟨2975, 6983⟩
  | .videoQuarter60 => ⟨2150, 5457⟩
  | .videoQuarter120 => ⟨3900, 5457⟩
  | .audioCassette => ⟨1975, 5457⟩
  | .diskette => ⟨2000, 0⟩
  | .computerTape => ⟨7791, 0⟩
  | .microfilm16 => ⟨4975, 0⟩
  | .microfilm35 => ⟨7791, 0⟩
  | .sticker => ⟨12, 0⟩

def manualTranscriptionCentsPerHour : Nat := 3375

end QuebecLaw.AccessAndPrivacy.AccessFees
