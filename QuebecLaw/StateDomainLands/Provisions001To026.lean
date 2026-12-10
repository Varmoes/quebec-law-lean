namespace QuebecLaw.StateDomainLands.Provisions001To026

/-- T-8.1, s. 1: Act applies to all lands in the domain of the State. -/
def StateDomainLandActApplies (formsPartOfStateDomain : Prop) : Prop :=
  formsPartOfStateDomain

/-- T-8.1, s. 2: Minister exercises ownership powers over State lands under ministerial authority. -/
def MinisterExercisesStateLandOwnershipPowers (formsPartOfStateDomain underMinisterAuthority : Prop) : Prop :=
  formsPartOfStateDomain ∧ underMinisterAuthority

/-- T-8.1, s. 3: Residual authority where another minister or public body has no authority from a listed instrument. -/
def DefaultStateLandAuthorityApplies (formsPartOfStateDomain otherMinisterOrBodyHasAuthorityByListedInstrument : Prop) : Prop :=
  formsPartOfStateDomain ∧ ¬ otherMinisterOrBodyHasAuthorityByListedInstrument

/-- T-8.1, s. 4: Alternative statutory public-body criteria. -/
def StateLandsPublicBody (majorityAppointedByGovernmentOrMinister legallySubjectToPublicServiceAppointments capitalInStateDomain : Prop) : Prop :=
  majorityAppointedByGovernmentOrMinister ∨ legallySubjectToPublicServiceAppointments ∨ capitalInStateDomain

/-- T-8.1, s. 5: Expropriation gate for immovable rights for benefit of State domain. -/
def StateLandRightExpropriationAuthorized (immovableRight benefitsStateDomain governmentAuthorized ministerConsidersPublicInterest : Prop) : Prop :=
  immovableRight ∧ benefitsStateDomain ∧ governmentAuthorized ∧ ministerConsidersPublicInterest

/-- T-8.1, s. 6: Authority transfer by notice to another government minister. -/
def StateLandAuthorityTransferredByMinister (ministerHasAuthority transferToOtherGovernmentMinister transferByNotice : Prop) : Prop :=
  ministerHasAuthority ∧ transferToOtherGovernmentMinister ∧ transferByNotice

/-- T-8.1, s. 7: Return by notice of authority no longer suitable for holder's statutory functions. -/
def StateLandAuthorityMayReturnByNotice (otherMinisterOrPublicBodyHoldsAuthorityByListedInstrument holderJudgesNoLongerSuitable transferByNotice : Prop) : Prop :=
  otherMinisterOrPublicBodyHoldsAuthorityByListedInstrument ∧ holderJudgesNoLongerSuitable ∧ transferByNotice

/-- T-8.1, s. 8: Entrustment of land management by notice to another minister. -/
def StateLandManagementEntrustmentByNotice (landUnderMinisterAuthorityOrManagement entrustedToOtherMinister noticeSpecifiesPurposesAndConditions : Prop) : Prop :=
  landUnderMinisterAuthorityOrManagement ∧ entrustedToOtherMinister ∧ noticeSpecifiesPurposesAndConditions

/-- T-8.1, s. 9: Immediate return by notice where entrusted management is no longer needed. -/
def StateLandMinisterMustReturnManagement (managementEntrustedToOtherMinister noLongerRequiredForPurposes : Prop) : Prop :=
  managementEntrustedToOtherMinister ∧ noLongerRequiredForPurposes

/-- T-8.1, s. 10: Immediate return duty for a public body when land is no longer suitable. -/
def StateLandPublicBodyMustReturnManagement (managementEntrustedByGovernmentOrder noLongerSuitableForOrderPurposes : Prop) : Prop :=
  managementEntrustedByGovernmentOrder ∧ noLongerSuitableForOrderPurposes

/-- T-8.1, s. 11: Government return power for land under sections 6 through 10. -/
def GovernmentMayReturnStateLandToMinister (coveredBySections6Through10 governmentJudgesNoLongerSuitableForAssignedPurpose : Prop) : Prop :=
  coveredBySections6Through10 ∧ governmentJudgesNoLongerSuitableForAssignedPurpose

/-- T-8.1, s. 12: Minister may entrust management or grant rights to Canada or its department or agency. -/
def StateLandFederalEntrustmentOrGrantAvailable (ministerHoldsAuthority recipientIsCanadaDepartmentOrAgency : Prop) : Prop :=
  ministerHoldsAuthority ∧ recipientIsCanadaDepartmentOrAgency

/-- T-8.1, s. 13: Applicable regulatory fees for transfers under sections 10 or 12. -/
def StateLandTransferSubjectToRegulatoryFee (transferUnderSection10Or12 applicableFeeFixedByRegulation : Prop) : Prop :=
  transferUnderSection10Or12 ∧ applicableFeeFixedByRegulation

/-- T-8.1, s. 13.1: Extends sections 7, 9 and 10 paragraph 2 to earlier transfers. -/
def StateLandReturnExtensionToPriorTransfers (transferredBeforeMay27Of1987 listedReturnProvision : Prop) : Prop :=
  transferredBeforeMay27Of1987 ∧ listedReturnProvision

/-- T-8.1, s. 13.2: Authority extends to State-domain buildings, movables and improvements situated on land. -/
def StateLandAuthorityExtendsToPropertyOnLand (buildingMovableOrImprovement situatedOnLand formsPartOfStateDomain : Prop) : Prop :=
  buildingMovableOrImprovement ∧ situatedOnLand ∧ formsPartOfStateDomain

/-- T-8.1, s. 13.3: Management delegation by ministerial agreement to a legal person. -/
def StateLandManagementDelegationAvailable (ministerAgreement recipientLegalPerson coveredStateLandOrProperty exerciseOfStatutoryOrRegulatoryPowers : Prop) : Prop :=
  ministerAgreement ∧ recipientLegalPerson ∧ coveredStateLandOrProperty ∧ exerciseOfStatutoryOrRegulatoryPowers

/-- T-8.1, s. 13.4: Required powers, exercise conditions and remuneration method where applicable. -/
def StateLandDelegationAgreementContentsSatisfied (definesPowers fixesAllConditions remunerationApplicable fixesMethodOfRemuneration : Prop) : Prop :=
  definesPowers ∧ fixesAllConditions ∧ (remunerationApplicable → fixesMethodOfRemuneration)

/-- T-8.1, s. 13.5: Agreed management expenses may be withheld from sums collected under delegated powers. -/
def StateLandManagementExpensesMayBeWithheld (agreementDeterminesPayableAmount agreementAuthorizesWithholding sumsCollectedThroughDelegatedPowers : Prop) : Prop :=
  agreementDeterminesPayableAmount ∧ agreementAuthorizesWithholding ∧ sumsCollectedThroughDelegatedPowers

/-- T-8.1, s. 13.6: Delegated legal person deemed public body and subject to A-2.1 for this division. -/
def StateLandDelegateSubjectToAccessAct (legalPersonWithinDelegationDivision : Prop) : Prop :=
  legalPersonWithinDelegationDivision

/-- T-8.1, s. 13.7: Acts exercising section 13.3 powers do not bind the Government. -/
def StateLandDelegatedActDoesNotBindGovernment (legalPersonActInExerciseOfSection13Point3Powers : Prop) : Prop :=
  legalPersonActInExerciseOfSection13Point3Powers

/-- T-8.1, s. 17: Survey instructions, prior authorization exception and filing requirements. -/
def StateLandSurveyRequirementsSatisfied (instructionsFollowed surveyByAnotherMinister priorAuthorization documentsFiled : Prop) : Prop :=
  instructionsFollowed ∧ (surveyByAnotherMinister ∨ priorAuthorization) ∧ documentsFiled

/-- T-8.1, s. 17.1: Survey work excluded from the A-18.1 classification of forest development activity. -/
def StateLandSurveyExcludedFromForestDevelopment (surveyWork : Prop) : Prop :=
  surveyWork

/-- T-8.1, s. 18: Limits municipal refusal on specified grounds for two qualifying cadastral pathways tied to May 27, 1987. -/
def StateLandCadastralPermitRefusalGroundBarred (landUnderMinister soleGroundListedByLawNonconformity makesValidTitlePossibleForHistoricUntitledOrPrecariousOccupant increasesAreaWithHistoricallyValidTitle : Prop) : Prop :=
  landUnderMinister ∧ soleGroundListedByLawNonconformity ∧ (makesValidTitlePossibleForHistoricUntitledOrPrecariousOccupant ∨ increasesAreaWithHistoricallyValidTitle)

end QuebecLaw.StateDomainLands.Provisions001To026
