namespace QuebecLaw.PublicProsecutions.Implementation

/-- Section 85. Attorney General term replacement for listed destinations. -/
def termReplacementScope
    (listedIntegratedDestination termIsAttorneyGeneral : Prop) : Prop :=
  listedIntegratedDestination ∧ termIsAttorneyGeneral

/-- Section 86. Contextual insertion of Director wording for listed destinations. -/
def termInsertionScope
    (listedIntegratedDestination contextSupportsDirectorInsertionAfterAttorneyGeneral : Prop) : Prop :=
  listedIntegratedDestination ∧ contextSupportsDirectorInsertionAfterAttorneyGeneral

/-- Section 87. Interpretive gate for former statutory references and prosecutor titles. -/
def formerReferenceTransition
    (referenceInOtherActOrDocument contraryContext necessaryAdaptationsApplied : Prop) : Prop :=
  referenceInOtherActOrDocument ∧ ¬ contraryContext ∧ necessaryAdaptationsApplied

/-- Section 88. Continuation of covered orders after transition. -/
def chiefProsecutorOrdersContinue
    (coveredChiefOrAssistantChiefOrder inForceAtCommencementOfChapter34Of2005 : Prop) : Prop :=
  coveredChiefOrAssistantChiefOrder ∧ inForceAtCommencementOfChapter34Of2005

/-- Section 89. Guarded historical appointment predicate. -/
def transitionalDirectorEligibility
    (verifiedApplicableTransition heldSpecifiedAssociateDeputyMinisterOfficeAtVerifiedCutoff : Prop) : Prop :=
  verifiedApplicableTransition ∧ heldSpecifiedAssociateDeputyMinisterOfficeAtVerifiedCutoff

/-- Section 90. Deemed appointment under section 25. -/
def historicalProsecutorDeemed
    (appointedUnderFormerS35Section1 inOfficeOnMarchFourteenth2007 : Prop) : Prop :=
  appointedUnderFormerS35Section1 ∧ inOfficeOnMarchFourteenth2007

/-- Section 91. Automatic employee transfer on historical conditions. -/
def employeeTransition
    (justiceEmployeeOnMarchFourteenth2007 assignedToFunctionsDevolvedToDirector : Prop) : Prop :=
  justiceEmployeeOnMarchFourteenth2007 ∧ assignedToFunctionsDevolvedToDirector

/-- Section 92. Common case of succession to rights and obligations. -/
def attorneyGeneralSuccession
    (directorReplacesAttorneyGeneral criminalOrPenalOrActAdministrationMatter : Prop) : Prop :=
  directorReplacesAttorneyGeneral ∧ criminalOrPenalOrActAdministrationMatter

/-- Section 93. Director continues covered proceedings without further formality. -/
def pendingProceedingContinuation
    (criminalOrPenalProceeding attorneyGeneralParty : Prop) : Prop :=
  criminalOrPenalProceeding ∧ attorneyGeneralParty

/-- Section 94. Minister responsible for the Act. -/
def responsibleMinister
    (ministerIsJusticeMinister : Prop) : Prop :=
  ministerIsJusticeMinister

end QuebecLaw.PublicProsecutions.Implementation
