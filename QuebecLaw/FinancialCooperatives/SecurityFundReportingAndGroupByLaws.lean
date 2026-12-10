namespace QuebecLaw.FinancialCooperatives.SecurityFundReportingAndGroupByLaws

/-- C-67.3, s. 522. Fund fiscal year must match its federation’s. -/
def fundFiscalYearComplies (sameAsFederation : Prop) : Prop :=
  sameAsFederation

/-- C-67.3, s. 525. Annual report timing, responsible board and three live content categories. -/
def fundAnnualReportComplies (accountsClosedAtFiscalYearEnd preparedByBoardWithinThreeMonths includesDirectorsDetails includesMemberUnionCount includesFinancialStatements : Prop) : Prop :=
  accountsClosedAtFiscalYearEnd ∧ preparedByBoardWithinThreeMonths ∧ includesDirectorsDetails ∧ includesMemberUnionCount ∧ includesFinancialStatements

/-- C-67.3, s. 526. Board approval of both statements and two designated balance-sheet signatories. -/
def fundAccountsApprovalComplies (boardApprovedBalanceSheet boardApprovedOperatingStatement designatedTwoDirectorsToSignBalanceSheet : Prop) : Prop :=
  boardApprovedBalanceSheet ∧ boardApprovedOperatingStatement ∧ designatedTwoDirectorsToSignBalanceSheet

/-- C-67.3, s. 527. Prompt transmission of the report copy to the federation. -/
def annualReportCopyDispatchComplies (sentToFederation asSoonAsPracticable : Prop) : Prop :=
  sentToFederation ∧ asSoonAsPracticable

/-- C-67.3, s. 528. Preparation and dispatch by the three-month limit in the Authority’s prescribed form. -/
def statementOfOperationsDispatchComplies (preparedWithinThreeMonths sentToAuthorityWithinThreeMonths prescribedForm : Prop) : Prop :=
  preparedWithinThreeMonths ∧ sentToAuthorityWithinThreeMonths ∧ prescribedForm

/-- C-67.3, s. 529. Financial position and required content under section 525 and the Authority’s requirements. -/
def statementOfOperationsContentComplies (showsFinancialPosition section525InformationAndDocuments additionalAuthorityInformation : Prop) : Prop :=
  showsFinancialPosition ∧ section525InformationAndDocuments ∧ additionalAuthorityInformation

/-- C-67.3, s. 530. Statement signed by at least two board members. -/
def statementOfOperationsSignaturesComply (signingBoardMembers : Nat) : Prop :=
  2 ≤ signingBoardMembers

/-- C-67.3, s. 531. Authority’s assessment triggers inspection. -/
def fundInspectionRequired (authorityConsidersAdvisable : Prop) : Prop :=
  authorityConsidersAdvisable

/-- C-67.3, s. 532. Access to covered records, timing and credentials on request. -/
def inspectorAccessWithinScope (appointedInspector reasonableTime coveredFundRecord identificationRequested identifiedAndProducedSignedCertificate : Prop) : Prop :=
  appointedInspector ∧ reasonableTime ∧ coveredFundRecord ∧ (identificationRequested → identifiedAndProducedSignedCertificate)

/-- C-67.3, s. 547.1. Federation board adoption, special-resolution approval and any later effective date. -/
def groupByLawEffective (madeByFederationBoard approvedBySpecialResolution specifiedLaterDateReached : Prop) : Prop :=
  madeByFederationBoard ∧ approvedBySpecialResolution ∧ specifiedLaterDateReached

/-- C-67.3, s. 547.2. Cohesion and operation, reserved relations, and permissive by-law subjects. -/
def groupByLawContentWithinScope (cohesionOrOperation governsRelationsReservedToOtherRules authorizedOptionalSubject : Prop) : Prop :=
  (cohesionOrOperation ∧ ¬ governsRelationsReservedToOtherRules) ∨ authorizedOptionalSubject

/-- C-67.3, s. 547.3. Group-wide coverage subject to classes and their terms. -/
def groupByLawAppliesToCooperative (groupMember applicableClassConditions : Prop) : Prop :=
  groupMember ∧ applicableClassConditions

/-- C-67.3, s. 547.4. Express authorization and priority of conflicting Group by-laws. -/
def cooperativeByLawWithinGroupAuthority (groupMember groupByLawExpresslyAuthorizes conflictWithGroupByLaw : Prop) : Prop :=
  groupMember ∧ groupByLawExpresslyAuthorizes ∧ ¬ conflictWithGroupByLaw

end QuebecLaw.FinancialCooperatives.SecurityFundReportingAndGroupByLaws
