namespace QuebecLaw.OccupationalHealthAndSafety

inductive Section246ProsecutionInitiator where
  | attorneyGeneral
  | directorOfCriminalAndPenalProsecutions
  | other
  deriving Repr, DecidableEq

inductive Section246Proceeds where
  | fine
  | costsSentToCommissionWithDefendantsPlea
  | other
  deriving Repr, DecidableEq

def section246BelongToFund (proceeds : Section246Proceeds)
    (initiator : Section246ProsecutionInitiator) : Bool :=
  proceeds != .other && initiator == .other

def section247CommissionCollectsFromEmployers (costsAriseFromApplyingActOrRegulations : Bool) :
    Bool :=
  costsAriseFromApplyingActOrRegulations

def section247CompensationActCollectionPowersAndDutiesApply
    (collectionForCostsUnderSection247 : Bool) : Bool :=
  collectionForCostsUnderSection247

def section248CommissionReimbursementToRAMQ (disbursedForChapterVIII : Bool)
    (sumsDisbursed : Amount) : Option Amount :=
  if disbursedForChapterVIII then some sumsDisbursed else none

end QuebecLaw.OccupationalHealthAndSafety
