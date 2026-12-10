namespace QuebecLaw.DepositProtection.InvestmentAndGovernance

/-- I-13.2.2, s. 28.29. Board approval, maturity matching, diversification and description of transactions and limits. -/
def investmentPolicyComplies (approved matching diversified described : Prop) : Prop :=
  approved ∧ matching ∧ diversified ∧ described

/-- I-13.2.2, s. 28.30. Duty to follow the approved policy. -/
def investmentPolicyDutyMet (followsApprovedPolicy : Prop) : Prop :=
  followsApprovedPolicy

/-- I-13.2.2, s. 28.31. Thirty-percent securities and voting caps and the co-ownership interval, including the upper endpoint. -/
def investmentExceedsLimits (valuePercent votePercent ownershipPercent : Nat) : Prop :=
  30 < valuePercent ∨ 30 < votePercent ∨ (30 < ownershipPercent ∧ ownershipPercent ≤ 50)

/-- I-13.2.2, s. 28.32. Post-acquisition control and prescribed-case routes to the exception. -/
def acquisitionExceptionAvailable (controlAfter prescribedCase : Prop) : Prop :=
  controlAfter ∨ prescribedCase

/-- I-13.2.2, s. 28.33. Accessory-guarantee purpose for otherwise prohibited holdings. -/
def accessoryGuaranteeExceptionAvailable (obtainsOrPreservesGuarantee supportsInvestmentOrTransaction : Prop) : Prop :=
  obtainsOrPreservesGuarantee ∧ supportsInvestmentOrTransaction

/-- I-13.2.2, s. 28.34. Duty to dispose when market conditions allow. -/
def disposalDue (holdingInContravention marketPermitsDisposal : Prop) : Prop :=
  holdingInContravention ∧ marketPermitsDisposal

/-- I-13.2.2, s. 28.35. Resulting loss, assent, and the prudence and diligence defence. -/
def directorSolidaryLiabilityGrounds (agreedToContravention causedLoss actedPrudentlyAndDiligently : Prop) : Prop :=
  agreedToContravention ∧ causedLoss ∧ ¬ actedPrudentlyAndDiligently

/-- I-13.2.2, s. 28.36. Seven-member board minimum. -/
def boardMeetsMinimum (members : Nat) : Prop :=
  7 ≤ members

/-- I-13.2.2, s. 28.37. Written resignation reasons sent to both recipients. -/
def resignationDisclosureComplies (written toInstitution toAuthority : Prop) : Prop :=
  written ∧ toInstitution ∧ toAuthority

/-- I-13.2.2, s. 28.38. Practice oversight, designation and three-month reporting window. -/
def boardOversightComplies (ensuresSoundPractices designatesOversight reportsWithinThreeMonths : Prop) : Prop :=
  ensuresSoundPractices ∧ designatesOversight ∧ reportsWithinThreeMonths

/-- I-13.2.2, s. 28.39. Awareness of any one of three notice grounds. -/
def practiceNoticeRequired (aware deteriorationLikely unsoundManagement unsoundCommercial : Prop) : Prop :=
  aware ∧ (deteriorationLikely ∨ unsoundManagement ∨ unsoundCommercial)

/-- I-13.2.2, s. 28.40. Escalation after an uncorrected board notice. -/
def escalationRequired (gaveBoardNotice foundUncorrected : Prop) : Prop :=
  gaveBoardNotice ∧ foundUncorrected

/-- I-13.2.2, s. 28.41. Civil-liability protection for designated disclosures and resignation declarations. -/
def protectedDisclosure (goodFaith designatedNotice informationToDesignatedDirector resignationDeclaration : Prop) : Prop :=
  (goodFaith ∧ (designatedNotice ∨ informationToDesignatedDirector)) ∨ resignationDeclaration

/-- I-13.2.2, s. 28.42. Strict majority excluding employees of the institution and controlled groups. -/
def boardHasNonEmployeeMajority (members nonEmployees : Nat) : Prop :=
  nonEmployees ≤ members ∧ members < 2 * nonEmployees

/-- I-13.2.2, s. 28.43. Implementation and three statutory aims of board and committee policy. -/
def boardPolicyComplies (implemented fostersIndependence fostersCompetence fostersDiversity : Prop) : Prop :=
  implemented ∧ fostersIndependence ∧ fostersCompetence ∧ fostersDiversity

/-- I-13.2.2, s. 28.44. Audit and ethics committees established from board members. -/
def requiredCommitteesEstablished (auditFromBoard ethicsFromBoard : Prop) : Prop :=
  auditFromBoard ∧ ethicsFromBoard

/-- I-13.2.2, s. 28.45. Committee minimum of three directors and eligible majority. -/
def committeeCompositionComplies (members eligible : Nat) : Prop :=
  3 ≤ members ∧ eligible ≤ members ∧ members < 2 * eligible

/-- I-13.2.2, s. 28.46. Authority's two discretionary authorization routes. -/
def committeeAuthorizationGrounds (noAdverseEffect noncompliantComposition crossAssignedFunctions : Prop) : Prop :=
  noAdverseEffect ∧ (noncompliantComposition ∨ crossAssignedFunctions)

/-- I-13.2.2, s. 28.47. Audit examination before the statements are submitted. -/
def statementsReviewedInTime (reviewedBeforeSubmission : Prop) : Prop :=
  reviewedBeforeSubmission

/-- I-13.2.2, s. 28.48. Committee adoption and transmission of rules. -/
def ethicsRulesInPlace (adoptedByEthicsCommittee sentToAuthority : Prop) : Prop :=
  adoptedByEthicsCommittee ∧ sentToAuthority

/-- I-13.2.2, s. 28.49. Institutional compliance and binding effect on the board. -/
def ethicsRulesFollowed (institutionComplies boardComplies : Prop) : Prop :=
  institutionComplies ∧ boardComplies

/-- I-13.2.2, s. 28.50. Written and prompt ethics violation notice to the board. -/
def ethicsViolationNoticeComplies (written withoutDelay sentToBoard : Prop) : Prop :=
  written ∧ withoutDelay ∧ sentToBoard

/-- I-13.2.2, s. 28.51. Annual reporting recipient, two-month deadline and content prerequisite. -/
def ethicsReportComplies (sentToAuthority withinTwoMonths requiredContents : Prop) : Prop :=
  sentToAuthority ∧ withinTwoMonths ∧ requiredContents

/-- I-13.2.2, s. 28.52. Arm's-length treatment and no less advantageous contract benchmark. -/
def restrictedDealingComplies (dealtAsAtArmsLength contractNoLessAdvantageous : Prop) : Prop :=
  dealtAsAtArmsLength ∧ contractNoLessAdvantageous

/-- I-13.2.2, s. 28.53. Director remuneration and matters connected to a contract of employment. -/
def restrictedDealingException (directorRemuneration employmentContractMatter : Prop) : Prop :=
  directorRemuneration ∨ employmentContractMatter

/-- I-13.2.2, s. 28.54. Six covered groups and the authorized-financial-institution exception. -/
def restrictedParty (institutionOfficerOrDirector controllerOfficerOrDirector qualifyingSignificantInterest qualifyingEconomicTies boardOverlapMajority designated financialInstitutionException : Prop) : Prop :=
  (institutionOfficerOrDirector ∨ controllerOfficerOrDirector ∨ qualifyingSignificantInterest ∨ qualifyingEconomicTies ∨ boardOverlapMajority ∨ designated) ∧ ¬ financialInstitutionException

/-- I-13.2.2, s. 28.55. Exclusive control criteria where held by the controlling party alone. -/
def exclusiveBusinessCorporationControl (choosesAllDirectors exercisesAllShareVotes holdsAllApplicableConversionSecurities holdsAllApplicableAcquisitionRights : Prop) : Prop :=
  choosesAllDirectors ∧ exercisesAllShareVotes ∧ holdsAllApplicableConversionSecurities ∧ holdsAllApplicableAcquisitionRights

/-- I-13.2.2, s. 28.56. Authority's designation threshold. -/
def designationGrounds (authorityFindsLikelyPreferentialTreatment toInstitutionDetriment : Prop) : Prop :=
  authorityFindsLikelyPreferentialTreatment ∧ toInstitutionDetriment

/-- I-13.2.2, s. 28.57. Nonminimal obligations and two covered contract types. -/
def restrictedContractNeedsBoardApproval (obligationsBeyondMinimal qualifyingAcquisitionOrTransfer serviceContractWithRestrictedParty : Prop) : Prop :=
  obligationsBeyondMinimal ∧ (qualifyingAcquisitionOrTransfer ∨ serviceContractWithRestrictedParty)

/-- I-13.2.2, s. 28.58. Prohibition subject to the ethics-rules exception. -/
def restrictedCreditProhibited (coveredCreditRecipient authorizedByEthicsRules : Prop) : Prop :=
  coveredCreditRecipient ∧ ¬ authorizedByEthicsRules

end QuebecLaw.DepositProtection.InvestmentAndGovernance
