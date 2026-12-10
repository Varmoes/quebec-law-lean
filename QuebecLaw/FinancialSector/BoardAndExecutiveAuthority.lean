namespace QuebecLaw.FinancialSector.BoardAndExecutiveAuthority

structure DirectorEligibilityFacts where
  subjectToSection7ActOrOfficerOfSubjectEntity : Bool
  appointingChiefExecutive : Bool
  incompatibleFindingOfGuiltWithinLookbackOrDuringTerm : Bool
  pardoned : Bool
  missedRequiredFiling : Bool
  amountExigible : Bool
  complyingWithPaymentAgreement : Bool
  recoveryLegallySuspended : Bool

def disqualified19_24 (f : DirectorEligibilityFacts) : Bool :=
  (f.subjectToSection7ActOrOfficerOfSubjectEntity && !f.appointingChiefExecutive) ||
    (f.incompatibleFindingOfGuiltWithinLookbackOrDuringTerm && !f.pardoned) ||
    f.missedRequiredFiling ||
    (f.amountExigible && !f.complyingWithPaymentAgreement && !f.recoveryLegallySuspended)

def absenceCreatesVacancy19_26 (meetsBoardSpecifiedAbsenceCount boardSpecifiedCircumstances :
    Bool) : Bool :=
  meetsBoardSpecifiedAbsenceCount && boardSpecifiedCircumstances

def vacancyFilledProperly19_26 (appointmentRulesFollowed : Bool) : Bool :=
  appointmentRulesFollowed

def meetingCalledProperly19_27 (calledByChair : Bool) : Bool :=
  calledByChair

def quorum19_28 (totalMembers presentMembers : Nat) (chiefExecutiveOrChairPresent : Bool) : Bool :=
  presentMembers <= totalMembers && presentMembers * 2 > totalMembers && chiefExecutiveOrChairPresent

def remoteVotePermitted19_29 (immediateCommunicationAmongAll votesLaterVerifiable secretRequested
    secrecyProtected : Bool) : Bool :=
  immediateCommunicationAmongAll && votesLaterVerifiable &&
    (!secretRequested || secrecyProtected)

inductive ListedBoardFunction where
  | investmentPoliciesAndBudgetEstimates
  | staffingPlanBylaw
  | committeeOversight
  | appointRecommendedOfficers
  | technologyInvestmentAndInformationManagement
  | boardDelegationsAndSigningAuthority
  | ministerialReporting
  | resourceRecommendations

def listedBoardFunctionConditions19_30 (chiefExecutiveRecommended ministerSubmittedMatter : Bool) :
    ListedBoardFunction → Bool
  | .appointRecommendedOfficers => chiefExecutiveRecommended
  | .ministerialReporting => ministerSubmittedMatter
  | _ => true

inductive BoardRecipient where
  | board
  | memberOtherThanChiefExecutive
  | chiefExecutive
  | other
  deriving DecidableEq

def boardRestrictionApplies19_31 (actor : BoardRecipient) : Bool :=
  actor == .board || actor == .memberOtherThanChiefExecutive

def disclosureProhibited19_31 (recipient : BoardRecipient)
    (directlyOrIndirectlyIdentifiesSubjectOfSection7Act : Bool) : Bool :=
  boardRestrictionApplies19_31 recipient && directlyOrIndirectlyIdentifiesSubjectOfSection7Act

def usualSignatureConditions19_32 (signedByPersonAuthorizedByBoardBylaw automaticSignature
    bylawAuthorizesAutomationForDocument : Bool) : Bool :=
  signedByPersonAuthorizedByBoardBylaw &&
    (!automaticSignature || bylawAuthorizesAutomationForDocument)

def boardMinutesAuthentic19_33 (approvedByBoard certifiedTrueByChairOrAuthorizedBoardMember :
    Bool) : Bool :=
  approvedByBoard && certifiedTrueByChairOrAuthorizedBoardMember

def chiefExecutiveFunctions21 (section7Act subjectOfAct : Bool) : Bool :=
  section7Act && subjectOfAct

def substituteDesignationEffective22 (chiefExecutiveAbsentOrUnable staffMemberDesignatedByBoard
    instrumentSignedByChair : Bool) : Bool :=
  chiefExecutiveAbsentOrUnable && staffMemberDesignatedByBoard && instrumentSignedByChair

def substitutePublicationSufficient22 (gazettePublished authorityBulletinPublished : Bool) : Bool :=
  gazettePublished && authorityBulletinPublished

def superintendentRecommendationCount23 (count : Nat) : Bool :=
  3 <= count && count <= 5

def properlyServedOnSecretary23 (documentForAuthority servedOnSecretary : Bool) : Bool :=
  documentForAuthority && servedOnSecretary

inductive DelegablePowerKind where
  | regulation
  | generalInstructionOrPolicyStatement
  | guideline
  | otherPowerUnderSection7Act

def delegationPermitted24 (permittedByApplicableLaw qualifyingDesignee : Bool) :
    DelegablePowerKind → Bool
  | .otherPowerUnderSection7Act => permittedByApplicableLaw && qualifyingDesignee
  | _ => false

def subdelegationPermitted24 (validDelegation instrumentAuthorizesSubdelegationOfPower
    instrumentIdentifiesSubdelegate : Bool) : Bool :=
  validDelegation && instrumentAuthorizesSubdelegationOfPower && instrumentIdentifiesSubdelegate

def staffSigningAuthorizationEffective24_1 (bulletinNoticePublished applicableEffectiveDateReached :
    Bool) : Bool :=
  bulletinNoticePublished && applicableEffectiveDateReached

def signatureConditions24_1 (signedByChiefExecutive
    signedByAuthorizedStaffWithinAdministrativeUnitFunctions automaticSignature
    chiefExecutiveAuthorizedAutomationForDocument : Bool) : Bool :=
  (signedByChiefExecutive || signedByAuthorizedStaffWithinAdministrativeUnitFunctions) &&
    (!automaticSignature || chiefExecutiveAuthorizedAutomationForDocument)

def recordAuthentic25 (fromAuthorityOrInRecords certifiedTrueByEligiblePerson : Bool) : Bool :=
  fromAuthorityOrInRecords && certifiedTrueByEligiblePerson

def attestationProvesContentsUntilContrary25_0_1 (issuedByAuthority relevantAdministration
    proofToContrary : Bool) : Bool :=
  issuedByAuthority && relevantAdministration && !proofToContrary

def technologyRequirementAuthorized25_2 (formalityUnderApplicableAct caseNotExpresslyProvided :
    Bool) : Bool :=
  formalityUnderApplicableAct && caseNotExpresslyProvided

def staffingBylawSufficient26 (includesStaffingPlanSelectionAndAppointmentRules
    conditionsMeetGovernmentTermsAndCollectiveAgreement : Bool) : Bool :=
  includesStaffingPlanSelectionAndAppointmentRules &&
    conditionsMeetGovernmentTermsAndCollectiveAgreement

def disallowedConflict27 (staffMember otherPositionOrEnterpriseInterest
    capableOfConflictingWithDuties : Bool) : Bool :=
  staffMember && otherPositionOrEnterpriseInterest && capableOfConflictingWithDuties

def inheritedOrDonatedInterestDutySatisfied27 (renouncedOrDisposedOf diligently : Bool) : Bool :=
  renouncedOrDisposedOf && diligently

def ethicsRequirementSatisfied28 (boardCodeHasRulesAndSanctions staffCodeHasRulesAndSanctions :
    Bool) : Bool :=
  boardCodeHasRulesAndSanctions && staffCodeHasRulesAndSanctions

def disclosableInterest29 (chiefExecutiveInterest enterpriseSubjectToCoveredAct : Bool) : Bool :=
  chiefExecutiveInterest && enterpriseSubjectToCoveredAct

def coveredBorrowingProhibited30 (chiefExecutiveBorrowsFromCoveredLegalPersonOrPartnership
    ministerInformedInWritingBeforehand : Bool) : Bool :=
  chiefExecutiveBorrowsFromCoveredLegalPersonOrPartnership && !ministerInformedInWritingBeforehand

end QuebecLaw.FinancialSector.BoardAndExecutiveAuthority
