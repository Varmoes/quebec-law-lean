namespace QuebecLaw.CivilProcedure

def article295OutsideCourtExaminationPermitted (courtGrantedLeave partiesAgreed : Bool) : Bool :=
  courtGrantedLeave || partiesAgreed

def article295DepositionHasInCourtEffect
    (examinationAuthorized allPartiesPresentOrDulyCalled recorded filed : Bool) : Bool :=
  examinationAuthorized && allPartiesPresentOrDulyCalled && recorded && filed

def article296CourtMayArrangeRemoteOrCommissionedExamination
    (attendancePreventedByIllnessOrDisability wouldAvoidUnnecessaryTravelFromRemoteLocation :
      Bool) : Bool :=
  attendancePreventedByIllnessOrDisability || wouldAvoidUnnecessaryTravelFromRemoteLocation

def article296RepresentativeNoticeCompliant
    (commissionerAdvisedInTime representativeDesignated noticeStatesDateAndPlace : Bool)
    (advanceNoticeDays : Nat) : Bool :=
  commissionerAdvisedInTime && representativeDesignated && noticeStatesDateAndPlace &&
    decide (5 ≤ advanceNoticeDays)

inductive ExternalExaminationObjection where
  | witnessCannotBeCompelled
  | fundamentalRights
  | substantialAndLegitimateInterest
  | other
  deriving DecidableEq, Repr

def article297WitnessMayRefrainFromAnswering (ground : ExternalExaminationObjection) : Bool :=
  ground != .other

inductive InterpreterJudicialDistrict where
  | abitibi
  | roberval
  | mingan
  | other
  deriving DecidableEq, Repr

def article298MinisterBearsInterpreterRemuneration (district : InterpreterJudicialDistrict)
    (partyIsJamesBayAndNorthernQuebecBeneficiary partyIsNortheasternQuebecBeneficiary : Bool) :
    Bool :=
  match district with
  | .abitibi | .roberval => partyIsJamesBayAndNorthernQuebecBeneficiary
  | .mingan => partyIsNortheasternQuebecBeneficiary
  | .other => false

inductive WitnessAccessibilityRoute where
  | outsideArticle
  | accessibleMeans
  | interpreterAtMinisterExpense
  deriving DecidableEq, Repr

def article299WitnessAccessibilityRoute
    (disabilityPreventsHearingOrSpeaking meansOfExpressionAvailable : Bool) :
    WitnessAccessibilityRoute :=
  if !disabilityPreventsHearingOrSpeaking then .outsideArticle
  else if meansOfExpressionAvailable then .accessibleMeans
  else .interpreterAtMinisterExpense

def article300PartySelectedSiteRecordingCompliant
    (officialStenographer agreedAppropriateRecordingEnsuringIntegrity : Bool) : Bool :=
  officialStenographer || agreedAppropriateRecordingEnsuringIntegrity

def article300FiledTranscriptCompliant (madeByOfficialStenographer : Bool) : Bool :=
  madeByOfficialStenographer

def article301TranscriptionRequiredOnAppeal (partyRequested judgeRequired : Bool) : Bool :=
  partyRequested || judgeRequired

def article301EachPartyAdvancesOwnWitnessTranscriptionCost (judgeRequired : Bool) : Bool :=
  judgeRequired

end QuebecLaw.CivilProcedure
