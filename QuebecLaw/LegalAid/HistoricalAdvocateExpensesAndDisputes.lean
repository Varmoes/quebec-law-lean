namespace QuebecLaw.LegalAid.HistoricalAdvocateExpensesAndDisputes

/-- Historical rule use requires independent confirmation that this version applies.
The 2013 replacement and any saving provisions belong to that verification. -/
structure HistoricalContext where
  archivedVersionApplies : Prop

/-- Section 60. Carries over Chapter II Division I Subdivision 5 with necessary modifications. -/
def appliesAdaptedSubdivision (ctx : HistoricalContext)
    (inDivision : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (inDivision)

/-- Section 61. Separates listed items and residual Commission determinations. -/
def isEligibleExpense (ctx : HistoricalContext)
    (expertReport travelAllowance otherApprovedByCommission : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (expertReport ∨ travelAllowance ∨ otherApprovedByCommission)

/-- Section 62. Requires proof and caps payment at the expense incurred. -/
def canPayExpense (ctx : HistoricalContext)
    (claim actuallyIncurred : Nat) (hasSupportingDocuments : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (claim ≤ actuallyIncurred ∧ hasSupportingDocuments)

/-- Section 63. Models the shared strict threshold for travel allowance. -/
def meetsTravelRadius (ctx : HistoricalContext)
    (radiusKm : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (25 < radiusKm)

/-- Section 64. Defines distance-independent parking entitlement at Centre Gouin. -/
def qualifiesForGouinParking (ctx : HistoricalContext)
    (proceedingsAtGouin : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (proceedingsAtGouin)

/-- Section 65. Models dispute scope and initial notice-based deadline. -/
def meetsDisputeSubmissionRule (ctx : HistoricalContext)
    (interpretationOrApplication receivedRelevantNotice withinSixMonths : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (interpretationOrApplication ∧ receivedRelevantNotice ∧
    withinSixMonths)

/-- Section 66. Requires written notice before submitting the dispute, to both recipients. -/
def maySeekConciliation (ctx : HistoricalContext)
    (beforeDispute written toCommission toAdvocatesBarSection : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (beforeDispute ∧ written ∧ toCommission ∧ toAdvocatesBarSection)

/-- Section 67. Models the interruption trigger. -/
def interruptsDisputePrescription (ctx : HistoricalContext)
    (resortsToConciliation : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (resortsToConciliation)

/-- Section 68. Requires each designation within 15 days of receipt. -/
def designationsComply (ctx : HistoricalContext)
    (daysSinceReceipt : Nat) (commissionChairAppoints barSectionBatonnierAppoints : Prop) : Prop
    :=
  ctx.archivedVersionApplies ∧ (daysSinceReceipt ≤ 15 ∧ commissionChairAppoints ∧
    barSectionBatonnierAppoints)

/-- Section 69. Models the meeting deadline, participants and settlement effort. -/
def conciliationMeetingComplies (ctx : HistoricalContext)
    (daysSinceDesignation : Nat) (designatedAdvocatesAndApplicantMeet endeavourSettlement :
    Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (daysSinceDesignation ≤ 30 ∧ designatedAdvocatesAndApplicantMeet
    ∧ endeavourSettlement)

/-- Section 70. Models destination and mandatory notice content. -/
def disputeNoticeComplies (ctx : HistoricalContext)
    (sentToCommission summarizesFacts statesRelief : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (sentToCommission ∧ summarizesFacts ∧ statesRelief)

/-- Section 71. Identifies when Commission owes a written response. -/
def mustRespondInWriting (ctx : HistoricalContext)
    (noticeReceived : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (noticeReceived)

/-- Section 72. Models the notice, response alternatives, prescription and application recipients. -/
def maySubmitToArbitration (ctx : HistoricalContext)
    (noticeSubmitted noAnswerWithin30Days dissatisfied withinSixMonths letterToChiefJustice
    copiesToCommissionAndBar : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (noticeSubmitted ∧ (noAnswerWithin30Days ∨ dissatisfied) ∧
    withinSixMonths ∧ letterToChiefJustice ∧ copiesToCommissionAndBar)

/-- Section 73. Models the exclusive arbitration jurisdiction for disputes under the regulation. -/
def hasExclusiveJurisdiction (ctx : HistoricalContext)
    (disputeUnderRegulation : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (disputeUnderRegulation)

/-- Section 74. Models authority to issue an interim award at any time. -/
def mayIssueInterimAward (ctx : HistoricalContext)
    (arbitratorInProceeding : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (arbitratorInProceeding)

/-- Section 75. Models the two cost categories charged to the Commission. -/
def commissionBearsArbitrationCost (ctx : HistoricalContext)
    (stenography reproductionOfRecordingOfArguments : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (stenography ∨ reproductionOfRecordingOfArguments)

/-- Section 76. Models both recipients of every award. -/
def awardDeliveryComplies (ctx : HistoricalContext)
    (toParties toBarreau : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (toParties ∧ toBarreau)

/-- Section 78. Records the date stated in the sunset clause. -/
def hasPrintedSunsetDate (ctx : HistoricalContext)
    (dateYYYYMMDD : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (dateYYYYMMDD = 20150907)

end QuebecLaw.LegalAid.HistoricalAdvocateExpensesAndDisputes
