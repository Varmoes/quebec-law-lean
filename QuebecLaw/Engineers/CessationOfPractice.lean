/-! Historical partial models for I-9, r. 5. -/

namespace QuebecLaw.Engineers.CessationOfPractice

/-- Independently verify the applicable wording, including any continued effect after replacement. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 20230323 ∨ verifiedSaving)

/-- Section 1. Disposal scope and employer exclusion. -/
def cessationScope (applies : Prop) (memberCeases employeeOfExcludedEmployer coveredItem : Prop) : Prop :=
  applies ∧ (memberCeases ∧ ¬ employeeOfExcludedEmployer ∧ coveredItem)

/-- Section 2. Named entities and discretionary committee approval for other transferees. -/
def eligiblePermanentTransferee (applies : Prop) (permanentCessation listedInstitutionOrMember
    otherPersonOrAgency committeeApproval : Prop) : Prop :=
  applies ∧ (permanentCessation ∧ (listedInstitutionOrMember ∨ (otherPersonOrAgency ∧ committeeApproval)))

/-- Section 3. Executive committee determines the terms of recovery from the member or successors. -/
def recoveryTermsSetByCommittee (applies : Prop) (regulatoryExpenses incurredAgainstMemberOrSuccessors
    committeeTermsSet : Prop) : Prop :=
  applies ∧ (regulatoryExpenses ∧ incurredAgainstMemberOrSuccessors ∧ committeeTermsSet)

/-- Section 4. Registered pre-cessation notice within 21 days, with transfer or handover content. -/
def permanentNoticeCompliant (applies : Prop) (voluntaryPermanentCessation registeredMail
    secretaryNotified cessationDateIncluded arrangedTransfer transferIdentityAndAgreementProvided
    handoverDateIncluded : Prop) (daysBeforeEffect : Nat) : Prop :=
  applies ∧ (voluntaryPermanentCessation ∧ registeredMail ∧ secretaryNotified ∧ cessationDateIncluded ∧
    0 < daysBeforeEffect ∧ daysBeforeEffect ≤ 21 ∧
    (arrangedTransfer → transferIdentityAndAgreementProvided) ∧
    (¬ arrangedTransfer → handoverDateIncluded))

/-- Section 5. Fifteen-day response after death, permanent removal or permit revocation. -/
def permanentEventResponseCompliant (applies : Prop) (permanentEvent arrangedTransfer
    copySentToSecretary secretaryTookPossession : Prop) (daysAfterEvent : Nat) : Prop :=
  applies ∧ (permanentEvent ∧ daysAfterEvent ≤ 15 ∧ (arrangedTransfer → copySentToSecretary) ∧
    (¬ arrangedTransfer → secretaryTookPossession))

/-- Section 6. Secretary takes possession when arranged transfer cannot be carried out. -/
def failedTransferTriggersSecretaryCustody (applies : Prop) (arrangedTransfer cannotCarryOutTransfer :
    Prop) : Prop :=
  applies ∧ (arrangedTransfer ∧ cannotCarryOutTransfer)

/-- Section 7. 30-day notice, newspaper or individual route, follow-up for affected clients and secretary copy. -/
def permanentNoticeRouteCompliant (applies : Prop) (permanentCessation noticeContainsRequiredInformation
    properRegionalNewspaper sentToEachClient sentToClientsWhoseInterestsWarrant byTransferee
    copySentToSecretary : Prop) (daysAfterPossession publications gapDays : Nat) : Prop :=
  applies ∧ (permanentCessation ∧ daysAfterPossession ≤ 30 ∧ noticeContainsRequiredInformation ∧
    ((properRegionalNewspaper ∧ publications = 2 ∧ gapDays = 10 ∧
    sentToClientsWhoseInterestsWarrant) ∨ sentToEachClient) ∧ (byTransferee → copySentToSecretary))

/-- Section 8. Duty to safeguard client interests upon possession. -/
def clientSafeguardDuty (applies : Prop) (transfereeOrSecretary hasPossession : Prop) : Prop :=
  applies ∧ (transfereeOrSecretary ∧ hasPossession)

/-- Section 9. Right to consult and obtain copies of own documents in own record. -/
def recordAccessRight (applies : Prop) (transfereeOrSecretary ownRecord ownDocuments : Prop) : Prop :=
  applies ∧ (transfereeOrSecretary ∧ ownRecord ∧ ownDocuments)

/-- Section 10. Ten-year minimum from completion if carried out or last service otherwise. -/
def minimumRetentionElapsed (applies : Prop) (projectCarriedOut : Prop) (yearsSinceLastService
    yearsSinceCompletion : Nat) : Prop :=
  applies ∧ ((projectCarriedOut ∧ 10 ≤ yearsSinceCompletion) ∨ (¬ projectCarriedOut ∧
    10 ≤ yearsSinceLastService))

/-- Section 11. 21-day window for registered notice of voluntary temporary cessation. -/
def temporaryNoticeCompliant (applies : Prop) (voluntaryTemporaryCessation registeredMail
    secretaryNotified dateAndDurationIncluded custodianshipArranged detailsAndAgreementProvided
    secretaryInformedOfNoArrangement : Prop) (daysBeforeEffect : Nat) : Prop :=
  applies ∧ (voluntaryTemporaryCessation ∧ registeredMail ∧ secretaryNotified ∧ dateAndDurationIncluded ∧
    0 < daysBeforeEffect ∧ daysBeforeEffect ≤ 21 ∧ (custodianshipArranged → detailsAndAgreementProvided) ∧
    (¬ custodianshipArranged → secretaryInformedOfNoArrangement))

/-- Section 12. Fallback custody and 15-day transmission of provisional custodianship agreement. -/
def temporaryDisciplineSecretaryCustody (applies : Prop) (temporaryRemovalOrPermitSuspension
    noArrangedCustodian committeeCustodian : Prop) : Prop :=
  applies ∧ (temporaryRemovalOrPermitSuspension ∧ noArrangedCustodian ∧ ¬ committeeCustodian)

/-- Section 12. Fallback custody and 15-day transmission of provisional custodianship agreement. -/
def arrangedCustodyCopyTimely (applies : Prop) (temporaryRemovalOrPermitSuspension arrangedCustodian
    sentToSecretary : Prop) (daysAfterEvent : Nat) : Prop :=
  applies ∧ (temporaryRemovalOrPermitSuspension ∧ arrangedCustodian ∧ sentToSecretary ∧ daysAfterEvent ≤ 15)

/-- Section 13. Secretary custody when provisional arrangement fails. -/
def failedProvisionalCustodyTriggersSecretary (applies : Prop) (custodianshipArranged cannotCarryOut :
    Prop) : Prop :=
  applies ∧ (custodianshipArranged ∧ cannotCarryOut)

/-- Section 14. Extends sections 8 and 9 to temporary cessation. -/
def temporaryCustodianHasClientDuties (applies : Prop) (provisionalCustodianOrSecretary
    possessesCoveredItemsUnderTemporaryDivision : Prop) : Prop :=
  applies ∧ (provisionalCustodianOrSecretary ∧ possessesCoveredItemsUnderTemporaryDivision)

/-- Section 15. Section 7 notice obligation for temporary removal or practice suspension exceeding six months. -/
def temporaryCustodianHasNoticeDuty (applies : Prop) (temporaryRemovalOrPracticeSuspension : Prop)
    (durationMonths : Nat) : Prop :=
  applies ∧ (temporaryRemovalOrPracticeSuspension ∧ 6 < durationMonths)

/-- Section 16. Act-specific custody scope and 15-day deadline from effective restriction. -/
def restrictedPracticeCustodyRequired (applies : Prop) (restrictionDecision specifiesUnauthorizedActs
    coveredItemsRelateToActs : Prop) : Prop :=
  applies ∧ (restrictionDecision ∧ specifiesUnauthorizedActs ∧ coveredItemsRelateToActs)

/-- Section 16. Act-specific custody scope and 15-day deadline from effective restriction. -/
def restrictionCustodianFoundTimely (applies : Prop) (qualifiedCustodianFound : Prop)
    (daysFromRestrictionEffect : Nat) : Prop :=
  applies ∧ (qualifiedCustodianFound ∧ daysFromRestrictionEffect ≤ 15)

/-- Section 17. Extends sections 8 and 9 to restricted practice. -/
def restrictionCustodianHasClientDuties (applies : Prop) (provisionalCustodianOrSecretary
    possessesCoveredItemsUnderRestrictionDivision : Prop) : Prop :=
  applies ∧ (provisionalCustodianOrSecretary ∧ possessesCoveredItemsUnderRestrictionDivision)

/-- Section 18. Historical replacement of the regulation cited as R.R.Q. -/
def predecessorReplaced (applies : Prop) (instrumentIsRRQ1981I9r4 : Prop) : Prop :=
  applies ∧ (instrumentIsRRQ1981I9r4)

end QuebecLaw.Engineers.CessationOfPractice
