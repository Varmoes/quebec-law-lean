namespace QuebecLaw.MiningAct

/-- Repeal schedule. The source provision must come from 1987, c. 64 as in force
    on March 1, 1989. The coming into force of the revised chapter is a legal finding. -/
def consolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedChapterInForce : Prop) (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedChapterInForce ∧
    (sectionNumber < 325 ∨ 327 < sectionNumber) ∧ sectionNumber ≠ 383

namespace HistoricalPowerDelegation

inductive Position
  | associateDeputyMinisterForEnergy
  | directorGeneralOfHydrocarbons
  | directorOfGasAndPetroleum
  | other

inductive Subject
  | petroleum | naturalGas | brine | undergroundReservoirs | other

/-- Former r. 0.2, s. 1. Signing follows the listed power with ministerial authority.
    The individual's office and limits of duties are independently verified. -/
def mayExerciseListedPowerAlone (verifiedVersionApplies departmentalPublicServant
    holdsListedPosition withinDuties exerciseOrSigningAuthorityAttached : Prop) : Prop :=
  verifiedVersionApplies ∧ departmentalPublicServant ∧ holdsListedPosition ∧
    withinDuties ∧ exerciseOrSigningAuthorityAttached

/-- Former r. 0.2, s. 2. This rule classifies the office and subject of the
    delegation. A valid power vested in the Minister is required independently. -/
def mayExerciseSubjectPower (position : Position) (subject : Subject)
    (verifiedVersionApplies powerVestedUnderMiningAct withinDuties : Prop) : Prop :=
  verifiedVersionApplies ∧ powerVestedUnderMiningAct ∧ withinDuties ∧
    (match position with | .other => False | _ => True) ∧
    (match subject with | .other => False | _ => True)

end HistoricalPowerDelegation
end QuebecLaw.MiningAct
