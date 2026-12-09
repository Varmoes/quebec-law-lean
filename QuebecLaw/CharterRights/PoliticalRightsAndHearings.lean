namespace QuebecLaw.CharterRights

def section21PetitionWithinScope
    (addressedToNationalAssembly seeksRedressOfGrievances : Bool) : Bool :=
  addressedToNationalAssembly && seeksRedressOfGrievances

def section22ElectionRightsApply (legallyCapable qualified : Bool) : Bool :=
  legallyCapable && qualified

inductive HearingSubject where
  | rightsAndObligations
  | meritsOfCharge
  | other
  deriving DecidableEq, Repr

structure HearingSafeguards where
  fullAndEqual : Bool
  fair : Bool
  independentTribunal : Bool
  impartialTribunal : Bool
  publicHearing : Bool

def section23MayOrderClosedHearing (interestsOfMorality interestsOfPublicOrder : Bool) : Bool :=
  interestsOfMorality || interestsOfPublicOrder

def section23SafeguardsMet (safeguards : HearingSafeguards)
    (orderedClosedHearingOnSection23Ground : Bool) : Bool :=
  safeguards.fullAndEqual && safeguards.fair && safeguards.independentTribunal &&
    safeguards.impartialTribunal &&
    (safeguards.publicHearing || orderedClosedHearingOnSection23Ground)

def section23HearingSubjectCovered (subject : HearingSubject) : Bool :=
  subject != .other

end QuebecLaw.CharterRights
