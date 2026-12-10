namespace QuebecLaw.ProvincialElections.RecountCosts

/-- Section 1. Supply the legally applicable interpretation of the commencement language. -/
def proceedingCovered (verifiedRegulationApplies isProceeding qualifiesUnderApplicableWording :
    Prop) : Prop :=
  verifiedRegulationApplies ∧ isProceeding ∧ qualifiesUnderApplicableWording

/-- Section 2. Components of the archived definition of trial. -/
def trialComponents (verifiedRegulationApplies examinationAndDocuments followedByAddress
    examinedBallotsAndOtherBoxDocuments : Prop) : Prop :=
  verifiedRegulationApplies ∧ examinationAndDocuments ∧ followedByAddress ∧
    examinedBallotsAndOtherBoxDocuments

/-- Section 3. An objection to another party's application is included in a contest. -/
def objectionIncluded (verifiedRegulationApplies objectionToAnotherPartyApplication : Prop) :
    Prop :=
  verifiedRegulationApplies ∧ objectionToAnotherPartyApplication

/-- Section 4. An otherwise eligible exhibit or report cost is included absent a contrary order. -/
def evidenceCostIncluded (verifiedRegulationApplies eligibleEvidenceCost contraryJudicialOrder :
    Prop) : Prop :=
  verifiedRegulationApplies ∧ eligibleEvidenceCost ∧ ¬ contraryJudicialOrder

/-- Section 5. Multiple interlocutory applications in a single proceeding carry one fee. -/
def singleInterlocutoryFee (verifiedRegulationApplies sameProceeding : Prop)
    (applications feeCount : Nat) : Prop :=
  verifiedRegulationApplies ∧ sameProceeding ∧ 2 ≤ applications ∧ feeCount = 1

/-- Section 6. The court may grant a special fee in a major case. -/
def specialFeeAvailable (verifiedRegulationApplies majorCase onApplication onOwnMotion : Prop) :
    Prop :=
  verifiedRegulationApplies ∧ majorCase ∧ (onApplication ∨ onOwnMotion)

/-- Section 8. The exception reaches exactly one thousandth of votes cast. -/
def noCostsAgainstPetitioner (verifiedRegulationApplies secondCandidateOrAgent : Prop)
    (majority votesCast : Nat) : Prop :=
  verifiedRegulationApplies ∧ secondCandidateOrAgent ∧ 1000 * majority ≤ votesCast

/-- Section 7, subject to section 8. Addresses costs of the highest-vote candidate. -/
def petitionerBearsLeadingCandidateCosts
    (verifiedRegulationApplies resultsUnchanged secondCandidateOrAgent : Prop)
    (majority votesCast : Nat) : Prop :=
  verifiedRegulationApplies ∧ resultsUnchanged ∧
    ¬ noCostsAgainstPetitioner verifiedRegulationApplies secondCandidateOrAgent majority votesCast

/-- Section 9. Recovery follows the ordinary Court of Québec procedure. -/
def ordinaryRecoveryRoute (verifiedRegulationApplies costsAwarded followsOrdinaryQuebecCourtRoute :
    Prop) : Prop :=
  verifiedRegulationApplies ∧ costsAwarded ∧ followsOrdinaryQuebecCourtRoute

inductive AttorneyRole where
  | petitioner
  | respondent
  | candidate

/-- Section 10. Dollars by attorney role for an application settled before merits judgment. -/
def settlementFee
    (verifiedRegulationApplies filedAndSettledBeforeMerits : Prop)
    (role : AttorneyRole) (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ filedAndSettledBeforeMerits ∧
    dollars = match role with
      | .petitioner => 125
      | .respondent | .candidate => 75

/-- Section 11. Dollars by attorney role and attendance on uncontested judgment after trial. -/
def uncontestedMeritsFee
    (verifiedRegulationApplies uncontestedJudgmentAfterTrial : Prop)
    (role : AttorneyRole) (attendedTrial : Bool) (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ uncontestedJudgmentAfterTrial ∧
    dollars = match role with
      | .petitioner => 175
      | .respondent | .candidate => if attendedTrial then 100 else 50

/-- Section 12. The archived contested-merits tariff is $350. -/
def contestedMeritsFee (verifiedRegulationApplies contestedMeritsJudgment : Prop)
    (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ contestedMeritsJudgment ∧ dollars = 350

/-- Section 13. Separate tariff amounts for contested and terminating incidents.
    Any interaction of the two paragraphs is outside this model. -/
def contestedIncidentFee (verifiedRegulationApplies contestedIncident : Prop)
    (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ contestedIncident ∧ dollars = 50

def terminatingIncidentFee (verifiedRegulationApplies incidentEndsDispute : Prop)
    (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ incidentEndsDispute ∧ dollars = 140

/-- Section 14(1). Half-days counted here are additional to the initial day. -/
def additionalHearingFee (verifiedRegulationApplies caseLastsMoreThanOneDay : Prop)
    (additionalHalfDays dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ caseLastsMoreThanOneDay ∧ dollars = 50 * additionalHalfDays

/-- Section 14(2). Refusal to proceed on the scheduled day in the parties' presence. -/
def refusalToProceedFee (verifiedRegulationApplies dayFixedForHearing refusalInPartiesPresence :
    Prop) (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ dayFixedForHearing ∧ refusalInPartiesPresence ∧ dollars = 50

inductive RecountOfficer where
  | returningOfficer
  | electionClerk

/-- Section 15. Attendance tariff per half-day. -/
def attendanceFee (verifiedRegulationApplies attendsRecount : Prop) (officer : RecountOfficer)
    (halfDays dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ attendsRecount ∧
    dollars = halfDays * (match officer with
      | .returningOfficer => 50
      | .electionClerk => 25)

/-- Section 16. A qualifying article 179 conference takes place before the trial day. -/
def preTrialConferenceFee (verifiedRegulationApplies article179Conference beforeTrialDay : Prop)
    (dollars : Nat) : Prop :=
  verifiedRegulationApplies ∧ article179Conference ∧ beforeTrialDay ∧ dollars = 30

end QuebecLaw.ProvincialElections.RecountCosts
