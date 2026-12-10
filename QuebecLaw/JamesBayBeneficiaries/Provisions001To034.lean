namespace QuebecLaw.JamesBayBeneficiaries.Provisions001To034

/-- Section 1. Beneficiary definition subject to context. -/
def StatutoryBeneficiaryClassified
    (fallsWithinDivisionThreeOrFivePointOne contextRequiresDifferentMeaning : Prop) : Prop :=
  fallsWithinDivisionThreeOrFivePointOne ∧ ¬ contextRequiresDifferentMeaning

/-- Section 2. Territorial scope by two historical boundary extension Acts. -/
def StatutoryTerritorialScopeApplies
    (withinTerritoryDefinedByBoundaryExtensionActs : Prop) : Prop :=
  withinTerritoryDefinedByBoundaryExtensionActs

/-- Section 3. Category delimitation follows referenced land regime. -/
def JamesBayLandCategoryDelimitationSatisfied
    (coveredLandCategory delimitedUnderApplicableLandRegimeAct : Prop) : Prop :=
  coveredLandCategory ∧ delimitedUnderApplicableLandRegimeAct

/-- Section 4. Published special order may provisionally delimit land. -/
def ProvisionalTerritorialOrderAvailable
    (landNotYetDelimitedUnderThree governmentSpecialOrder publishedInGazette : Prop) : Prop :=
  landNotYetDelimitedUnderThree ∧ governmentSpecialOrder ∧ publishedInGazette

/-- Section 5. Rights may be invoked by enrolled or eligible Cree and Naskapi beneficiaries. -/
def CreeOrNaskapiBeneficiaryRightsInvocable
    (creeOrNaskapiEnrolledOrEntitled rightRecognizedByLaw : Prop) : Prop :=
  creeOrNaskapiEnrolledOrEntitled ∧ rightRecognizedByLaw

/-- Section 6. Four alternative historical qualifications measured on November 15, 1974. -/
def CreeBaselineEnrollmentEligible
    (qualifyingHistoricMembershipOrEntitlement creeAncestryAndOrdinaryResidence historicCommunityRecognition qualifyingAdoption : Prop) : Prop :=
  qualifyingHistoricMembershipOrEntitlement ∨ creeAncestryAndOrdinaryResidence ∨ historicCommunityRecognition ∨ qualifyingAdoption

/-- Section 7. Descent or qualifying adoption eligibility on or after November 16, 1974. -/
def CreeDescendantEnrollmentEligible
    (qualifyingDescent childAdoptedAsMinorByQualifyingPerson : Prop) (date : Nat) : Prop :=
  19741116 ≤ date ∧ (qualifyingDescent ∨ childAdoptedAsMinorByQualifyingPerson)

/-- Section 8. Discretionary community request for omitted eligible person of Cree ancestry. -/
def CreeCommunityDiscretionaryEnrollmentAvailable
    (creeAncestry bornInTerritory ordinarilyResident omittedDespiteOriginalEntitlement : Prop) : Prop :=
  creeAncestry ∧ (bornInTerritory ∨ ordinarilyResident) ∧ omittedDespiteOriginalEntitlement

/-- Section 11.1. Four alternative historical qualifications measured on June 30, 1977. -/
def NaskapiBaselineEnrollmentEligible
    (qualifyingHistoricMembershipOrEntitlement naskapiAncestryAndOrdinaryResidence historicCommunityRecognition qualifyingAdoption : Prop) : Prop :=
  qualifyingHistoricMembershipOrEntitlement ∨ naskapiAncestryAndOrdinaryResidence ∨ historicCommunityRecognition ∨ qualifyingAdoption

/-- Section 11.2. Descent or qualifying adoption on or after July 1, 1977. -/
def NaskapiDescendantEnrollmentEligible
    (qualifyingDescent childAdoptedAsMinorByQualifyingPerson : Prop) (date : Nat) : Prop :=
  19770701 ≤ date ∧ (qualifyingDescent ∨ childAdoptedAsMinorByQualifyingPerson)

/-- Section 11.3. Discretionary community request for omitted eligible person of Naskapi ancestry. -/
def NaskapiCommunityDiscretionaryEnrollmentAvailable
    (naskapiAncestry bornInTerritory ordinarilyResident omittedDespiteOriginalEntitlement : Prop) : Prop :=
  naskapiAncestry ∧ (bornInTerritory ∨ ordinarilyResident) ∧ omittedDespiteOriginalEntitlement

/-- Section 12. Ten-year absence and external domicile gate, subject to deemed presence. -/
def BeneficiaryRightsSuspendedByAbsence
    (coveredCreeOrNaskapiBeneficiary domiciledOutside statutoryDeemedPresenceApplies : Prop) (consecutiveYearsAbsent : Nat) : Prop :=
  coveredCreeOrNaskapiBeneficiary ∧ domiciledOutside ∧ ¬ statutoryDeemedPresenceApplies ∧ 10 ≤ consecutiveYearsAbsent

/-- Section 12.1. Deemed domicile and presence for qualifying absence or accompanying dependent. -/
def CreeDeemedTerritorialDomicileApplies
    (creeBeneficiary qualifyingReasonForLivingOutsideStillApplies accompanyingDependentOfQualifyingBeneficiary : Prop) : Prop :=
  creeBeneficiary ∧ (qualifyingReasonForLivingOutsideStillApplies ∨ accompanyingDependentOfQualifyingBeneficiary)

/-- Section 13. Recognition resolution approved by majority of council members. -/
def CommunityMemberRecognitionSatisfied
    (councilResolutionPassed : Prop) (members supportingMembers : Nat) : Prop :=
  councilResolutionPassed ∧ supportingMembers ≤ members ∧ members < 2 * supportingMembers

/-- Section 14. Qualifying adoption of minor by law or community custom. -/
def MinorAdoptionRecognized
    (minor adoptionUnderCanadianLaw underCreeOrNaskapiCustom : Prop) : Prop :=
  minor ∧ (adoptionUnderCanadianLaw ∨ underCreeOrNaskapiCustom)

/-- Section 15. Appointed Secretary General handles Cree and Naskapi registration. -/
def SecretaryGeneralAppointmentSatisfied
    (appointedByMinisterDesignatedByGovernment : Prop) : Prop :=
  appointedByMinisterDesignatedByGovernment

/-- Section 16. Records for both nations, dated changes and Cree community lists. -/
def CreeAndNaskapiRegisterDutySatisfied
    (separateRegisters maintainedEligibleNames recordsEntryAndDeletionDates includesCreeCommunityLists : Prop) : Prop :=
  separateRegisters ∧ maintainedEligibleNames ∧ recordsEntryAndDeletionDates ∧ includesCreeCommunityLists

/-- Section 17. Secretary General may add qualifying names or delete ineligible names. -/
def RegisterChangeAvailable
    (eligibleToBeListed : Bool) (addName : Bool) : Prop :=
  eligibleToBeListed = addName

/-- Section 18. Each Cree beneficiary on exactly one community list. -/
def CreeCommunitySingleEnrollmentSatisfied
    (creeBeneficiary : Prop) (communityListsEnrolledOn : Nat) : Prop :=
  creeBeneficiary → communityListsEnrolledOn = 1

/-- Section 19.1. Local registry authority and duties for Naskapi community. -/
def NaskapiLocalRegistryDutySatisfied
    (officerOfEligibleKind appointedByGovernment listMaintained immediateNoticeOfRegisterChangingItems : Prop) : Prop :=
  officerOfEligibleKind ∧ appointedByGovernment ∧ listMaintained ∧ immediateNoticeOfRegisterChangingItems

/-- Section 20. No person may be enrolled on multiple statutory lists. -/
def BeneficiaryListMultiplicityPermitted
    (numberOfLists : Nat) : Prop :=
  numberOfLists ≤ 1

/-- Section 21. Statutory appeal board constituted by one designated judge. -/
def BeneficiaryAppealBoardCompositionSatisfied
    (courtOfQuebecJudge designatedByGovernment : Prop) (judges : Nat) : Prop :=
  courtOfQuebecJudge ∧ designatedByGovernment ∧ judges = 1

/-- Section 22. Six-month appeal window after covered register decision. -/
def BeneficiaryRegisterAppealTimely
    (qualifyingDecisionNotifiedBySecretaryGeneral : Prop) (monthsAfterNotification : Nat) : Prop :=
  qualifyingDecisionNotifiedBySecretaryGeneral ∧ monthsAfterNotification ≤ 6

/-- Section 23. Appeal under division may be brought once. -/
def BeneficiaryRegisterAppealAvailable
    (numberOfEarlierAppeals : Nat) : Prop :=
  numberOfEarlierAppeals = 0

/-- Section 24. Four statutory standing routes. -/
def BeneficiaryAppealStandingSatisfied
    (affectedByListChange affectedByCreeOrNaskapiRegisterChange applicationRefused eligibleCouncilOrSuccessor : Prop) : Prop :=
  affectedByListChange ∨ affectedByCreeOrNaskapiRegisterChange ∨ applicationRefused ∨ eligibleCouncilOrSuccessor

/-- Section 25. Secretary General notifies specified federal minister of appeals. -/
def FederalMinisterAppealNoticeRequired
    (appealUnderDivision : Prop) : Prop :=
  appealUnderDivision

/-- Section 25.1. Inuit enrollment criteria and attendant rights. -/
def InuitEnrollmentCoreEligibilitySatisfied
    (living canadianCitizen inukUnderInuitCustoms identifiedAsInuk qualifyingCommunityTies : Prop) : Prop :=
  living ∧ canadianCitizen ∧ inukUnderInuitCustoms ∧ identifiedAsInuk ∧ qualifyingCommunityTies

/-- Section 25.2. Other agreement enrollment bar with exceptions. -/
def OtherLandClaimsEnrollmentBarApplies
    (enrolledUnderOtherCanadianAgreement agreementAffectsInuitOfNunavik priorEnrollmentAbandonedAndProven : Prop) : Prop :=
  enrolledUnderOtherCanadianAgreement ∧ ¬ agreementAffectsInuitOfNunavik ∧ ¬ priorEnrollmentAbandonedAndProven

/-- Section 25.3. Communication to person and Enrollment Office. -/
def InuitListDecisionCommunicationSatisfied
    (secretaryGeneralDecisionUnder20 sentToPerson sentToEnrollmentOffice : Prop) : Prop :=
  secretaryGeneralDecisionUnder20 → sentToPerson ∧ sentToEnrollmentOffice

/-- Section 25.4. Discretionary enrollment review for qualifying prior spouse status and subsequent event. -/
def ExistingSpousalEnrollmentReviewAvailable
    (eligibleEnrollmentBeforeMay2006BasedOnSpouseStatus qualifyingEventOnOrAfterMay2006 reasonableGroundsForInsufficientCommunityTies : Prop) : Prop :=
  eligibleEnrollmentBeforeMay2006BasedOnSpouseStatus ∧ qualifyingEventOnOrAfterMay2006 ∧ reasonableGroundsForInsufficientCommunityTies

end QuebecLaw.JamesBayBeneficiaries.Provisions001To034
