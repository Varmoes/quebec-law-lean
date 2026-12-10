namespace QuebecLaw.HistoricalProvincialElections.Provisions273To338

/-- Applicability requires the contemporaneous text and any governing commencement,
    replacement, savings, or other temporal limits to have been verified. -/
def underVerifiedHistoricalEdition (editionApplies rule : Prop) : Prop :=
  editionApplies ∧ rule

/-- E-3.1, s. 289. Current subordinate instruments under the predecessor survive
    until repeal or replacement or amendment through successor regulations. -/
def predecessorInstrumentContinues
    (madeUnderPredecessor inForceAtTransition repealed
      replacedBySuccessorRegulation amendedBySuccessorRegulation : Prop) : Prop :=
  madeUnderPredecessor ∧ inForceAtTransition ∧
    ¬ (repealed ∨ replacedBySuccessorRegulation ∨ amendedBySuccessorRegulation)

/-- E-3.1, s. 290. A Chief Electoral Officer appointed under E-3 remains in office
    with the former salary, removal and pension provisions applicable to that person. -/
def predecessorChiefContinuityApplies (appointedAsChiefUnderE3 : Prop) : Prop :=
  appointedAsChiefUnderE3

/-- E-3.1, s. 291. An E-3 returning officer receives a deemed one-year appointment
    in the same district beginning July 10, 1980. -/
def deemedReturningOfficerAppointment
    (appointedUnderE3 sameDivision : Prop) (termStartAsYYYYMMDD years : Nat) : Prop :=
  appointedUnderE3 ∧ sameDivision ∧ termStartAsYYYYMMDD = 19800710 ∧ years = 1

/-- E-3.1, s. 292. Temporarily omit the precinct phrase from s. 213(1)(2). -/
def omitPrecinctPhrase
    (isSection213FirstParagraphClause2 commissionEstablishedElectoralPrecincts : Prop) : Prop :=
  isSection213FirstParagraphClause2 ∧ ¬ commissionEstablishedElectoralPrecincts

/-- E-3.1, s. 312. Returning officer sends detailed accounts and vouchers to the
    Minister of Finance and payment goes directly to the persons owed. -/
def electionAccountAndPaymentRequirements
    (returningOfficerSendsToFinanceMinister detailedAccounts vouchersIncluded
      paidDirectlyToPersonsOwed : Prop) : Prop :=
  returningOfficerSendsToFinanceMinister ∧ detailedAccounts ∧
    vouchersIncluded ∧ paidDirectlyToPersonsOwed

/-- E-3.1, s. 315. The archived declaration names only these Charter sections. -/
def declarationNamesCharterSection (sectionNumber : Nat) : Prop :=
  sectionNumber = 2 ∨ (7 ≤ sectionNumber ∧ sectionNumber ≤ 15)

/-- A textual identification does not itself establish legal effect at any date. -/
def historicalDeclarationApplies
    (historicalEditionApplies declarationOperativeAtRelevantTime : Prop)
    (sectionNumber : Nat) : Prop :=
  underVerifiedHistoricalEdition historicalEditionApplies
    (declarationOperativeAtRelevantTime ∧ declarationNamesCharterSection sectionNumber)

end QuebecLaw.HistoricalProvincialElections.Provisions273To338
