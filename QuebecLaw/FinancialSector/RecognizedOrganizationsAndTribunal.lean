namespace QuebecLaw.FinancialSector.RecognizedOrganizationsAndTribunal

/-- Section 80. Authority may direct recognized organization where necessary for sound operation or public protection. -/
def directionToRecognizedOrganizationAvailable
    (recognizedOrganization authorityDeemsNecessaryForSoundnessOrPublicProtection : Prop) : Prop :=
  recognizedOrganization ∧ authorityDeemsNecessaryForSoundnessOrPublicProtection

/-- Section 81. Opportunity for observations before adverse organization decision; preserves imported §90 exception. -/
def adverseOrganizationDecisionProcedureMet
    (recognizedOrganizationUnfavourablyAffectsRights priorOpportunityToPresentObservations validImportedSection90Exception : Prop) : Prop :=
  recognizedOrganizationUnfavourablyAffectsRights → priorOpportunityToPresentObservations ∨ validImportedSection90Exception

/-- Section 82. Public sitting default with morals/public-order exception for closure or publication limits. -/
def disciplinarySittingCompliant
    (disciplinaryMatter publicSitting closedHearingOrderPermitted : Prop) : Prop :=
  disciplinaryMatter → publicSitting ∨ closedHearingOrderPermitted

/-- Section 82.1. Homologation after review period and judicial enforceability once homologated. -/
def disciplinaryDecisionHomologationAvailable
    (recognizedOrganizationDisciplinarySanction reviewPeriodExpired competentCourt : Prop) : Prop :=
  recognizedOrganizationDisciplinarySanction ∧ reviewPeriodExpired ∧ competentCourt

/-- Section 83. Prompt reporting of membership admission or disciplinary decisions to Authority. -/
def organizationCommunicationCompliant
    (admissionOrDisciplinaryDecision reportedToAuthorityAsSoonAsPossible : Prop) : Prop :=
  admissionOrDisciplinaryDecision → reportedToAuthorityAsSoonAsPossible

/-- Section 84. Thirty-day review by recognized organization for §62 subdelegated decisions. -/
def subdelegatedDecisionReviewAvailable
    (directlyAffected section62SubdelegatedPower appliesToRecognizedOrganization : Prop) (daysElapsed : Nat) : Prop :=
  directlyAffected ∧ section62SubdelegatedPower ∧ appliesToRecognizedOrganization ∧ daysElapsed ≤ 30

/-- Section 85. Authority own-initiative review subject to §85.1, written notice and at least fifteen days for observations or documents. -/
def ownInitiativeReviewAvailable
    (recognizedOrganizationDecision authorityInitiative section851ConstraintMet priorWrittenNotice : Prop) (daysAllowed : Nat) : Prop :=
  recognizedOrganizationDecision ∧ authorityInitiative ∧ section851ConstraintMet ∧ priorWrittenNotice ∧ 15 ≤ daysAllowed

/-- Section 85.1. Directly affected person, partnership or entity may seek tribunal review within thirty days. -/
def organizationDecisionTribunalReviewAvailable
    (directlyAffected recognizedOrganizationDecision filedAtFinancialMarketsTribunal : Prop) (daysElapsed : Nat) : Prop :=
  directlyAffected ∧ recognizedOrganizationDecision ∧ filedAtFinancialMarketsTribunal ∧ daysElapsed ≤ 30

/-- Section 86. Ninety-day filing of statements, auditor report and prescribed information in required form. -/
def annualFilingsCompliant
    (financialStatements auditorsReport requiredOtherInformation meetsAuthorityRequirements : Prop) (daysAfterFiscalYear : Nat) : Prop :=
  financialStatements ∧ auditorsReport ∧ requiredOtherInformation ∧ meetsAuthorityRequirements ∧ daysAfterFiscalYear ≤ 90

/-- Section 87. Maintain books, registers and documents specified by Authority. -/
def booksAndRecordsCompliant
    (keptAndMaintainedAllAuthoritySpecifiedDocuments : Prop) : Prop :=
  keptAndMaintainedAllAuthoritySpecifiedDocuments

/-- Section 88. Must apply for authorization; Authority grants where member and public interests sufficiently protected. -/
def terminationAuthorizationRequired
    (recognizedOrganization wishesToTerminate : Prop) : Prop :=
  recognizedOrganization ∧ wishesToTerminate

/-- Section 89. Modify, suspend or withdraw recognition or exemption for either statutory ground. -/
def recognitionOrExemptionChangeAvailable
    (qualifyingRecognitionOrExemption failedToComplyWithUndertakings authorityFindsBetterMemberOrPublicProtection : Prop) : Prop :=
  qualifyingRecognitionOrExemption ∧ (failedToComplyWithUndertakings ∨ authorityFindsBetterMemberOrPublicProtection)

/-- Section 90. Advance written process for §§76, 77, 80 and 89. Provisional exception and six-day response modeled separately. -/
def ordinaryOrderNoticeCompliant
    (coveredDecisionOrOrder advanceWrittenNotice includesGroundsEffectiveDateAndResponseRights : Prop) : Prop :=
  coveredDecisionOrOrder → advanceWrittenNotice ∧ includesGroundsEffectiveDateAndResponseRights

/-- Section 91. Minimum plus actual costs in excess of it equals greater of floor and actual costs. -/
def recognizedOrganizationCosts
    (minimumContribution actualCosts : Nat) : Nat :=
  max minimumContribution actualCosts

/-- Section 92. Statutory establishment of Financial Markets Administrative Tribunal. -/
abbrev financialMarketsTribunalEstablished
    : Prop :=
  True

/-- Section 93. Jurisdiction by law, ordinarily exclusive, and public-interest discretion. Non-substitution rule modeled separately. -/
def exclusiveJurisdiction
    (jurisdictionConferredByLaw lawProvidesOtherwise : Prop) : Prop :=
  jurisdictionConferredByLaw ∧ ¬ lawProvidesOtherwise

/-- Section 94. Tribunal measures to ensure compliance with qualifying undertakings or legislation. -/
def complianceMeasureAvailable
    (authorityRequests measureConduciveToCompliance applicableUndertakingOrAct : Prop) : Prop :=
  authorityRequests ∧ measureConduciveToCompliance ∧ applicableUndertakingOrAct

/-- Section 95. Government fixes location; dual publication of address. -/
def tribunalOfficeRequirementsMet
    (governmentDeterminedSite noticeInGazette noticeInSection34Bulletin : Prop) : Prop :=
  governmentDeterminedSite ∧ noticeInGazette ∧ noticeInSection34Bulletin

/-- Section 96. Tribunal members and number determined by Government. -/
def tribunalCompositionCompliant
    (governmentAppointedMembers governmentDeterminedNumber : Prop) : Prop :=
  governmentAppointedMembers ∧ governmentDeterminedNumber

/-- Section 97. Decide necessary law and fact issues; selected procedural powers modeled below. -/
def jurisdictionalIssueMayBeDecided
    (issueOfFactOrLaw necessaryForJurisdiction : Prop) : Prop :=
  issueOfFactOrLaw ∧ necessaryForJurisdiction

/-- Section 98. Public inquiry commissioner powers and immunities except imprisonment. -/
def tribunalInquiryPowerAvailable
    (tribunalOrMember qualifyingCommissionerPower powerToOrderImprisonment : Prop) : Prop :=
  tribunalOrMember ∧ qualifyingCommissionerPower ∧ ¬ powerToOrderImprisonment

/-- Section 99. Initiation by originating pleading filed at Secretariat per Tribunal rules. -/
def proceedingCommenced
    (originatingPleading filedAtTribunalSecretariat conformsToEvidenceAndProcedureRules : Prop) : Prop :=
  originatingPleading ∧ filedAtTribunalSecretariat ∧ conformsToEvidenceAndProcedureRules

/-- Section 100. Required requested conclusions, grounds and other prescribed facts. -/
def originatingPleadingCompliant
    (statesRelief setsOutGrounds containsOtherRequiredInformation : Prop) : Prop :=
  statesRelief ∧ setsOutGrounds ∧ containsOtherRequiredInformation

/-- Section 101. Discretion to accept pleading with formal defect or irregularity. -/
def mayAcceptDefectivePleading
    (defectOfFormOrIrregularity : Prop) : Prop :=
  defectOfFormOrIrregularity

/-- Section 102. Extension or relief where timely action was unreasonable and no other party seriously harmed. -/
def timeReliefAvailable
    (provedCouldNotReasonablyActInTime tribunalFindsNoSeriousInjuryToOthers : Prop) : Prop :=
  provedCouldNotReasonablyActInTime ∧ tribunalFindsNoSeriousInjuryToOthers

/-- Section 103. Proceeding does not stay execution automatically; statutory and qualifying discretionary routes. -/
def executionStayed
    (statuteProvidesStay orderMadeOnPriorityMotion emergencyOrIrreparableInjuryRisk : Prop) : Prop :=
  statuteProvidesStay ∨ (orderMadeOnPriorityMotion ∧ emergencyOrIrreparableInjuryRisk)

/-- Section 104. Articles 76 and 77 CCP notice rules apply with necessary modifications. -/
def adaptedCivilProcedureNoticesApply
    (matterBroughtBeforeTribunal : Prop) : Prop :=
  matterBroughtBeforeTribunal

/-- Section 82. Morals or public order can justify an order in a disciplinary matter. -/
def disciplinaryConfidentialityOrderAvailable (disciplinaryMatter ownInitiativeOrRequest
    goodMoralsOrPublicOrder : Prop) : Prop :=
  disciplinaryMatter ∧ ownInitiativeOrRequest ∧ goodMoralsOrPublicOrder

/-- Section 88. Grant is required where both interests are sufficiently protected. -/
def terminationAuthorizationToBeGranted (terminationApplication
    authorityFindsMembersAndPublicSufficientlyProtected : Prop) : Prop :=
  terminationApplication ∧ authorityFindsMembersAndPublicSufficientlyProtected

/-- Section 90. Short provisional order without prior notice, effective on service. -/
def provisionalOrderProcedureMet (coveredDecisionOrOrder authorityFindsUrgencyOrResponseDelayHarmful
    statesReasons servedOnOrganization : Prop) (validDays : Nat) : Prop :=
  coveredDecisionOrOrder ∧ authorityFindsUrgencyOrResponseDelayHarmful ∧
    statesReasons ∧ servedOnOrganization ∧ validDays ≤ 15

def provisionalOrderResponseTimely (daysSinceReceipt : Nat) : Prop := daysSinceReceipt ≤ 6

/-- Section 93. The Authority's public-interest assessment cannot be substituted in specified reviews. -/
def publicInterestSubstitutionBar (reviewOfAuthorityDecisionUnderSecuritiesOrDerivativesAct
    assessesFactsOrLawUnderThatAct substitutesPublicInterestFinding : Prop) : Prop :=
  reviewOfAuthorityDecisionUnderSecuritiesOrDerivativesAct ∧ assessesFactsOrLawUnderThatAct ∧
    substitutesPublicInterestFinding

/-- Section 97. Distinct powers for summary handling, protective orders and ratification. -/
def summaryHandlingAvailable (abusiveOrDilatory : Prop) : Prop := abusiveOrDilatory

def protectiveOrderAvailable (deemedAppropriateToSafeguardPartiesRights
    requiredToProtectPublic : Prop) : Prop :=
  deemedAppropriateToSafeguardPartiesRights ∨ requiredToProtectPublic

def agreementMayBeRatified (agreementCompliesWithLaw : Prop) : Prop := agreementCompliesWithLaw

/-- Section 103. A stay requires hearing and judgment by preference. -/
def priorityProcedureRequired (executionIsStayed : Prop) : Prop := executionIsStayed

end QuebecLaw.FinancialSector.RecognizedOrganizationsAndTribunal
