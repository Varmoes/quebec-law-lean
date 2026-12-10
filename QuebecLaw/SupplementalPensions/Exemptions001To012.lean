namespace QuebecLaw.SupplementalPensions.Exemptions001To012

/-- Regulation s. 1. Employer and committee are separate alternatives. -/
def smallPlanMayUseAlternateAdministrator
    (applies planAuthorizes : Prop) (membersAndBeneficiaries : Nat)
    (partyEmployer designatedRepresentative independentCommitteeMember : Prop) : Prop :=
  applies ∧ planAuthorizes ∧ membersAndBeneficiaries ≤ 50 ∧
    (partyEmployer ∨ (designatedRepresentative ∧ independentCommitteeMember))

/-- Regulation s. 2 incorporates only the second paragraph of Act s. 149. -/
def section149SecondParagraphApplies
    (applies employerAdministersUnderSectionOne : Prop) : Prop :=
  applies ∧ employerAdministersUnderSectionOne

/-- Regulation s. 3. The first day of the following fiscal year is a verified date. -/
def successorTakesOfficeOnTime
    (applies designatedUnderSectionOne replacesSection318Administrator replacesSection147Committee : Prop)
    (section318AuthorityEnds nextFiscalYearStarts assumptionOfOffice : Nat) : Prop :=
  applies ∧ designatedUnderSectionOne ∧
    ((replacesSection318Administrator ∧ assumptionOfOffice ≤ section318AuthorityEnds + 1) ∨
      (replacesSection147Committee ∧ assumptionOfOffice ≤ nextFiscalYearStarts))

/-- Regulation s. 4. Expiry is calculated independently from the qualifying meeting. -/
def continuingAdministrationBarred
    (applies majorityDecisionAtSection166Meeting existingAdministratorDisplaced
      thirdFollowingMonthExpired : Prop) : Prop :=
  applies ∧ majorityDecisionAtSection166Meeting ∧ existingAdministratorDisplaced ∧ thirdFollowingMonthExpired

/-- Regulation s. 5. Days are elapsed days after crossing the threshold. -/
def chapterElevenCommitteeDue
    (applies crossedThreshold : Prop) (membersAndBeneficiaries elapsedDays : Nat) : Prop :=
  applies ∧ crossedThreshold ∧ 50 < membersAndBeneficiaries ∧ 180 ≤ elapsedDays

/-- Regulation s. 8. Verify the requirements in ss. 8–19 before treating a plan as simplified. -/
def simplifiedPlan (applies definedContribution meetsSectionsEightToNineteen : Prop) : Prop :=
  applies ∧ definedContribution ∧ meetsSectionsEightToNineteen

inductive AdministratorKind where
  | insurerUnderSectionTen | bank | savingsAndCreditUnion | trustCompany | other
  deriving DecidableEq

/-- Regulation s. 9. Authorization must cover Québec or a Canadian agreement jurisdiction. -/
def eligibleAdministrator
    (applies authorizedInQuebec authorizedInCanadaWithAgreement : Prop)
    (kind : AdministratorKind) : Prop :=
  applies ∧ kind ≠ .other ∧ (authorizedInQuebec ∨ authorizedInCanadaWithAgreement)

/-- Regulation s. 10(2). The employer collects the additional voluntary contribution. -/
def voluntaryContributionElection
    (applies annualElection planPermitsMoreFrequentElection writtenNoticeToEmployer : Prop) : Prop :=
  applies ∧ (annualElection ∨ planPermitsMoreFrequentElection) ∧ writtenNoticeToEmployer

/-- Regulation s. 11, second paragraph. -/
def additionalEmployerContribution
    (applies noAgreementPrevents amountOrMethodSpecified paymentMethodSpecified
      writtenNoticeToInstitution writtenNoticeToAffectedMembers : Prop) : Prop :=
  applies ∧ noAgreementPrevents ∧ amountOrMethodSpecified ∧ paymentMethodSpecified ∧
    writtenNoticeToInstitution ∧ writtenNoticeToAffectedMembers

end QuebecLaw.SupplementalPensions.Exemptions001To012
