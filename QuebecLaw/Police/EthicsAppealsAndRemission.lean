namespace QuebecLaw.Police

def ethicsLeaveJudgmentStandsForInscription (leaveGranted : Bool) : Bool := leaveGranted

def ethicsAppealSuspendsDecision (appealPending provisionalExecutionOrdered : Bool) : Bool :=
  appealPending && !provisionalExecutionOrdered

def ethicsAppealHasPriority : Bool := true

def ethicsAppealMayAdmitNewEvidence (relevant useful : Bool) : Bool := relevant && useful

def ethicsAppealProtectiveOrderAvailable (judgeDeemsExpedientForPartiesRights : Bool) : Bool :=
  judgeDeemsExpedientForPartiesRights

def ethicsAppealAdaptedReferences : List (Nat × Option Nat) :=
  [(151, none), (229, none), (233, some 2), (235, none), (236, none)]

inductive EthicsAppealDisposition where
  | confirm | quashAndSubstitute
  deriving DecidableEq

def ethicsAppealAuthorizedDispositions : List EthicsAppealDisposition :=
  [.confirm, .quashAndSubstitute]

def ethicsAppealDecisionFinalAndWithoutAppeal : Bool := true

def ethicsAppealDecisionExecutoryDespiteContraryActOrAgreement : Bool := true

def ethicsAppealDecisionRevisionOrRevocationAvailable
    (newFactDiscovered mightPreviouslyHaveJustifiedDifferentDecision : Bool) : Bool :=
  newFactDiscovered && mightPreviouslyHaveJustifiedDifferentDecision

def ethicsChapterCourtRegulationAvailable
    (courtsOfJusticeActProcedure regulationNecessaryForChapter : Bool) : Bool :=
  courtsOfJusticeActProcedure && regulationNecessaryForChapter

structure EthicsRemissionAdmissibility where
  qualifyingEthicsPenaltyOrDisqualification : Bool
  dischargeOrDismissal : Bool
  waitingPeriodObserved : Bool
  complete : Bool
  disqualifyingConviction : Bool
  criminalProsecutionPending : Bool
  criminalAllegationInPriorYear : Bool
  ethicsProceedingPending : Bool
  underOtherEthicsPenalty : Bool

def ethicsRemissionAdmissible (facts : EthicsRemissionAdmissibility) : Bool :=
  facts.qualifyingEthicsPenaltyOrDisqualification && !facts.dischargeOrDismissal &&
    facts.waitingPeriodObserved && facts.complete && !facts.disqualifyingConviction &&
    !facts.criminalProsecutionPending && !facts.criminalAllegationInPriorYear &&
    !facts.ethicsProceedingPending && !facts.underOtherEthicsPenalty

inductive EthicsRemissionWaitingEvent where
  | reprimandEnforced | suspensionOrDemotionEnforced | formerOfficersDisqualificationEnded
  | newPenaltyEnforcedAfterRemission | firstApplicationDismissed
  deriving DecidableEq

def ethicsRemissionWaitingYearsForEvent : EthicsRemissionWaitingEvent → Nat
  | .reprimandEnforced => 2
  | .suspensionOrDemotionEnforced | .formerOfficersDisqualificationEnded |
    .newPenaltyEnforcedAfterRemission | .firstApplicationDismissed => 3

def simultaneousPoliceEthicsPenaltiesWaitingYears
    (eventForMostSeriousPenalty : EthicsRemissionWaitingEvent) : Nat :=
  ethicsRemissionWaitingYearsForEvent eventForMostSeriousPenalty

def ethicsRemissionRequiredIdentificationComplete (allTransgressionsAndPenalties applicableMeasures
    enforcingAndCurrentDirectors finalDecisionAuthorityAndReference : Bool) : Bool :=
  allTransgressionsAndPenalties && applicableMeasures && enforcingAndCurrentDirectors &&
    finalDecisionAuthorityAndReference

def ethicsRemissionCurrentDirectorResponseDays : Nat := 30

def ethicsRemissionCommissionerResponseDays : Nat := 15

inductive EthicsRemissionInitialDisposition where
  | reasonedInadmissibilityNotice | grantOfRight | tribunalAssessment | noModeSpecified
  deriving DecidableEq

def ethicsRemissionInitialDisposition (admissible firstApplication reprimand suspensionOrDemotion
    section234Measure commissionerObjects priorGrantOrDenial : Bool) :
    EthicsRemissionInitialDisposition :=
  if !admissible then .reasonedInadmissibilityNotice
  else if suspensionOrDemotion || section234Measure || commissionerObjects || priorGrantOrDenial then
    .tribunalAssessment
  else if firstApplication && reprimand then .grantOfRight
  else .noModeSpecified

def ethicsRemissionMustGatherObservations (newApplicationForSameTransgression
    priorRemissionAndLaterPenalty : Bool) : Bool :=
  newApplicationForSameTransgression || priorRemissionAndLaterPenalty

def ethicsRemissionHearingUsesSubdivision2 : Bool := false

def ethicsRemissionHearingBylawMustBeSubmittedForGovernmentApproval : Bool := true

def ethicsRemissionCertificateRequired (remissionGranted remissionRevoked : Bool) : Bool :=
  remissionGranted || remissionRevoked

def remittedEthicsTransgressionMayBeInvoked (remissionRevoked tribunalImposedNewPenalty : Bool) :
    Bool :=
  remissionRevoked || tribunalImposedNewPenalty

def ethicsRemissionTribunalDecisionAppealable : Bool := false

def deniedEthicsRemissionReviewAvailable (policeOfficerDenied newFactCouldWarrantFavourableDecision :
    Bool) : Bool :=
  policeOfficerDenied && newFactCouldWarrantFavourableDecision

def grantedEthicsRemissionReviewAvailable (commissionerRequested newFactWarrantsRevocation :
    Bool) : Bool :=
  commissionerRequested && newFactWarrantsRevocation

end QuebecLaw.Police
