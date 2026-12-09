namespace QuebecLaw.Interpretation

def section1Applies (quebecParliamentStatute inconsistentWithObjectContextOrProvision : Bool) :
    Bool :=
  quebecParliamentStatute && !inconsistentWithObjectContextOrProvision

def section5CommencementDay (sanctionDay : Nat) (dayOtherwiseProvided : Option Nat) : Nat :=
  dayOtherwiseProvided.getD (sanctionDay + 30)

inductive DisallowanceAnnouncement where
  | proclamation
  | speechToNationalAssembly
  | messageToNationalAssembly
  | other
  deriving DecidableEq, Repr

def section6DisallowanceTakesEffect
    (disallowedWithinYearOfGovernorGeneralReceipt : Bool) (form : DisallowanceAnnouncement)
    (announcementDay : Nat) : Option Nat :=
  if disallowedWithinYearOfGovernorGeneralReceipt && form != .other then
    some announcementDay
  else none

def section7SameSessionDoesNotBarChange (changingInstrumentIsStatute sameSession : Bool) :
    Bool :=
  changingInstrumentIsStatute && sameSession

def section8PriorProvisionRemainsInForce
    (repealedAndReplaced replacementInForceUnderRepealingStatute : Bool) : Bool :=
  repealedAndReplaced && !replacementInForceUnderRepealingStatute

def section9EarlierEnactmentRevives
    (repealOfRepealingEnactment parliamentExpressedIntentToRevive : Bool) : Bool :=
  repealOfRepealingEnactment && parliamentExpressedIntentToRevive

inductive CompiledProvisionChange where
  | repeal
  | replacement
  | amendment
  deriving DecidableEq, Repr

def section10ReproducedProvisionChange
    (compilationProvisionReproducesEnactment : Bool) (change : CompiledProvisionChange) :
    Option CompiledProvisionChange :=
  if compilationProvisionReproducesEnactment then some change else none

end QuebecLaw.Interpretation
