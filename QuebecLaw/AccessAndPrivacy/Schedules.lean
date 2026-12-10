namespace QuebecLaw.AccessAndPrivacy.Schedules

inductive PreservedProvision where
  | referendumAppendixTwo (number : Nat)
  | indigenousEducationAct (number : Nat)
  | northernVillagesAct (number : Nat)
  deriving DecidableEq

def preservedUnderScheduleA : PreservedProvision → Prop
  | .referendumAppendixTwo n => (16 ≤ n ∧ n ≤ 18) ∨ (61 ≤ n ∧ n ≤ 155)
  | .indigenousEducationAct n => 624 ≤ n ∧ n ≤ 626
  | .northernVillagesAct n => 67 ≤ n ∧ n ≤ 75

structure OathCommitments where
  allegianceToEstablishedAuthority : Prop
  honestPerformance : Prop
  objectivePerformance : Prop
  impartialPerformance : Prop
  onlySalaryAndAuthorizedAllowances : Prop
  discretion : Prop

def oathContainsScheduleBCommitments (oath : OathCommitments) : Prop :=
  oath.allegianceToEstablishedAuthority ∧ oath.honestPerformance ∧
  oath.objectivePerformance ∧ oath.impartialPerformance ∧
  oath.onlySalaryAndAuthorizedAllowances ∧ oath.discretion

inductive ConsolidationStage where
  | initial | january1984 | july1984 | september1985 | march1986

inductive OriginalProvision where
  | numberedSection (number : Nat)
  | scheduleA
  deriving DecidableEq

def historicalRepealScope : ConsolidationStage → OriginalProvision → Prop
  | .initial, .numberedSection n => n ≠ 183
  | .initial, .scheduleA => True
  | .january1984, .numberedSection n => (155 ≤ n ∧ n ≤ 157) ∨ n = 168 ∨ n = 169 ∨ n = 178
  | .july1984, .numberedSection n =>
      (9 ≤ n ∧ n ≤ 15) ∨ (17 ≤ n ∧ n ≤ 68) ∨ (71 ≤ n ∧ n ≤ 102) ∨
      (122 ≤ n ∧ n ≤ 130) ∨ (132 ≤ n ∧ n ≤ 154) ∨ (158 ≤ n ∧ n ≤ 167) ∨
      (170 ≤ n ∧ n ≤ 173) ∨ (175 ≤ n ∧ n ≤ 177)
  | .july1984, .scheduleA => True
  | .september1985, .numberedSection n => n = 69 ∨ n = 70
  | .march1986, .numberedSection n => n = 16
  | _, .scheduleA => False

def repealedAtConsolidation (stage : ConsolidationStage) (provision : OriginalProvision)
    (inForceInRelevantOriginalVersion consolidationCommenced : Prop) : Prop :=
  inForceInRelevantOriginalVersion ∧ consolidationCommenced ∧ historicalRepealScope stage provision

end QuebecLaw.AccessAndPrivacy.Schedules
