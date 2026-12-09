namespace QuebecLaw.PreliminaryProvisions

inductive CivilCodeSubject where
  | persons
  | relationsBetweenPersons
  | property
  deriving DecidableEq, Repr

structure CivilCodeScopeBasis where
  withinLetter : Bool
  withinSpirit : Bool
  withinObject : Bool

def civilCodeLaysDownJusCommune (basis : CivilCodeScopeBasis) : Bool :=
  basis.withinLetter || basis.withinSpirit || basis.withinObject

inductive OtherLawRelationship where
  | supplementsCivilCode
  | makesExceptionToCivilCode
  | neitherEstablished
  deriving DecidableEq, Repr

inductive ProcedureSubject where
  | privateDisputePreventionOrResolution (procedureDeterminedByParties : Bool)
  | courtProcedure
  | judgmentExecution
  | judicialSale
  | other
  deriving DecidableEq, Repr

def procedureCodeGoverns : ProcedureSubject → Bool
  | .privateDisputePreventionOrResolution determined => !determined
  | .courtProcedure | .judgmentExecution | .judicialSale => true
  | .other => false

def procedureCodeMaySupplementSilence
    (matterAddressedInCode otherLawSilent contextPermits : Bool) : Bool :=
  matterAddressedInCode && otherLawSilent && contextPermits

end QuebecLaw.PreliminaryProvisions
