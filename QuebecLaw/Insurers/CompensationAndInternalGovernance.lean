namespace QuebecLaw.Insurers.CompensationAndInternalGovernance

/-- A-32.1, s. 88. Resulting loss, assent, and the prudence and diligence defence. -/
def directorSolidaryLiabilityGrounds (agreedToContravention causedLoss actedPrudentlyAndDiligently : Prop) : Prop :=
  agreedToContravention ∧ causedLoss ∧ ¬ actedPrudentlyAndDiligently

/-- A-32.1, s. 89. Class-specific membership and two exceptions. -/
def membershipRequired (authorizedForClass coveredByFederationSurety reinsuranceActivity : Prop) : Prop :=
  authorizedForClass ∧ ¬ coveredByFederationSurety ∧ ¬ reinsuranceActivity

/-- A-32.1, s. 90. Authority’s discretionary recognition criteria. -/
def recognitionGrounds (authorityConsidersProtectionSufficient authorityConsidersObligationsAssumable : Prop) : Prop :=
  authorityConsidersProtectionSufficient ∧ authorityConsidersObligationsAssumable

/-- A-32.1, s. 91. Web publication of recognized compensation bodies. -/
def publicationDutyMet (listOfRecognizedBodiesPostedOnWebsite : Prop) : Prop :=
  listOfRecognizedBodiesPostedOnWebsite

/-- A-32.1, s. 92. Seven-member board minimum. -/
def boardMeetsMinimum (members : Nat) : Prop :=
  7 ≤ members

/-- A-32.1, s. 93. Written resignation reasons sent to both recipients. -/
def resignationDisclosureComplies (written toInstitution toAuthority : Prop) : Prop :=
  written ∧ toInstitution ∧ toAuthority

/-- A-32.1, s. 94. Practice oversight, designation and three-month reporting window. -/
def boardOversightComplies (ensuresSoundPractices designatesOversight reportsWithinThreeMonths : Prop) : Prop :=
  ensuresSoundPractices ∧ designatesOversight ∧ reportsWithinThreeMonths

/-- A-32.1, s. 95. Awareness of any one of three notice grounds. -/
def practiceNoticeRequired (aware deteriorationLikely unsoundManagement unsoundCommercial : Prop) : Prop :=
  aware ∧ (deteriorationLikely ∨ unsoundManagement ∨ unsoundCommercial)

/-- A-32.1, s. 96. Escalation after an uncorrected board notice. -/
def escalationRequired (gaveBoardNotice foundUncorrected : Prop) : Prop :=
  gaveBoardNotice ∧ foundUncorrected

/-- A-32.1, s. 97. Civil-liability protection for designated disclosures and resignation declarations. -/
def protectedDisclosure (goodFaith designatedNotice informationToDesignatedDirector resignationDeclaration : Prop) : Prop :=
  (goodFaith ∧ (designatedNotice ∨ informationToDesignatedDirector)) ∨ resignationDeclaration

/-- A-32.1, s. 98. Strict majority excluding employees of the insurer and controlled groups. -/
def boardHasNonEmployeeMajority (members nonEmployees : Nat) : Prop :=
  nonEmployees ≤ members ∧ members < 2 * nonEmployees

/-- A-32.1, s. 99. Implementation and three statutory aims of board and committee policy. -/
def boardPolicyComplies (implemented fostersIndependence fostersCompetence fostersDiversity : Prop) : Prop :=
  implemented ∧ fostersIndependence ∧ fostersCompetence ∧ fostersDiversity

/-- A-32.1, s. 100. Audit and ethics committees established from board members. -/
def requiredCommitteesEstablished (auditFromBoard ethicsFromBoard : Prop) : Prop :=
  auditFromBoard ∧ ethicsFromBoard

/-- A-32.1, s. 101. Committee minimum of three directors and eligible majority. -/
def committeeCompositionComplies (members eligible : Nat) : Prop :=
  3 ≤ members ∧ eligible ≤ members ∧ members < 2 * eligible

/-- A-32.1, s. 102. Authority's two discretionary authorization routes. -/
def committeeAuthorizationGrounds (noAdverseEffect noncompliantComposition crossAssignedFunctions : Prop) : Prop :=
  noAdverseEffect ∧ (noncompliantComposition ∨ crossAssignedFunctions)

/-- A-32.1, s. 103. Audit examination before the statements are submitted. -/
def statementsReviewedInTime (reviewedBeforeSubmission : Prop) : Prop :=
  reviewedBeforeSubmission

/-- A-32.1, s. 104. Committee adoption and transmission of rules. -/
def ethicsRulesInPlace (adoptedByEthicsCommittee sentToAuthority : Prop) : Prop :=
  adoptedByEthicsCommittee ∧ sentToAuthority

/-- A-32.1, s. 105. Institutional compliance and binding effect on the board. -/
def ethicsRulesFollowed (insurerComplies boardComplies : Prop) : Prop :=
  insurerComplies ∧ boardComplies

/-- A-32.1, s. 106. Written and prompt ethics violation notice to the board. -/
def ethicsViolationNoticeComplies (written withoutDelay sentToBoard : Prop) : Prop :=
  written ∧ withoutDelay ∧ sentToBoard

/-- A-32.1, s. 107. Annual reporting recipient, two-month deadline and content prerequisite. -/
def ethicsReportComplies (sentToAuthority withinTwoMonths requiredContents : Prop) : Prop :=
  sentToAuthority ∧ withinTwoMonths ∧ requiredContents

/-- A-32.1, s. 108. Arm's-length treatment and no less advantageous contract benchmark. -/
def restrictedDealingComplies (dealtAsAtArmsLength contractNoLessAdvantageous : Prop) : Prop :=
  dealtAsAtArmsLength ∧ contractNoLessAdvantageous

/-- A-32.1, s. 109. Director remuneration and matters connected to a contract of employment. -/
def restrictedDealingException (directorRemuneration employmentContractMatter : Prop) : Prop :=
  directorRemuneration ∨ employmentContractMatter

/-- A-32.1, s. 110. Six covered groups and the authorized-financial-institution exception. -/
def restrictedParty (insurerOfficerOrDirector controllerOrQualifyingFederationOfficerOrDirector significantInterest qualifyingEconomicTies boardOverlapMajority designated financialInstitutionException : Prop) : Prop :=
  (insurerOfficerOrDirector ∨ controllerOrQualifyingFederationOfficerOrDirector ∨ significantInterest ∨ qualifyingEconomicTies ∨ boardOverlapMajority ∨ designated) ∧ ¬ financialInstitutionException

/-- A-32.1, s. 111. Exclusive control criteria where held by the controlling party alone. -/
def exclusiveBusinessCorporationControl (choosesAllDirectors exercisesAllShareVotes holdsAllApplicableConversionSecurities holdsAllApplicableAcquisitionRights : Prop) : Prop :=
  choosesAllDirectors ∧ exercisesAllShareVotes ∧ holdsAllApplicableConversionSecurities ∧ holdsAllApplicableAcquisitionRights

/-- A-32.1, s. 112. Authority's designation threshold. -/
def designationGrounds (authorityFindsLikelyPreferentialTreatment toInstitutionDetriment : Prop) : Prop :=
  authorityFindsLikelyPreferentialTreatment ∧ toInstitutionDetriment

/-- A-32.1, s. 113. Nonminimal obligations and two covered contract types. -/
def restrictedContractNeedsBoardApproval (obligationsBeyondMinimal qualifyingAcquisitionOrTransfer serviceContractWithRestrictedParty : Prop) : Prop :=
  obligationsBeyondMinimal ∧ (qualifyingAcquisitionOrTransfer ∨ serviceContractWithRestrictedParty)

/-- A-32.1, s. 114. Prohibition subject to the ethics-rules exception. -/
def restrictedCreditProhibited (coveredCreditRecipient authorizedByEthicsRules : Prop) : Prop :=
  coveredCreditRecipient ∧ ¬ authorizedByEthicsRules

/-- A-32.1, s. 115. Both functions must be provided, with direct appointment barred where a federation provides both to its member mutual company. -/
def professionalFunctionsProvided (actuaryAssigned auditorAssigned mutualFederationProvidesBoth directlyAssignsEither : Prop) : Prop :=
  actuaryAssigned ∧ auditorAssigned ∧ (¬ mutualFederationProvidesBoth ∨ ¬ directlyAssignsEither)

/-- A-32.1, s. 116. Actuary fellowship, auditor membership and permit, and equivalent Canadian authorization exception. -/
def professionalsQualified (actuaryFellow auditorQuebecMember auditorQuebecPermit nonQuebecInsurerBusinessInsideAndOutsideQuebec auditorEquivalentCanadianAuthorization : Prop) : Prop :=
  actuaryFellow ∧ ((auditorQuebecMember ∧ auditorQuebecPermit) ∨ (nonQuebecInsurerBusinessInsideAndOutsideQuebec ∧ auditorEquivalentCanadianAuthorization))

/-- A-32.1, s. 117. Selection of the regular qualifying auditor or another auditor where the regular auditor is disqualified. -/
def auditorAssignmentComplies (regularAuditorQualifies regularAuditorAssigned otherAuditorAssigned : Prop) : Prop :=
  (regularAuditorQualifies ∧ regularAuditorAssigned) ∨ (¬ regularAuditorQualifies ∧ otherAuditorAssigned)

end QuebecLaw.Insurers.CompensationAndInternalGovernance
