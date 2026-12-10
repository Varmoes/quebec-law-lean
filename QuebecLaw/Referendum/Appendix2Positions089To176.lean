import Std

namespace QuebecLaw.Referendum.Appendix2Positions089To176

/-- Application requires the governing historical text and compatibility under C-64.1, ss. 44–45. -/
structure Applicability where
  historicalElectionActTextVerified : Prop
  appendixAndSections44And45Apply : Prop
  noOverridingReferendumRule : Prop

def Applicability.verified (facts : Applicability) : Prop :=
  facts.historicalElectionActTextVerified ∧ facts.appendixAndSections44And45Apply ∧
    facts.noOverridingReferendumRule

/-- Destination s. 274. The returning officer must preserve list confidentiality. -/
def detentionElectorListProtected (facts : Applicability)
    (confidentialityMaintainedByReturningOfficer : Prop) : Prop :=
  facts.verified ∧ confidentialityMaintainedByReturningOfficer

/-- Destination s. 278. The package and instructions are supplied to the deputy. -/
def detentionPollKit (facts : Applicability)
    (sealedBallotBoxWithBallotsListPollBookAndMaterials instructionsGiven : Prop) : Prop :=
  facts.verified ∧ sealedBallotBoxWithBallotsListPollBookAndMaterials ∧ instructionsGiven

/-- Destination s. 282. The adapted cross-reference governs the count. -/
def detentionPollCount (facts : Applicability) (countUsesSection272 : Prop) : Prop :=
  facts.verified ∧ countUsesSection272

/-- Destination s. 300. Place and time are fixed by the chief electoral officer. -/
def externalElectorCount (facts : Applicability)
    (followedAdaptedSection272 usedSpecifiedTimeAndPlace recordsAndBoxDelivered
      resultsPromptlyCommunicatedWithAbstractDelivered : Prop) : Prop :=
  facts.verified ∧ followedAdaptedSection272 ∧ usedSpecifiedTimeAndPlace ∧
    recordsAndBoxDelivered ∧ resultsPromptlyCommunicatedWithAbstractDelivered

/-- Destination s. 310. The lottery resolves a tie in representation before appointment. -/
def pollingOfficerRecommendations (facts : Applicability)
    (committeesTied chiefElectoralOfficerRankedByLot deputyFromFirstCommittee
      clerkFromSecondCommittee : Prop) : Prop :=
  facts.verified ∧ (committeesTied → chiefElectoralOfficerRankedByLot) ∧
    deputyFromFirstCommittee ∧ clerkFromSecondCommittee

/-- Destination s. 310.1. Two officers assigned to the list, each recommended as specified. -/
def electoralListOfficers (facts : Applicability)
    (appointedByReturningOfficer respectiveDelegateRecommendations : Prop) (count : Nat) : Prop :=
  facts.verified ∧ appointedByReturningOfficer ∧ respectiveDelegateRecommendations ∧ count = 2

/-- Destination s. 316. An official delegate can give a representative a power of attorney. -/
def committeeRepresentation (facts : Applicability)
    (designatedByOfficialDelegate powerOfAttorney beforeDeputy beforeInformationOfficer : Prop) : Prop :=
  facts.verified ∧ designatedByOfficialDelegate ∧ powerOfAttorney ∧
    (beforeDeputy ∨ beforeInformationOfficer)

/-- Destination s. 324. The face of the ballot reserves space for the question wording. -/
def referendumBallotQuestionSpace (facts : Applicability) (reservedOnObverse : Prop) : Prop :=
  facts.verified ∧ reservedOnObverse

/-- Destination s. 348. In the procedure to which the adaptation applies, read the question and options in order. -/
def assistanceReadingQuestion (facts : Applicability)
    (qualifyingProcedure questionRead optionOrderIndicated : Prop) : Prop :=
  facts.verified ∧ (qualifyingProcedure → questionRead ∧ optionOrderIndicated)

/-- Destination s. 356. An elector may not reveal an intended or actual choice at the poll. -/
def electorPollSecrecy (facts : Applicability)
    (electorOnPollingPremises indicatesIntendedOrActualOption : Prop) : Prop :=
  facts.verified ∧ (electorOnPollingPremises → ¬ indicatesIntendedOrActualOption)

/-- Destination s. 357. Covered actors may not attempt to learn a choice at the poll. -/
def pollingPersonnelSecrecy (facts : Applicability)
    (coveredActorOnPollingPremises attemptsToLearnOption : Prop) : Prop :=
  facts.verified ∧ (coveredActorOnPollingPremises → ¬ attemptsToLearnOption)

/-- Destination s. 358. Covered actors may not disclose the option chosen by an elector. -/
def secrecyOfAssistedVote (facts : Applicability)
    (officialDelegateOrOfficerOrAssistingElector disclosesOption : Prop) : Prop :=
  facts.verified ∧ (officialDelegateOrOfficerOrAssistingElector → ¬ disclosesOption)

/-- Destination s. 380. Publish option totals by electoral division as soon as possible. -/
def referendumTotalsNotice (facts : Applicability)
    (chiefElectoralOfficerPublishedPromptlyInGazette includesEachDivisionAndOptionCount : Prop) : Prop :=
  facts.verified ∧ chiefElectoralOfficerPublishedPromptlyInGazette ∧ includesEachDivisionAndOptionCount

/-- Destination s. 401. These are the sections for which the appendix expands two definitions. -/
def expandedReferendumDefinitionsApply (facts : Applicability) (sectionNumber : Nat) : Prop :=
  facts.verified ∧ sectionNumber ∈ ([403, 415, 416, 417, 421] : List Nat)

/-- Destination s. 402. Basic scope of expenses, before applying a section 404 exclusion. -/
def primaFacieRegulatedExpense (facts : Applicability)
    (goodsOrServicesUsedWithinPeriod promotesOrOpposesOptionDirectlyOrIndirectly : Prop) : Prop :=
  facts.verified ∧ goodsOrServicesUsedWithinPeriod ∧ promotesOrOpposesOptionDirectlyOrIndirectly

/-- Destination s. 404(9). Excludes qualifying meeting costs up to $600 in the entire period. -/
def meetingCostExcluded (facts : Applicability)
    (directlyOrIndirectlyOrganizedForNationalCommittee : Prop) (aggregateCents : Nat) : Prop :=
  facts.verified ∧ ¬ directlyOrIndirectlyOrganizedForNationalCommittee ∧ aggregateCents ≤ 60000

/-- Destination s. 406. Authorize deputies and local agents up to the amount in the deed. -/
def delegatedReferendumExpense (facts : Applicability)
    (deputyOrLocalAgentProperlyAppointed : Prop) (amountCents deedLimitCents : Nat) : Prop :=
  facts.verified ∧ deputyOrLocalAgentProperlyAppointed ∧ amountCents ≤ deedLimitCents

/-- Destination s. 407. An official or local agent may authorize an agency in writing. -/
def advertisingAgencyExpense (facts : Applicability)
    (officialOrLocalAgentAuthorizedAgencyInWriting : Prop) (amountCents authorizedLimitCents : Nat) : Prop :=
  facts.verified ∧ officialOrLocalAgentAuthorizedAgencyInWriting ∧ amountCents ≤ authorizedLimitCents

end QuebecLaw.Referendum.Appendix2Positions089To176
