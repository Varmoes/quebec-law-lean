namespace QuebecLaw.ConstructionLabour

inductive SectorBargainingNoticeSender where
  | representativeAssociations | sectorBasedEmployersAssociation | other
  deriving DecidableEq, Repr

/-- R-20, s. 42. The deadline is the first day of the eighth month preceding expiry. -/
def sectorBargainingNoticeCompliant (sender : SectorBargainingNoticeSender)
    (addressedToProperCounterparty statesReadinessToNegotiate written
      representativeAssociationsFollowedProtocol otherAssociationsInformedWithoutDelay : Bool)
    (noticeDay eighthMonthDeadline : Nat) : Bool :=
  sender != .other && addressedToProperCounterparty && statesReadinessToNegotiate && written &&
    (sender != .representativeAssociations || representativeAssociationsFollowedProtocol) &&
    (noticeDay ≤ eighthMonthDeadline) && otherAssociationsInformedWithoutDelay

/-- R-20, s. 42.1. The right applies to bargaining and bargaining-structure sessions. -/
def sectorBargainingAssociationMayAttendAndSubmitProposals (representativeAssociation : Bool) :
    Bool :=
  representativeAssociation

/-- R-20, s. 42.2. Deadline supplied as the first day of the sixth month preceding expiry. -/
def sectorBargainingProposalsTransmissionCompliant
    (requiredAssociationsSentWrittenRequestsOffersAndProposalsOnAllNegotiableMatters : Bool)
    (transmissionDay sixthMonthDeadline : Nat) : Bool :=
  requiredAssociationsSentWrittenRequestsOffersAndProposalsOnAllNegotiableMatters &&
    (transmissionDay ≤ sixthMonthDeadline)

/-- R-20, s. 42.3. -/
def sectorNegotiationDutiesMet (beganWithAssociationsInAssignedRoles dispatch goodFaith : Bool) :
    Bool :=
  beganWithAssociationsInAssignedRoles && dispatch && goodFaith

def sectorNegotiationTribunalApplicationTimely (daysSinceAllegedFactsBecameKnown : Nat) : Bool :=
  daysSinceAllegedFactsBecameKnown ≤ 30

def sectorNegotiationTribunalDecisionAuthorized
    (section42_3Application tribunalDeterminesFairAndReasonableInCircumstances : Bool) : Bool :=
  section42_3Application && tribunalDeterminesFairAndReasonableInCircumstances

/-- R-20, ss. 43–43.3. Party request and own-initiative appointment are separate routes. -/
def ministerMustAppointSectorConciliator (duringNegotiations partyApplicationReceived : Bool) :
    Bool :=
  duringNegotiations && partyApplicationReceived

def sectorConciliationRequestSameDayNoticeMet (otherPartyNotifiedOnRequestDay : Bool) : Bool :=
  otherPartyNotifiedOnRequestDay

def ministerMayAppointSectorConciliatorOnOwnInitiative (duringNegotiations : Bool) : Bool :=
  duringNegotiations

def ministerMustNotifyPartiesOfOwnInitiativeConciliationAppointment
    (appointedConciliatorOnOwnInitiative : Bool) : Bool :=
  appointedConciliatorOnOwnInitiative

def sectorConciliationAttendanceRequired (partyConvenedByConciliator : Bool) : Bool :=
  partyConvenedByConciliator

def sectorConciliatorReportRequired (ministerRequestedReport : Bool) : Bool :=
  ministerRequestedReport

/-- R-20, ss. 43.4–43.6. Appointment and start are different events. -/
def ministerMustAppointSectorMediator (applicationByNegotiatingParty : Bool) : Bool :=
  applicationByNegotiatingParty

def sectorMediationStartTimely (startDay ninetiethDayBeforeExpiry : Nat) : Bool :=
  ninetiethDayBeforeExpiry ≤ startDay

def sectorMediationPeriodDays : Nat := 90

def sectorMediationAttendanceRequired (partyConvenedByMediator : Bool) : Bool :=
  partyConvenedByMediator

/-- Share represented as two counts on the same basis, preserving exact threshold comparisons. -/
structure BargainingRepresentativenessShare where
  represented : Nat
  total : Nat
  deriving DecidableEq, Repr

def BargainingRepresentativenessShare.exceedsHalf (share : BargainingRepresentativenessShare) :
    Bool :=
  (share.represented ≤ share.total) && (share.total < 2 * share.represented)

def BargainingRepresentativenessShare.atLeastHalf (share : BargainingRepresentativenessShare) :
    Bool :=
  (0 < share.total) && (share.represented ≤ share.total) &&
    (share.total ≤ 2 * share.represented)

/-- R-20, s. 43.7. The official versions differ at exactly 50 percent. -/
inductive MediationAgreementThresholdWording where
  | frenchMoreThanHalf | englishAtLeastHalf

def sectorMediationAgreementInPrincipleQualifies
    (wording : MediationAgreementThresholdWording)
    (sectorBasedEmployerAssociationAgrees : Bool) (numberOfRepresentativeAssociations : Nat)
    (combinedShare : BargainingRepresentativenessShare) : Bool :=
  sectorBasedEmployerAssociationAgrees && (3 ≤ numberOfRepresentativeAssociations) &&
    match wording with
    | .frenchMoreThanHalf => combinedShare.exceedsHalf
    | .englishAtLeastHalf => combinedShare.atLeastHalf

def sectorAgreementInPrincipleReportCompliant
    (recordedAndDeliveredUponAgreement toEachParty toMinister : Bool) : Bool :=
  recordedAndDeliveredUponAgreement && toEachParty && toMinister

def sectorMediationExpiryReportCompliant
    (givenToParties listsAgreedMatters statesAssociationPositionsOnOutstandingMatters
      copyAndCommentsSentToMinister : Bool) (daysFromMinisterTransmissionToPublication : Nat) :
    Bool :=
  givenToParties && listsAgreedMatters && statesAssociationPositionsOnOutstandingMatters &&
    copyAndCommentsSentToMinister && (daysFromMinisterTransmissionToPublication == 10)

/-- R-20, s. 44. The representative-association threshold is strictly greater than half. -/
def sectorSpecificAgreementQualificationMet
    (sectorBasedEmployerAssociationAgrees : Bool) (numberOfRepresentativeAssociations : Nat)
    (combinedShare : BargainingRepresentativenessShare) : Bool :=
  sectorBasedEmployerAssociationAgrees && (3 ≤ numberOfRepresentativeAssociations) &&
    combinedShare.exceedsHalf

def commonConditionsAgreementQualificationMet
    (employersAssociationAgrees : Bool)
    (numberOfRepresentativeAssociations numberOfMandatingSectorEmployersAssociations : Nat)
    (employeeAssociationsShare mandatingEmployerAssociationsShare :
      BargainingRepresentativenessShare) : Bool :=
  employersAssociationAgrees && (3 ≤ numberOfRepresentativeAssociations) &&
    employeeAssociationsShare.exceedsHalf && (2 ≤ numberOfMandatingSectorEmployersAssociations) &&
    mandatingEmployerAssociationsShare.exceedsHalf

inductive CommonConditionsClauseSource where
  | qualifyingNewAgreement | lastSectorAgreementUntilLawfulRenewalOrRevision
  deriving DecidableEq, Repr

def commonConditionsClauseSource (qualifyingNewCommonAgreement : Bool) :
    CommonConditionsClauseSource :=
  if qualifyingNewCommonAgreement then .qualifyingNewAgreement
  else .lastSectorAgreementUntilLawfulRenewalOrRevision

def commonAgreementStandaloneFilingUnder48Applies
    (qualifyingCommonAgreement sectorSpecificAgreementExists
      filedByEmployersAssociationOrRepresentativeSignatory : Bool) : Bool :=
  qualifyingCommonAgreement && !sectorSpecificAgreementExists &&
    filedByEmployersAssociationOrRepresentativeSignatory

/-- R-20, ss. 44.1–44.2. Only members voting in a secret ballot count toward this majority. -/
def representativeAssociationBargainingAuthorization
    (secretBallot : Bool) (favourable votesCast : Nat) : Bool :=
  secretBallot && ((⟨favourable, votesCast⟩ : BargainingRepresentativenessShare).exceedsHalf)

/-- This is the first twelve of the fifteen complete calendar months before the ballot month.
With age one denoting the immediately preceding month, the eligible ages are four through fifteen. -/
def sectorEmployerHoursInBallotReferenceWindow (completeMonthsBeforeBallot : Nat) : Bool :=
  (4 ≤ completeMonthsBeforeBallot) && (completeMonthsBeforeBallot ≤ 15)

def sectorEmployerEligibleForBargainingBallot
    (memberOfEmployersAssociation declaredSectorHoursInReportsInReferenceWindow : Bool) : Bool :=
  memberOfEmployersAssociation && declaredSectorHoursInReportsInReferenceWindow

def sectorEmployerBargainingAuthorization
    (secretBallot restrictedToEligibleEmployerElectorate : Bool)
    (majorityUnderConstitutionAndBylaws : Option Bool) (favourable votesCast : Nat) : Bool :=
  secretBallot && restrictedToEligibleEmployerElectorate &&
    majorityUnderConstitutionAndBylaws.getD
      ((⟨favourable, votesCast⟩ : BargainingRepresentativenessShare).exceedsHalf)

def commonAndSectorAgreementBallotStructureCompliant
    (singleBallotForBothAgreements holdsSeparateVoteForEach : Bool) : Bool :=
  !singleBallotForBothAgreements || holdsSeparateVoteForEach

/-- R-20, s. 44.3. The measured share uses the first twelve of fifteen complete
months preceding the twenty-first month, with the same window bounds as s. 44.1. -/
def sectorEmployerRepresentativenessShare
    (sectorHours wholeIndustryHours : Nat) : Option BargainingRepresentativenessShare :=
  if 0 < wholeIndustryHours && sectorHours ≤ wholeIndustryHours then
    some ⟨sectorHours, wholeIndustryHours⟩
  else none

def sectorEmployerRepresentativenessDeterminationMonthBeforeExpiry : Nat := 21

def sectorEmployerRepresentativenessCertificateEffectiveMonthBeforeExpiry : Nat := 20

end QuebecLaw.ConstructionLabour
