/-! Partial models for C-64.1 archive positions 28–54. -/

namespace QuebecLaw.Referendum.Provisions028To054

/-- Section 36. Regulated expenses paid exclusively from referendum fund. -/
def regulatedExpensePaymentAllowed (applies : Prop) (officialAgentDeputyOrLocalAgent regulatedExpense paidFromReferendumFund : Prop) : Prop :=
  applies ∧ (officialAgentDeputyOrLocalAgent ∧ regulatedExpense ∧ paidFromReferendumFund)

/-- Section 37. Official fund sources and aggregate 50-cent-per-elector party financing limit. -/
def officialFundDepositAuthorized (applies : Prop) (section40Subsidy qualifyingPartyTransferOrLoan directElectorContributionFromOwnProperty : Prop) (totalTransfersAndLoansCents electors : Nat) : Prop :=
  applies ∧ (section40Subsidy ∨ (qualifyingPartyTransferOrLoan ∧ totalTransfersAndLoansCents ≤ 50 * electors) ∨ directElectorContributionFromOwnProperty)

/-- Section 38. Official fund transfers and direct contributions from elector's own property. -/
def localFundDepositAuthorized (applies : Prop) (transferByOfficialAgentFromSection37Fund directElectorContributionFromOwnProperty : Prop) : Prop :=
  applies ∧ (transferByOfficialAgentFromSection37Fund ∨ directElectorContributionFromOwnProperty)

/-- Section 40. Equal initial subsidies, 60-day Assembly adjustment where elector count used, and three-day supplementary payment. -/
def initialSubsidyTimelyAndEqual (applies : Prop) (subsidyFixedByAssembly sentByFinanceMinister equalAmountForEachCommittee : Prop) (daysAfterWrit : Nat) : Prop :=
  applies ∧ (subsidyFixedByAssembly ∧ sentByFinanceMinister ∧ equalAmountForEachCommittee ∧ daysAfterWrit ≤ 3)

/-- Section 40. Equal initial subsidies, 60-day Assembly adjustment where elector count used, and three-day supplementary payment. -/
def subsidyAdjustmentTimely (applies : Prop) (electorCountUsed additionalElectorsAccountedFor : Prop) (daysAfterPolling : Nat) : Prop :=
  applies ∧ (electorCountUsed ∧ additionalElectorsAccountedFor ∧ daysAfterPolling ≤ 60)

/-- Section 40. Equal initial subsidies, 60-day Assembly adjustment where elector count used, and three-day supplementary payment. -/
def supplementarySubsidyTimely (applies : Prop) (applicableAdjustment paidToEachOfficialAgent : Prop) (daysAfterFinanceMinisterInformed : Nat) : Prop :=
  applies ∧ (applicableAdjustment ∧ paidToEachOfficialAgent ∧ daysAfterFinanceMinisterInformed ≤ 3)

/-- Section 41. Exclusive venue, chair standing, deadline and total-result threshold. -/
def recountApplicationReceivable (applies : Prop) (nationalCommitteeChair filedAtConseil allegationsCouldChangeTotalResult : Prop) (daysAfterPolling : Nat) : Prop :=
  applies ∧ (nationalCommitteeChair ∧ filedAtConseil ∧ allegationsCouldChangeTotalResult ∧ daysAfterPolling ≤ 15)

/-- Section 42. A new referendum after invalidation requires a fresh writ. -/
def referendumContestReceivable (applies : Prop) (nationalCommitteeChair filedAtConseil allegationsCouldChangeTotalResult : Prop) (daysAfterPolling : Nat) : Prop :=
  applies ∧ (nationalCommitteeChair ∧ filedAtConseil ∧ allegationsCouldChangeTotalResult ∧ daysAfterPolling ≤ 15)

/-- Section 42. A new referendum after invalidation requires a fresh writ. -/
def newReferendumAfterInvalidityAllowed (applies : Prop) (referendumDeclaredInvalid lawfulNewWritIssued : Prop) : Prop :=
  applies ∧ (referendumDeclaredInvalid ∧ lawfulNewWritIssued)

/-- Section 43. Analogous Election Act authority, within assigned role. -/
def analogousElectionPowerAvailable (applies : Prop) (chiefOrPersonnelInAuthorizedRole analogousElectionActPower withinReferendumFunction : Prop) : Prop :=
  applies ∧ (chiefOrPersonnelInAuthorizedRole ∧ analogousElectionActPower ∧ withinReferendumFunction)

/-- Section 44. Applicable version, Appendix 2 inclusion and precedence. -/
def adaptedElectionActProvisionApplies (applies : Prop) (listedInAppendix2 inForceAtRelevantTime displacedByReferendumAct : Prop) : Prop :=
  applies ∧ (listedInAppendix2 ∧ inForceAtRelevantTime ∧ ¬ displacedByReferendumAct)

/-- Section 44, second paragraph. Regulations and the applicable class of
    instruments under the Election Act follow with necessary referendum adaptations.
    Verify the instrument category against the applicable paired text. -/
def electionActInstrumentApplies
    (applies regulationUnderElectionAct qualifyingDecreeOrWrit necessaryAdaptationsMade : Prop) :
    Prop :=
  applies ∧ (regulationUnderElectionAct ∨ qualifyingDecreeOrWrit) ∧ necessaryAdaptationsMade

/-- Section 45. Printing both adapted Act and regulation versions. -/
def specialVersionPrintRequirementsMet (applies : Prop) (printedElectionActWithAppendix2ScopeAndAmendments printedAdaptedSections549And550Regulations : Prop) : Prop :=
  applies ∧ (printedElectionActWithAppendix2ScopeAndAmendments ∧ printedAdaptedSections549And550Regulations)

/-- Section 45. The chief electoral officer may edit titles and subtitles when
    preparing the special version of the Election Act. -/
def specialVersionTitleChangeAuthorized
    (applies chiefElectoralOfficer preparingSpecialVersion changesTitleOrSubtitle : Prop) :
    Prop :=
  applies ∧ chiefElectoralOfficer ∧ preparingSpecialVersion ∧ changesTitleOrSubtitle

/-- Section 47. Required concordance in adapted version. -/
def specialVersionConcordanceDuty (applies : Prop) (necessaryForReferendumActImplementation inSection45Version : Prop) : Prop :=
  applies ∧ (necessaryForReferendumActImplementation ∧ inSection45Version)

/-- Section 48. Necessary costs paid from Consolidated Revenue Fund. -/
def referendumCostPaidFromRevenueFund (applies : Prop) (moneyNecessaryToApplyAct : Prop) : Prop :=
  applies ∧ (moneyNecessaryToApplyAct)

end QuebecLaw.Referendum.Provisions028To054
