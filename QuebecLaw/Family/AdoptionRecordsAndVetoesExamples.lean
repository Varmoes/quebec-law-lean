import QuebecLaw.Family.AdoptionRecordsAndVetoes

namespace QuebecLaw.Family

private def facts : AdoptionRecordDisclosureFacts where
  requester := .descendant 14 true true
  responsibleAuthorityAndApplicableRequirementsMet := true
  effectiveIdentityVeto := false
  originalNameWouldRevealProtectedParent := true
  contactRestriction := .barred

example : facts.disposition .parentOfOriginName = .discloseNameSubjectToContactTerms := rfl
example : facts.disposition .originalBirthActOrAdoptionJudgmentCopy =
    .copyWithContactDetailsRedacted := rfl
example : AdoptionRecordDisclosureFacts.disposition { facts with effectiveIdentityVeto := true }
    .adopteesOriginalName = .unavailable := rfl
example : AdoptionRecordRequester.inScope (.adoptee 13 false) .parentOfOriginName = false := rfl
example : AdoptionRecordRequester.inScope (.parentOfOrigin false) .adopteesGivenName = false := rfl
example : authorityProtectedFromIdentificationErrorLiability true false true = true := rfl
example : adoptionContactTermBreachEngagesLiabilityAndMayLeadToPunitiveDamages true true =
    true := rfl
example : parentMayRegisterPostBirthIdentityVeto 30 = true := by decide
example : parentMayRegisterPostBirthIdentityVeto 31 = false := by decide
example : postBirthIdentityVetoAndReciprocalProtectionInForce true false true = false := rfl
example : adopteeIdentityProtectedByLawForEarlierAdoption true true = false := rfl
example : mayRegisterAdoptionContactPreference
    .parentOfOrigin .adopteesFirstDegreeDescendant false = true := rfl
example : mustOfferAdoptionContactVetoChoiceBeforeDisclosure true = true := rfl
example : adoptionIdentityDisclosureCreatesContactVeto true false true = true := rfl
example : mustNotifyBeneficiaryAndOfferChoiceOnFirstRequest true true = true := rfl
example : automaticAdoptionVetoMaintainedForUnavailablePerson true true false = true := rfl
example : mustOfferChoiceWhenAutomaticVetoBeneficiaryAvailable true true = true := rfl
example : identityVetoCeasesOnFirstDeathAnniversary true = true := rfl
example : adopteeMayObtainOriginRelativeName 13 true false (.sibling 17 true) = false := rfl
example : adopteeMayObtainOriginRelativeContact true false = false := rfl
example : originRelativeMayObtainAdopteeNameAndContact (.sibling 13 true) true true = true := rfl
example : adopterMustExplainAdoptionIdentityDisclosureAndContactRules = true := rfl
example : ordinaryAdoptionParentIdentityAndDocumentRulesApply true true = false := rfl
example : foreignAdoptionConsentRulePermitsOtherIdentityOrContact
    .permitsWithoutConsent false = true := rfl
example : physicianMayObtainAdoptionMedicalInformation true true true false true = true := rfl
example : physicianMayObtainAdoptionMedicalInformation true true false true false = false := rfl
example : adoptionDisclosureDivisionExtendsToEligibleChildAndParents false true = true := rfl

end QuebecLaw.Family
