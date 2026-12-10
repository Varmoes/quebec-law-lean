import QuebecLaw.Referendum.Appendix2Positions177To265

namespace QuebecLaw.Referendum.Appendix2SupplementPenaltiesAndProcedure

/-- The incorporation and compatible source mapping are verified for the
    particular provision, edition and referendum. -/
structure ApplicableAdaptation where
  referendumActApplies : Prop
  baseInForceAtReferendum : Prop
  supersededByReferendumAct : Prop
  compatibleBaseAndSpecialVersionMappingVerified : Prop

def ApplicableAdaptation.verified (context : ApplicableAdaptation) : Prop :=
  Appendix2Positions177To265.adaptedRuleApplies context.referendumActApplies
    context.baseInForceAtReferendum context.supersededByReferendumAct
    context.compatibleBaseAndSpecialVersionMappingVerified

/-- C-64.1 Appendix 2, E-3.3 s. 457.21. -/
def councilContestation (context : ApplicableAdaptation)
    (deniedAuthorization authorizationWithdrawn broughtBeforeCouncil priorService : Prop) : Prop :=
  context.verified ∧ ((deniedAuthorization ∨ authorizationWithdrawn) ∧ broughtBeforeCouncil ∧ priorService)

/-- C-64.1 Appendix 2, E-3.3 s. 485. -/
def chiefElectoralOfficerRetainedMandate (context : ApplicableAdaptation)
    (firstParagraphDuty : Prop) : Prop :=
  context.verified ∧ (firstParagraphDuty)

/-- C-64.1 Appendix 2, E-3.3 s. 487. -/
def referendumFinanceOversight (context : ApplicableAdaptation)
    (committeeAndAgentComplianceChecked regulatedExpenseReturnsReceived regulatedExpenseReturnsExamined legalityOfContributionsAndExpensesInquiredInto : Prop) : Prop :=
  context.verified ∧ (committeeAndAgentComplianceChecked ∧ regulatedExpenseReturnsReceived ∧ regulatedExpenseReturnsExamined ∧ legalityOfContributionsAndExpensesInquiredInto)

/-- C-64.1 Appendix 2, E-3.3 s. 488. -/
def nationalCommitteeTrainingInformation (context : ApplicableAdaptation)
    (nationalCommitteeRequested trainingInformationFurnished otherNationalCommitteesMayDelegateObservers : Prop) : Prop :=
  context.verified ∧ (nationalCommitteeRequested → trainingInformationFurnished ∧ otherNationalCommitteesMayDelegateObservers)

/-- C-64.1 Appendix 2, E-3.3 s. 488.1. -/
def referendumContractingException (context : ApplicableAdaptation)
    (referendumOrderedUnderC641 chiefElectoralOfficerTransaction coveredNecessaryPropertyGoodsOrServices : Prop) : Prop :=
  context.verified ∧ (referendumOrderedUnderC641 ∧ chiefElectoralOfficerTransaction ∧ coveredNecessaryPropertyGoodsOrServices)

/-- C-64.1 Appendix 2, E-3.3 s. 489.1. -/
def consensualReferendumProcedureAdaptation (context : ApplicableAdaptation)
    (nationalCommitteesConsent circumstancesRequire coveredProcedureOtherThanNomination : Prop) : Prop :=
  context.verified ∧ (nationalCommitteesConsent ∧ circumstancesRequire ∧ coveredProcedureOtherThanNomination)

/-- C-64.1 Appendix 2, E-3.3 s. 490. -/
def exceptionalReferendumAdaptation (context : ApplicableAdaptation)
    (referendumPeriod errorEmergencyOrExceptionalCircumstance provisionUnsuitable adaptationAchievesObject nationalCommitteesInformedInAdvance delegatesAndElectorsNotified : Prop) : Prop :=
  context.verified ∧ (referendumPeriod ∧ errorEmergencyOrExceptionalCircumstance ∧ provisionUnsuitable ∧ adaptationAchievesObject ∧ nationalCommitteesInformedInAdvance ∧ delegatesAndElectorsNotified)

/-- C-64.1 Appendix 2, E-3.3 s. 496. -/
def assistantDelegation (context : ApplicableAdaptation)
    (applicableSecondParagraphDelegationClause chiefElectoralOfficerDelegates toOneAssistant : Prop) : Prop :=
  context.verified ∧ (applicableSecondParagraphDelegationClause ∧ chiefElectoralOfficerDelegates ∧ toOneAssistant)

/-- C-64.1 Appendix 2, E-3.3 s. 553. -/
def falseNationalCommitteeRepresentation (context : ApplicableAdaptation)
    (actedAsNationalCommitteeRepresentative usedFalsePowerOfAttorney : Prop) : Prop :=
  context.verified ∧ (actedAsNationalCommitteeRepresentative ∧ usedFalsePowerOfAttorney)

/-- C-64.1 Appendix 2, E-3.3 s. 553.1. -/
def moreThanOneVoteSameReferendum (context : ApplicableAdaptation)
    (sameReferendum : Prop) (numberOfVotes : Nat) : Prop :=
  context.verified ∧ (sameReferendum ∧ 1 < numberOfVotes)

/-- C-64.1 Appendix 2, E-3.3 s. 554. -/
def adaptedBallotAndDeclarationOffence (context : ApplicableAdaptation)
    (knowingBallotDestructionBeforeReferendumChallengeDeadline returningOfficerFraudulentDeclaration : Prop) : Prop :=
  context.verified ∧ (knowingBallotDestructionBeforeReferendumChallengeDeadline ∨ returningOfficerFraudulentDeclaration)

/-- C-64.1 Appendix 2, E-3.3 s. 556. -/
def survivingOffence556Paragraph (context : ApplicableAdaptation)
    (paragraph : Nat) : Prop :=
  context.verified ∧ (paragraph = 1 ∨ paragraph = 2 ∨ paragraph = 3 ∨ paragraph = 5)

/-- C-64.1 Appendix 2, E-3.3 s. 556.1. -/
def referendumSignageOffence (context : ApplicableAdaptation)
    (signRelatesToReferendum coveredPostingOrAttachmentContravention : Prop) : Prop :=
  context.verified ∧ (signRelatesToReferendum ∧ coveredPostingOrAttachmentContravention)

/-- C-64.1 Appendix 2, E-3.3 s. 557. -/
def referendumResultInterference (context : ApplicableAdaptation)
    (knowingly alteredOrAttemptedToAlterReferendumResults : Prop) : Prop :=
  context.verified ∧ (knowingly ∧ alteredOrAttemptedToAlterReferendumResults)

/-- C-64.1 Appendix 2, E-3.3 s. 558. -/
def referendumInducementBranch (context : ApplicableAdaptation)
    (coveredOfficialDelegateInducement coveredBenefitAcceptanceOrInducementForOption applicableReferendumFoodOrBeverageException : Prop) : Prop :=
  context.verified ∧ ((coveredOfficialDelegateInducement ∨ coveredBenefitAcceptanceOrInducementForOption) ∧ ¬ applicableReferendumFoodOrBeverageException)

/-- C-64.1 Appendix 2, E-3.3 s. 559. -/
def regulatedExpenseCapOffence (context : ApplicableAdaptation)
    (officialOrLocalAgent incurredOrAuthorizedRegulatedExpense exceededSection426Maximum : Prop) : Prop :=
  context.verified ∧ (officialOrLocalAgent ∧ incurredOrAuthorizedRegulatedExpense ∧ exceededSection426Maximum)

/-- C-64.1 Appendix 2, E-3.3 s. 559.1. -/
def regulatedExpenseClause5591 (context : ApplicableAdaptation)
    (applicableBaseParagraph1ContainsExpenseOffence referencedExpenseIsRegulated remainingVerifiedElements : Prop) : Prop :=
  context.verified ∧ (applicableBaseParagraph1ContainsExpenseOffence ∧ referencedExpenseIsRegulated ∧ remainingVerifiedElements)

/-- C-64.1 Appendix 2, E-3.3 s. 560. -/
def nationalCommitteeExpenseAllowance (context : ApplicableAdaptation)
    (chairOrOfficialDelegate ofNationalCommittee allowedRegulatedExpenseContraryToAct : Prop) : Prop :=
  context.verified ∧ (chairOrOfficialDelegate ∧ ofNationalCommittee ∧ allowedRegulatedExpenseContraryToAct)

/-- C-64.1 Appendix 2, E-3.3 s. 567. -/
def adaptedCorruptElectoralPractice (context : ApplicableAdaptation)
    (listedUnderCompatibleBase referenceIs556Paragraph4 actualRulingExcludes : Prop) : Prop :=
  context.verified ∧ (listedUnderCompatibleBase ∧ ¬ referenceIs556Paragraph4 ∧ ¬ actualRulingExcludes)

/-- C-64.1 Appendix 2, E-3.3 s. 568. -/
def survivingDisqualificationParagraph (context : ApplicableAdaptation)
    (convictedOfCorruptPractice withinApplicableFirstParagraphPeriod : Prop) : Prop :=
  context.verified ∧ (convictedOfCorruptPractice ∧ withinApplicableFirstParagraphPeriod)

/-- C-64.1 Appendix 2, E-3.3 s. 569. -/
def referendumProsecutionForum (context : ApplicableAdaptation)
    (coveredProceeding institutedBeforeCourtOfQuebec : Prop) : Prop :=
  context.verified ∧ (coveredProceeding ∧ institutedBeforeCourtOfQuebec)

/-- C-64.1 Appendix 2, E-3.3 s. 570. -/
def referendumElectoralListCorrection (context : ApplicableAdaptation)
    (coveredPermanentOrReferendumList correctionRequestedByReferendumActProcedure : Prop) : Prop :=
  context.verified ∧ (coveredPermanentOrReferendumList ∧ correctionRequestedByReferendumActProcedure)

/-- C-64.1 Appendix 2, E-3.3 s. 490. The end of enumeration or revision
    does not replace polling day as the report clock's trigger. -/
def exceptionalAdaptationReport (context : ApplicableAdaptation)
    (pollHeld submittedToAssemblyPresidentOrSecretaryGeneral : Prop)
    (daysAfterPolling : Nat) : Prop :=
  context.verified ∧ pollHeld ∧ submittedToAssemblyPresidentOrSecretaryGeneral ∧
    daysAfterPolling ≤ 30

/-- C-64.1 Appendix 2, E-3.3 s. 567. This is a discretionary gate,
    independent of whether the judge actually makes the ruling. -/
def adaptedExpenseJudicialException (context : ApplicableAdaptation)
    (coveredSection559Paragraph1Offence officialOrLocalAgent
      courtDecisionUnder445CreatesExcess contestedExpenseUnpaidFromGoodFaithError : Prop) : Prop :=
  context.verified ∧ coveredSection559Paragraph1Offence ∧ officialOrLocalAgent ∧
    courtDecisionUnder445CreatesExcess ∧ contestedExpenseUnpaidFromGoodFaithError

end QuebecLaw.Referendum.Appendix2SupplementPenaltiesAndProcedure
