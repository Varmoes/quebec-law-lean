namespace QuebecLaw.LegalAid.HistoricalNotarialTariff

/-- Clause 31. The historical legal regime date is distinct from the mandate assignment
date and the date on which a claim is adjudicated. -/
def historicalAgreementApplies (verifiedApplicableVersion : Prop)
    (regimeDate mandateAssigned : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20040429 ≤ regimeDate ∧ regimeDate < 20210915 ∧
    20020401 ≤ mandateAssigned

def originalEndDate : Nat := 20050331

/-- Clause 18. These are expressly included disbursements in the historical regime. -/
inductive ExpressDisbursement where
  | bailiffService | registeredMailNotification
  deriving DecidableEq

def expressDisbursementAllowed (historicalAgreementAppliesToMandate : Prop)
    (_kind : ExpressDisbursement) : Prop :=
  historicalAgreementAppliesToMandate

/-- Clause 19. Radius and travelled distance are different quantities. The special branch
requires the director general's approval and assignment justified by nature or complexity. -/
def reimbursableTravelKm (historical personalVehicle outsideRegistrationDivision
    authorizedSpecialAssignment : Bool) (officeRadiusKm actualTravelKm : Nat) : Option Nat :=
  if !historical || !personalVehicle || officeRadiusKm ≤ 25 then none
  else if outsideRegistrationDivision && !authorizedSpecialAssignment then
    some (min 200 actualTravelKm)
  else some actualTravelKm

def travelAndParkingAmount (treasuryTravelAmount actualParking totalActualExpense : Nat) : Nat :=
  min (treasuryTravelAmount + actualParking) totalActualExpense

/-- Clause 20. Services remain payable before qualifying notice is received. -/
def serviceRemunerableBeforeCessationNotice (historical cessationOrRenunciation
    qualifyingNoticeReceivedBeforeService : Prop) : Prop :=
  historical ∧ cessationOrRenunciation ∧ ¬ qualifyingNoticeReceivedBeforeService

/-- Clauses 21–22. Refusal notice and substantive grounds are distinct requirements. -/
def refusalNoticeConforms (historical written statesReasons : Prop) (daysFromReceipt : Nat) :
    Prop :=
  historical ∧ written ∧ statesReasons ∧ daysFromReceipt ≤ 30

def feeRefusalAuthorized (historical inconsistentWithActOrAgreement : Prop) : Prop :=
  historical ∧ inconsistentWithActOrAgreement

/-- Clause 23. Includes disagreements about submitted fee statements. -/
def agreementDispute (historical concernsInterpretationOrApplication : Prop) : Prop :=
  historical ∧ concernsInterpretationOrApplication

/-- Clause 24. Service within six months is required for disputed fees. -/
def disputeNoticeConforms (historical byNotary addressedToApplicableBody
    summarizesFacts statesRelief contestedFees withinSixMonthsOfTrigger : Prop) : Prop :=
  historical ∧ byNotary ∧ addressedToApplicableBody ∧ summarizesFacts ∧ statesRelief ∧
    (contestedFees → withinSixMonthsOfTrigger)

inductive ArbitrationTrigger where
  | dissatisfiedWithWrittenAnswer
  | noAnswerWithinThirtyDays
  deriving DecidableEq

/-- Clause 25. For an answer, count from its receipt; for silence, count from expiry of
the thirty-day response interval. The six-month calendar calculation is supplied. -/
def arbitrationReferralConforms (historical letterToChiefJudge requisiteCopySent
    withinSixMonthsOfApplicableTrigger : Prop) (_trigger : ArbitrationTrigger) : Prop :=
  historical ∧ letterToChiefJudge ∧ requisiteCopySent ∧ withinSixMonthsOfApplicableTrigger

def silencePermitsArbitration (noAnswerSentWithinThirtyDays : Prop)
    (daysSinceDisputeNotice : Nat) : Prop :=
  noAnswerSentWithinThirtyDays ∧ 30 ≤ daysSinceDisputeNotice

/-- Clause 26. A Court of Québec judge is designated by the proper chief or associate chief. -/
def arbitratorDesignationConforms (historical courtOfQuebecJudge designatedByAuthorizedHead :
    Prop) : Prop :=
  historical ∧ courtOfQuebecJudge ∧ designatedByAuthorizedHead

/-- Clause 27. A covered dispute is within exclusive arbitral jurisdiction. -/
def arbitralJurisdictionExclusive (historical coveredAgreementDispute : Prop) : Prop :=
  historical ∧ coveredAgreementDispute

def arbitralOrderAllowed (historical equitableWithinDispute amendsAgreement : Prop) : Prop :=
  historical ∧ equitableWithinDispute ∧ ¬ amendsAgreement

def arbitralAwardFinalAndBinding (historical validAward : Prop) : Prop :=
  historical ∧ validAward

/-- Clause 28. Interim award power is exercisable at any time within the arbitration. -/
def interimAwardAuthorized (historical authorizedArbitrator : Prop) : Prop :=
  historical ∧ authorizedArbitrator

inductive RecordingFeePayer where
  | regionalCentre | commission
  deriving DecidableEq

/-- Clause 29. When recording fees arise, the responsible body bears them. -/
def recordingFeePayer (historical recordingFeesIncurred commissionResponsible : Bool) :
    Option RecordingFeePayer :=
  if historical && recordingFeesIncurred then
    some (if commissionResponsible then .commission else .regionalCentre)
  else none

/-- Clause 30. Include all four award recipients. -/
def awardDistributionConforms (historical sentToRegionalCentre sentToCommission sentToNotary
    sentToChambre : Prop) : Prop :=
  historical ∧ sentToRegionalCentre ∧ sentToCommission ∧ sentToNotary ∧ sentToChambre

end QuebecLaw.LegalAid.HistoricalNotarialTariff
