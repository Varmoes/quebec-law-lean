namespace QuebecLaw.Cooperatives.FormationAndCapacity

/-- Section 1. Scope extends to present and specified predecessor cooperatives. -/
def titleApplies
    (constitutedContinuedOrAmalgamatedUnderAct previouslyGovernedByListedPredecessorAct : Prop) : Prop :=
  constitutedContinuedOrAmalgamatedUnderAct ∨ previouslyGovernedByListedPredecessorAct

/-- Section 2. Québec jurisdiction and excluded trust, deposit, investment, venture and financial cooperative objects. -/
def constitutionObjectEligible
    (quebecLegislativeAuthority trustCompanyActivities depositInstitutionActivities investmentOrVenture financialServicesCooperativePurpose : Prop) : Prop :=
  quebecLegislativeAuthority ∧ ¬ (trustCompanyActivities ∨ depositInstitutionActivities ∨ investmentOrVenture ∨ financialServicesCooperativePurpose)

/-- Section 3. Legal person operates cooperative enterprise to serve common needs. -/
def cooperativeDefinitionMet
    (legalPerson personsOrPartnershipsJoin economicSocialCulturalNeedsInCommon operatesEnterpriseUnderCooperativeRulesToMeetNeeds : Prop) : Prop :=
  legalPerson ∧ personsOrPartnershipsJoin ∧ economicSocialCulturalNeedsInCommon ∧ operatesEnterpriseUnderCooperativeRulesToMeetNeeds

/-- Section 4. Eight cooperative-action rules across membership, voting, capital and community duties. -/
def cooperativeGovernanceCompliant
    (votes : Nat) (actualServiceUse cooperativeCanProvideServices proxyVoting limitedNonSpeculativeInterest generalReserve lawfulSurplusAllocation cooperationPromoted trainingAndPublicInformation communitySustainableDevelopmentSupported : Prop) : Prop :=
  actualServiceUse ∧ cooperativeCanProvideServices ∧ votes ≤ 1 ∧ ¬ proxyVoting ∧ limitedNonSpeculativeInterest ∧ generalReserve ∧ lawfulSurplusAllocation ∧ cooperationPromoted ∧ trainingAndPublicInformation ∧ communitySustainableDevelopmentSupported

/-- Section 5. Ratification transfers rights and obligations without itself novating; former actor has mandatary rights and duties. -/
def preconstitutionDeedBindsCooperative
    (doneInInterestBeforeConstitution ratifiedAfterConstitution : Prop) : Prop :=
  doneInInterestBeforeConstitution ∧ ratifiedAfterConstitution

/-- Section 6. Preconstitution actor needs both liability clause and warning. -/
def actorLiabilityException
    (exclusionOrLimitationClause warnsOfNonconstitutionOrNonassumption : Prop) : Prop :=
  exclusionOrLimitationClause ∧ warnsOfNonconstitutionOrNonassumption

/-- Section 7. At least five founders, ministerial application and common needs and membership gate. -/
def constitutionApplicationEligible
    (founders : Nat) (applicationAddressedToMinister foundersShareNeedsCapableOfBeingMet foundersCanActuallyUseServices section4MembershipRuleMet : Prop) : Prop :=
  5 ≤ founders ∧ applicationAddressedToMinister ∧ foundersShareNeedsCapableOfBeingMet ∧ foundersCanActuallyUseServices ∧ section4MembershipRuleMet

/-- Section 8. Full age deeming for qualifying minor founder at 14 and older. -/
def minorFounderFullAgeDeemed
    (ageYears : Nat) (cooperativeObjectConcernsMinor : Prop) : Prop :=
  cooperativeObjectConcernsMinor ∧ 14 ≤ ageYears

/-- Section 9. Required cooperative articles content, including collectivity and founder identity. Paragraph 2 repealed. -/
def articlesContentCompliant
    (name object collectivityStatusAndIdentification founderNamesAndDomiciles entityFounderAdditionalInformation : Prop) : Prop :=
  name ∧ object ∧ collectivityStatusAndIdentification ∧ founderNamesAndDomiciles ∧ entityFounderAdditionalInformation

/-- Section 10. Other lawful by-law material can be included in articles, which prevail over conflicting by-laws. -/
def articlesMayIncludeAdditionalProvision
    (permittedInBylawsByLaw permittedInArticlesByAct : Prop) : Prop :=
  permittedInBylawsByLaw ∨ permittedInArticlesByAct

/-- Section 11. Signed application and articles sent to Minister. -/
def constitutionDocumentsSent
    (applicationSignedByFounders applicationAndArticlesSentToMinister : Prop) : Prop :=
  applicationSignedByFounders ∧ applicationAndArticlesSentToMinister

/-- Section 12. Provisional secretary and domicile notices, business plan and required material. Paragraphs 1 and 3 repealed. -/
def constitutionSupportingDocuments
    (secretaryNameAndDomicileNotice cooperativeDomicileNotice planAndNeedsDocument additionalRequiredMaterials : Prop) : Prop :=
  secretaryNameAndDomicileNotice ∧ cooperativeDomicileNotice ∧ planAndNeedsDocument ∧ additionalRequiredMaterials

/-- Section 13. Archived timing language for Minister’s constitution power, complete submission and Conseil notice. -/
def ministerConstitutionTiming
    (daysSinceNotice : Nat) (completeSubmission councilNotifiedWithApplicationAndArticles councilResponded ministerDeemsAdvisable : Prop) : Prop :=
  completeSubmission ∧ councilNotifiedWithApplicationAndArticles ∧ (daysSinceNotice ≤ 15 ∨ councilResponded) ∧ ministerDeemsAdvisable

/-- Section 14. Legal personality from articles date. -/
def cooperativeHasPersonality
    (date dateIndicatedInArticles : Nat) (articlesValid : Prop) : Prop :=
  articlesValid ∧ dateIndicatedInArticles ≤ date

/-- Section 15. Applies legal-publicity statute naming conditions. -/
def nameMeetsPublicityActRequirements
    (compliesWithSection17OfPublicityAct : Prop) : Prop :=
  compliesWithSection17OfPublicityAct

/-- Section 16. Name must use statutory cooperative term and outsiders cannot use it as a name or self-reference. -/
def cooperativeNameCompliant
    (isCooperative nameHasStatutoryCooperativeTerm otherwiseUsesRestrictedTermForSelf : Prop) : Prop :=
   (isCooperative → nameHasStatutoryCooperativeTerm) ∧ (¬ isCooperative → ¬ (nameHasStatutoryCooperativeTerm ∨ otherwiseUsesRestrictedTermForSelf))

/-- Section 16.1. Collective-interest cooperative and CIC naming eligibility. -/
def mayUseCollectiveInterestDesignation
    (cooperative articlesSpecifyOperationForACollectivity : Prop) : Prop :=
  cooperative ∧ articlesSpecifyOperationForACollectivity

/-- Section 17. Name-change power for nonconformity at grant. -/
def ministerMayOrderNameChange
    (nameDidNotConformToLawAtGrant : Prop) : Prop :=
  nameDidNotConformToLawAtGrant

/-- Section 17.1. Predecision opportunity for interested parties to present observations. -/
def nameDecisionProcedureCompliant
    (allInterestedPartiesOpportunityToPresentObservations : Prop) : Prop :=
  allInterestedPartiesOpportunityToPresentObservations

/-- Section 18. Noncompliance beyond statutory 60-day period allows ex officio renaming. -/
def ministerMayAssignNameExOfficio
    (daysSinceNotification : Nat) (validOrder failedToComply : Prop) : Prop :=
  validOrder ∧ failedToComply ∧ 60 ≤ daysSinceNotification

/-- Section 19. Triplicate name-change certificate with allocated copies and registrar deposit. -/
def exOfficioNameCertificateCompliant
    (copies : Nat) (ministerRegisteredOne cooperativeReceivedOne registrarDepositedThird : Prop) : Prop :=
  copies = 3 ∧ ministerRegisteredOne ∧ cooperativeReceivedOne ∧ registrarDepositedThird

/-- Section 20. Alternate name declaration and legible articles name on enumerated documents. -/
def alternateNameCompliant
    (usesAlternateName filedPublicityDeclaration articlesNameLegibleOnCoveredDocuments : Prop) : Prop :=
   (usesAlternateName → filedPublicityDeclaration) ∧ articlesNameLegibleOnCoveredDocuments

/-- Section 21. General organization meeting within six months. -/
def organizationMeetingTimely
    (withinSixMonthsOfConstitution : Prop) : Prop :=
  withinSixMonthsOfConstitution

/-- Section 22. Provisional secretary or fallback call by two founders. -/
def organizationMeetingCallValid
    (provisionalSecretaryCalls secretaryAbsentUnableOrRefuses : Prop) (foundersCalling : Nat) : Prop :=
  provisionalSecretaryCalls ∨ (secretaryAbsentUnableOrRefuses ∧ 2 ≤ foundersCalling)

/-- Section 23. Timely qualifying declaration entitles person or partnership to meeting notice. -/
def applicantMustBeCalled
    (sentQualifyingMembershipDeclarationToSecretaryBeforeNotice : Prop) : Prop :=
  sentQualifyingMembershipDeclarationToSecretaryBeforeNotice

/-- Section 24. Three obligatory meeting steps. Subparagraph 3 repealed. -/
def mandatoryOrganizationMeetingBusiness
    (adoptBylaws electDirectors appointAuditor : Prop) : Prop :=
  adoptBylaws ∧ electDirectors ∧ appointAuditor

/-- Section 26. Civil rights to attain objects and capacity to act outside Québec. -/
def cooperativeCivilPowers
    (forObjects activityWithinOrOutsideQuebec : Prop) : Prop :=
  forObjects ∧ activityWithinOrOutsideQuebec

/-- Section 27. Up to 10% of price paid in shares, bonds or other securities. Paragraphs 3 and 4 repealed. -/
def securitiesPaymentPermitted
    (memberOrAuxiliaryMember paymentForProduceOrServices : Prop) (price securitiesPayment : Nat) : Prop :=
  memberOrAuxiliaryMember ∧ paymentForProduceOrServices ∧ 10 * securitiesPayment ≤ price

/-- Section 28. Four assistance routes, including 12-month limit for investment assistance. -/
def financialAssistanceAuthorized
    (pursuesObject assistsPersonOrPartnershipToBuildBusiness assistsPersonToObtainNeededWorkEquipment assistsMemberOrEmployeeToInvest assistsEntityInWhichSecuritiesHeld : Prop) (months : Nat) : Prop :=
  pursuesObject ∧ (assistsPersonOrPartnershipToBuildBusiness ∨ assistsPersonToObtainNeededWorkEquipment ∨ (assistsMemberOrEmployeeToInvest ∧ months ≤ 12) ∨ assistsEntityInWhichSecuritiesHeld)

/-- Section 29. Register deposit or availability alone does not impute awareness except section 98 information. -/
def mereAvailabilityInsufficientNotice
    (soleBasisRegisterDepositOrHeadOfficeAvailability publicityAct98Information : Prop) : Prop :=
  soleBasisRegisterDepositOrHeadOfficeAvailability ∧ ¬ publicityAct98Information

/-- Section 30. Four statutory classes of third-party presumptions. -/
def ordinaryThirdPartyPresumption
    (conformingObjectsAndPowers truthOfQualifyingDocuments officerValidOfficeAndAuthority documentsValidAndBinding : Prop) : Prop :=
  conformingObjectsAndPowers ∨ truthOfQualifyingDocuments ∨ officerValidOfficeAndAuthority ∨ documentsValidAndBinding

/-- Section 31. Both sections 29–30 disapplied for bad faith or attributed knowledge from position or relationship. -/
def thirdPartyPresumptionsUnavailable
    (badFaith oughtToKnowByPositionOrRelationship : Prop) : Prop :=
  badFaith ∨ oughtToKnowByPositionOrRelationship

/-- Section 3. Articles may determine the collectivity served in addition to members' needs. -/
def collectiveInterestOperationAllowed (collectivityDeterminedByArticles : Prop) : Prop :=
  collectivityDeterminedByArticles

/-- Section 4. Surplus goes to reserve and proportional rebates or other lawful accessory purposes. -/
def surplusAllocationCompliant (reserveAndProportionalMemberRebates lawfulAccessoryPurposes :
    Prop) : Prop :=
  reserveAndProportionalMemberRebates ∨ lawfulAccessoryPurposes

/-- Section 8. Age deeming is separate from permission for a minor to be a founder. -/
def minorMayBeFounder (cooperativeObjectConcernsMinor : Prop) : Prop :=
  cooperativeObjectConcernsMinor

/-- Section 10. When the two instruments conflict, the articles prevail. -/
def articlesPrevailOverBylaws (provisionsConflict : Prop) : Prop :=
  provisionsConflict

/-- Section 13. Application completed by endorsement, registration and transmissions. -/
def constitutionRecordingCompliant (endorsedWithDateAndSignature applicationAndArticlesRegistered
    copySentToCooperativeOrRepresentative certifiedArticlesSentToRegistrar
    secretaryAndDomicileNoticesEnclosed certifiedArticlesSentWithInitialDeclaration
    registrarDepositedMaterials : Prop) : Prop :=
  endorsedWithDateAndSignature ∧ applicationAndArticlesRegistered ∧
    copySentToCooperativeOrRepresentative ∧ certifiedArticlesSentToRegistrar ∧
    (secretaryAndDomicileNoticesEnclosed ∨ certifiedArticlesSentWithInitialDeclaration) ∧
    registrarDepositedMaterials

/-- Section 23. Founders who applied for constitution may reject the declaration before the meeting. -/
def additionalFounder (sentQualifyingDeclarationBeforeNotice rejectedBeforeMeetingBySignatoryFounders :
    Prop) : Prop :=
  sentQualifyingDeclarationBeforeNotice ∧ ¬ rejectedBeforeMeetingBySignatoryFounders

/-- Section 24. Optional business at the organization meeting. -/
def organizationMeetingMayAddress (ratificationOfPreconstitutionDeed cooperativeAffairsMeasure
    applicableFederationAffiliationApplication : Prop) : Prop :=
  ratificationOfPreconstitutionDeed ∨ cooperativeAffairsMeasure ∨
    applicableFederationAffiliationApplication

/-- Section 27. Other operative cooperative powers. -/
def cooperativeMayAssignClaim (qualifyingPresentOrFutureClaimsOrSharePayments
    civilCodeAssignmentConditionsMet : Prop) : Prop :=
  qualifyingPresentOrFutureClaimsOrSharePayments ∧ civilCodeAssignmentConditionsMet

def cooperativeMayEncumber (propertyDeliveredByMembers authorizingAgreementWithMembers : Prop) :
    Prop :=
  propertyDeliveredByMembers ∧ authorizingAgreementWithMembers

def cooperativeMayRetainAmount (claim balanceOwing retention : Nat) : Prop :=
  retention ≤ claim ∧ retention ≤ balanceOwing

def cooperativeMayConfiscateSharesAndCompensate (claimAgainstShareholder matchingShares : Prop) :
    Prop :=
  claimAgainstShareholder ∧ matchingShares

end QuebecLaw.Cooperatives.FormationAndCapacity
