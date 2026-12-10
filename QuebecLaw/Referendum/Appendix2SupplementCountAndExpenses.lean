import QuebecLaw.Referendum.Appendix2Positions089To176

namespace QuebecLaw.Referendum.Appendix2SupplementCountAndExpenses

open Appendix2Positions089To176 (Applicability)

/-- Destination section 359. No person can be compelled to disclose their referendum option. -/
def optionDisclosureProtected (facts : Applicability)
    (compelledToDiscloseOptionVotedFor : Prop) : Prop :=
  facts.verified ∧ ¬ compelledToDiscloseOptionVotedFor

/-- Destination section 360. At the applicable candidate reference, use official delegate. -/
def countRoleAdapted (facts : Applicability) (applicableClauseUsesOfficialDelegate : Prop) : Prop :=
  facts.verified ∧ applicableClauseUsesOfficialDelegate

/-- Destination section 364. The second paragraph's fourth and fifth subparagraphs
    refer to an option and to an option not submitted to the referendum, respectively. -/
def ballotOptionReferencesAdapted (facts : Applicability)
    (fourthSubparagraphRefersToOption fifthSubparagraphRefersToOptionNotSubmitted : Prop) : Prop :=
  facts.verified ∧ fourthSubparagraphRefersToOption ∧ fifthSubparagraphRefersToOptionNotSubmitted

/-- Destination section 366. English expressly says official delegate or representative.
    French substitutes the official delegate for the candidate in its applicable text. -/
def countObjectionActor (facts : Applicability)
    (officialDelegate verifiedApplicableRepresentative : Prop) : Prop :=
  facts.verified ∧ (officialDelegate ∨ verifiedApplicableRepresentative)

/-- Destination section 367. The first paragraph compares votes for the same option. -/
def sameOptionReferenceAdapted (facts : Applicability)
    (firstParagraphUsesSameOption : Prop) : Prop :=
  facts.verified ∧ firstParagraphUsesSameOption

/-- Destination section 368. Substitute the official delegate in the applicable clause. -/
def statementRoleAdapted (facts : Applicability) (applicableClauseUsesOfficialDelegate : Prop) : Prop :=
  facts.verified ∧ applicableClauseUsesOfficialDelegate

/-- Destination section 371. Official delegates receive addition notices and replace
    both candidates and mandataries in the attendance clause. Elector attendance is retained. -/
def additionNoticeToOfficialDelegates (facts : Applicability)
    (eachOfficialDelegateNotifiedOfTime : Prop) : Prop :=
  facts.verified ∧ eachOfficialDelegateNotifiedOfTime

def mayAttendAddition (facts : Applicability) (officialDelegate elector : Prop) : Prop :=
  facts.verified ∧ (officialDelegate ∨ elector)

/-- Destination section 372. Compile option totals and use adapted section 300
    for the second paragraph's cross-reference. -/
def votesAddedByOption (facts : Applicability)
    (totalsCompiledByOption externalCountUsesSection300 : Prop) : Prop :=
  facts.verified ∧ totalsCompiledByOption ∧ externalCountUsesSection300

/-- Destination section 375. Announce the option with the greatest vote total. -/
def leadingOptionAnnounced (facts : Applicability)
    (additionComplete highestTotalOptionAnnounced : Prop) : Prop :=
  facts.verified ∧ additionComplete ∧ highestTotalOptionAnnounced

/-- Destination section 377. If no timely recount application exists, declare the
    option with greatest votes and send the declaration to official delegates. -/
def referendumDeclarationIssued (facts : Applicability)
    (noTimelyRecountApplication declaredHighestTotalOption
      declarationSentToEachOfficialDelegate : Prop) : Prop :=
  facts.verified ∧ noTimelyRecountApplication ∧ declaredHighestTotalOption ∧
    declarationSentToEachOfficialDelegate

/-- Destination section 378. The complete return covers referendum proceedings. -/
def referendumProceedingsReturn (facts : Applicability)
    (completeReferendumReturnTransmittedToChiefElectoralOfficer : Prop) : Prop :=
  facts.verified ∧ completeReferendumReturnTransmittedToChiefElectoralOfficer

/-- Destination section 379. Contestation of the referendum changes the retention trigger. -/
def referendumRetentionTrigger (facts : Applicability)
    (referendumContested oneYearElapsedFromTransmission oneYearElapsedFromContestationDecision : Prop) : Prop :=
  facts.verified ∧ ((referendumContested ∧ oneYearElapsedFromContestationDecision) ∨
    (¬ referendumContested ∧ oneYearElapsedFromTransmission))

/-- Destination section 381. Publish a detailed referendum return after the referendum. -/
def detailedReferendumReturn (facts : Applicability)
    (afterReferendum detailedReturnMadePublic : Prop) : Prop :=
  facts.verified ∧ afterReferendum ∧ detailedReturnMadePublic

/-- Destination section 403. The regulated share is proportional to frequency of use
    in the referendum period. Multiply across to avoid introducing a rounding rule. -/
def regulatedMixedUseExpenseProportional (facts : Applicability)
    (usedBeforeAndDuringReferendumPeriod : Prop)
    (beforeUses periodUses totalCostCents regulatedCostCents : Nat) : Prop :=
  facts.verified ∧ usedBeforeAndDuringReferendumPeriod ∧
    0 < beforeUses ∧ 0 < periodUses ∧
    regulatedCostCents * (beforeUses + periodUses) = totalCostCents * periodUses

/-- Destination section 405. A national committee requires an official agent for
    regulated expenses. The chair appoints and notifies the Chief Electoral Officer. -/
def nationalCommitteeAgentRequirementsMet (facts : Applicability)
    (committeeIncursRegulatedExpenses officialAgentAppointed
      appointedByChair electoralOfficerNotified : Prop) : Prop :=
  facts.verified ∧ committeeIncursRegulatedExpenses ∧ officialAgentAppointed ∧
    appointedByChair ∧ electoralOfficerNotified

end QuebecLaw.Referendum.Appendix2SupplementCountAndExpenses
