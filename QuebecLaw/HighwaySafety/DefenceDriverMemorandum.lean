namespace QuebecLaw.HighwaySafety.DefenceDriverMemorandum

inductive Issuer where
  | quebecSociete | canadianForcesEuropeCommander | other
  deriving DecidableEq

/-- Regulation section 1. The incorporated agreement concerns two licence issuers. -/
def incorporatedMemorandumScope (memorandumApplies : Prop) (issuer : Issuer) : Prop :=
  memorandumApplies ∧ issuer ≠ .other

/-- Article VII. The archive leaves signature dates blank. A date-specific application
requires verified signature and implementation, and the effect of any withdrawal. -/
def memorandumMayGovern (lastSignatureVerifiedAndReached implemented
    withdrawalEffective : Prop) (date : Nat) : Prop :=
  lastSignatureVerifiedAndReached ∧ implemented ∧ 19881001 ≤ date ∧ ¬ withdrawalEffective

def withdrawalWaitingPeriodMet (writtenNoticeBetweenParties : Prop)
    (daysAfterApplicableNoticeTrigger : Nat) : Prop :=
  writtenNoticeBetweenParties ∧ 90 ≤ daysAfterApplicableNoticeTrigger

inductive QuebecLicenceClass where
  | class42 | class54 | class55 | class56 | other
  deriving DecidableEq

/-- Article I. Class 42 and the historical motorcycle classes are separate alternatives. -/
def coveredQuebecLicence (issuedByQuebec vehicleMatchesClass42
    qualifyingMotorcycle : Prop) (grossKg : Nat) : QuebecLicenceClass → Prop
  | .class42 => issuedByQuebec ∧ vehicleMatchesClass42 ∧ grossKg < 11000
  | .class54 | .class55 | .class56 => issuedByQuebec ∧ qualifyingMotorcycle
  | .other => False

def licenceValid (expired revoked suspended : Prop) : Prop :=
  ¬ expired ∧ ¬ revoked ∧ ¬ suspended

def coveredCFELicence (underCommanderAuthority authorizesPrivateVehicle
    mopedOrMofaOnly : Prop) : Prop :=
  underCommanderAuthority ∧ authorizesPrivateVehicle ∧ ¬ mopedOrMofaOnly

/-- Article II. Comparable classes and prescribed payments apply in both directions. -/
def exchangeToQuebecWithoutExam (agreementGoverns settlesInQuebec validCFELicence
    comparableClasses prescribedPayments : Prop) : Prop :=
  agreementGoverns ∧ settlesInQuebec ∧ validCFELicence ∧ comparableClasses ∧ prescribedPayments

def exchangeToCFE (agreementGoverns quebecResident validQuebecLicence
    defencePostingOrTransferToFederalRepublicOfGermany comparableClasses prescribedFeePaid
    europeanDrivingExamsPassed : Prop) : Prop :=
  agreementGoverns ∧ quebecResident ∧ validQuebecLicence ∧
    defencePostingOrTransferToFederalRepublicOfGermany ∧ comparableClasses ∧
    prescribedFeePaid ∧ europeanDrivingExamsPassed

def exchangedLicenceMustBeReturned (agreementGoverns exchangedUnderAgreement : Prop) : Prop :=
  agreementGoverns ∧ exchangedUnderAgreement

def issuingAuthorityTransferConforms (validityVerified availableRequiredFieldsTransmitted :
    Prop) : Prop :=
  validityVerified ∧ availableRequiredFieldsTransmitted

def currentAuthorityMustUpdateRecord (agreementGoverns informationObtainedUnder2_4 : Prop) :
    Prop :=
  agreementGoverns ∧ informationObtainedUnder2_4

def mayReviseExchangedLicenceOrRequireExam (agreementGoverns issuedUnder2_1Or2_2
    informationUnder2_4EstablishesNeed : Prop) : Prop :=
  agreementGoverns ∧ issuedUnder2_1Or2_2 ∧ informationUnder2_4EstablishesNeed

inductive ListedHistoricalConviction where
  | impairedOperation237Or238
  | negligenceOrManslaughter203_204Or219
  | dangerousDriving233
  | fatalOrInjuryAccidentFailure236_1_a
  | impairedOperationOrControlCausingInjuryOrDeath239
  deriving DecidableEq

/-- Article III. Report to Québec is due within 30 days after departure. -/
def reportAfterDepartureRequired (agreementGoverns underCFECommand departedForQuebec
    licenceSuspendedOrRevokedForListedConviction : Prop) : Prop :=
  agreementGoverns ∧ underCFECommand ∧ departedForQuebec ∧
    licenceSuspendedOrRevokedForListedConviction

def reportAfterDepartureConforms (written containsName completeDriverRecord convictionRecord :
    Prop) (daysAfterDeparture : Nat) : Prop :=
  written ∧ containsName ∧ completeDriverRecord ∧ convictionRecord ∧ daysAfterDeparture ≤ 30

def remainingSuspensionDaysOnReturn (returnDateOrdinal endDateOrdinal : Nat) : Nat :=
  endDateOrdinal - returnDateOrdinal

def rightToObtainCFELicenceMustBeSuspended (agreementGoverns recordReceivedUnder2_4
    unexpiredQuebecSuspensionOrRevocation : Prop) : Prop :=
  agreementGoverns ∧ recordReceivedUnder2_4 ∧ unexpiredQuebecSuspensionOrRevocation

def cfeConvictionReportRequired (agreementGoverns temporarilyInCFE validQuebecLicence
    listedMilitaryTribunalConviction : Prop) : Prop :=
  agreementGoverns ∧ temporarilyInCFE ∧ validQuebecLicence ∧ listedMilitaryTribunalConviction

def quebecConvictionReportRequired (agreementGoverns temporarilyInQuebec validCFELicence
    listedCompetentQuebecCourtConviction : Prop) : Prop :=
  agreementGoverns ∧ temporarilyInQuebec ∧ validCFELicence ∧
    listedCompetentQuebecCourtConviction

def convictionReportConforms (nameAndAvailableParticulars offenceDateAndParticulars : Prop)
    (daysAfterConviction : Nat) : Prop :=
  nameAndAvailableParticulars ∧ offenceDateAndParticulars ∧ daysAfterConviction ≤ 30

/-- Article IV. Joint administration, necessary information and privacy requirements. -/
def administrativeMeasuresAuthorized (agreementGoverns jointAdministrators
    necessaryForImplementation : Prop) : Prop :=
  agreementGoverns ∧ jointAdministrators ∧ necessaryForImplementation

def informationExchangeConforms (toDesignatedCounterpart necessaryInformationOrDocuments
    accessAndConfidentialityLawCompliedWith : Prop) : Prop :=
  toDesignatedCounterpart ∧ necessaryInformationOrDocuments ∧
    accessAndConfidentialityLawCompliedWith

/-- Articles V–VI. Existing legal rules and other reciprocal agreements remain applicable. -/
def agreementPreservesExistingRules (agreementGoverns licenceLawOrOtherReciprocalAgreement :
    Prop) : Prop :=
  agreementGoverns ∧ licenceLawOrOtherReciprocalAgreement

def disputeResolutionConforms (agreementGoverns disputeBetweenParties
    sentToThirdParty : Prop) : Prop :=
  agreementGoverns ∧ disputeBetweenParties ∧ ¬ sentToThirdParty

inductive SanctionJurisdiction where
  | quebec | canadianForcesEurope
  deriving DecidableEq

inductive OffenceOrdinal where
  | first | second | thirdOrSubsequent
  deriving DecidableEq

/-- Appendix. Québec's ordinal uses its five-year window; the third-or-subsequent
tier is explicit in English. CFE's three rows refer to order 25-10. -/
def standardSanctionYears (jurisdiction : SanctionJurisdiction) : OffenceOrdinal → Nat
  | .first => 1
  | .second => 2
  | .thirdOrSubsequent => if jurisdiction == .quebec then 3 else 5

/-- Compute the Québec minimum in one legally normalized unit, supplied by the caller. -/
def quebecSanctionDuration (appendixDuration section242ProhibitionDuration : Nat) : Nat :=
  max appendixDuration section242ProhibitionDuration

end QuebecLaw.HighwaySafety.DefenceDriverMemorandum
