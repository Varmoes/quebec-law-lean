namespace QuebecLaw.PublicService.EthicsRegulation

/-- Section 4 includes attempted acquisition of confidential information. -/
def obtainingInformationProhibited (confidential requiredForDuties obtainedOrAttempted : Prop) :
    Prop :=
  confidential ∧ ¬ requiredForDuties ∧ obtainedOrAttempted

/-- Section 6. Both customary character and modest value are required. -/
def mayAcceptBenefit (customary modestValue : Prop) : Prop :=
  customary ∧ modestValue

/-- Section 7. State property and work information each support the prohibition. -/
def privateUseProhibited (statePropertyOrWorkInformation benefitsThirdParty : Prop) : Prop :=
  statePropertyOrWorkInformation ∧ benefitsThirdParty

/-- Section 8. The need for prior permission turns on the subject matter. -/
def priorPermissionRequired (publicationOrInterview concernsDutiesOrAgencyActivities : Prop) :
    Prop :=
  publicationOrInterview ∧ concernsDutiesOrAgencyActivities

/-- Section 12. The prohibition follows the same proceeding, negotiation or transaction. -/
def formerOfficerActingProhibited (ceasedPublicDuties previouslyActedInMatter
    actingForAnotherInSameMatter : Prop) : Prop :=
  ceasedPublicDuties ∧ previouslyActedInMatter ∧ actingForAnotherInSameMatter

/-- Section 15. Count elapsed working days under the applicable calendar rules. -/
def provisionalSuspensionNoticeComplies (writtenDecisionDelivered
    availableAppealAndProcedureIndicated : Prop) (workingDaysAfterDecision : Nat) : Prop :=
  writtenDecisionDelivered ∧ availableAppealAndProcedureIndicated ∧ workingDaysAfterDecision ≤ 2

end QuebecLaw.PublicService.EthicsRegulation
