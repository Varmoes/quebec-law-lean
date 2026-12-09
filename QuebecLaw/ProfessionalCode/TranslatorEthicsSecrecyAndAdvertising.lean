namespace QuebecLaw.ProfessionalCode.TranslatorEthicsSecrecyAndAdvertising

/-- Section 27. Release from secrecy by client authority or express law. -/
def secrecyReleaseAvailable
    (clientAuthorized lawOrders lawExpresslyAuthorizes : Prop) : Prop :=
  clientAuthorized ∨ lawOrders ∨ lawExpresslyAuthorizes

/-- Section 27.1. Protective disclosure limited to the prevention purpose, imminent danger, specified recipients and necessary information. Notice and documentation tracked separately. -/
def protectiveDisclosurePermitted
    (preventionPurpose reasonableCauseOfImminentDeathOrSeriousInjury
    identifiableThreatenedPersonOrGroup authorizedRecipient informationNecessary : Prop) : Prop
    :=
  preventionPurpose ∧ reasonableCauseOfImminentDeathOrSeriousInjury ∧
    identifiableThreatenedPersonOrGroup ∧ authorizedRecipient ∧ informationNecessary

/-- Section 28. No indiscreet discussions about clients or services. -/
def clientDiscussionComplies
    (indiscreetConversationAboutClientOrServices : Prop) : Prop :=
  ¬ indiscreetConversationAboutClientOrServices

/-- Section 29. Bars use to client detriment or to seek benefit for oneself or another. -/
def confidentialInformationUsePermitted
    (clientPrejudiced purposeOfDirectOrIndirectBenefit : Prop) : Prop :=
  ¬ clientPrejudiced ∧ ¬ purposeOfDirectOrIndirectBenefit

/-- Section 30. Prevent disclosure by staff and collaborators. -/
def staffConfidentialityComplies
    (ensuredStaffAndCollaboratorsDoNotRevealProtectedInformation : Prop) : Prop :=
  ensuredStaffAndCollaboratorsDoNotRevealProtectedInformation

/-- Section 31.1. May require covered request and exercise at professional domicile during normal hours. -/
def professionalDomicileRestrictionAvailable
    (requestUnder31_2Or31_5Or31_8 professionalDomicile regularHours : Prop) : Prop :=
  requestUnder31_2Or31_5Or31_8 ∧ professionalDomicile ∧ regularHours

/-- Section 31.2. Diligent response by day 30 for consultation or copy requests. -/
def accessRequestResponseComplies
    (coveredClientRequest diligentResponse : Prop) (daysAfterReceipt : Nat) : Prop :=
  coveredClientRequest → diligentResponse ∧ daysAfterReceipt ≤ 30

/-- Section 31.3. Reasonable capped reproduction, transcription or transmission charges with advance estimate. -/
def copyFeePermitted
    (copyRequest reasonable estimatedChargeDisclosedBeforeWork : Prop) (feeCents
    allowableCostCents : Nat) : Prop :=
  copyRequest ∧ reasonable ∧ estimatedChargeDisclosedBeforeWork ∧ feeCents ≤ allowableCostCents

/-- Section 31.4. Written reasons to client and filed reasons for statutory refusal. -/
def refusalProcedureComplies
    (refusedUnderSection60_5SecondParagraph writtenReasonsGiven reasonsEnteredInRecord : Prop) :
    Prop :=
  refusedUnderSection60_5SecondParagraph → writtenReasonsGiven ∧ reasonsEnteredInRecord

/-- Section 31.5. Diligent response within 30 days for correction, deletion or written comments. -/
def correctionRequestResponseComplies
    (coveredCorrectionRemovalOrCommentRequest diligentResponse : Prop) (daysAfterReceipt : Nat)
    : Prop :=
  coveredCorrectionRemovalOrCommentRequest → diligentResponse ∧ daysAfterReceipt ≤ 30

/-- Section 31.6. Free confirming copy or written-comment filing certificate after acceptance. -/
def acceptedCorrectionResponseComplies
    (acceptedCoveredRequest freeDocumentCopyOrCommentCertificate : Prop) : Prop :=
  acceptedCoveredRequest → freeDocumentCopyOrCommentCertificate

/-- Section 31.7. Free transmission of appropriate copy or certificate to sources and recipients. -/
def correctionTransmissionComplies
    (coveredCorrectionRemovalOrComment freeToClient
    appropriateCopyOrCertificateSentToEverySourceAndRecipient : Prop) : Prop :=
  coveredCorrectionRemovalOrComment → freeToClient ∧
    appropriateCopyOrCertificateSentToEverySourceAndRecipient

/-- Section 31.8. Diligent response to written recovery request and applicable reasons recorded. -/
def entrustedDocumentRequestComplies
    (writtenRecoveryRequest diligentResponse reasonsApplicable reasonsEntered : Prop) : Prop :=
  writtenRecoveryRequest → diligentResponse ∧ (reasonsApplicable → reasonsEntered)

/-- Section 32. Shared paragraphs a through e. FR 2026-07-23 repeals paragraphs f through j and updates the Professional Code reference; older EN retains both. Separate version-guarded legacy classification. -/
def sharedDerogatoryConduct
    (pressingOrRepeatedSolicitation improperComplainantContact benefitToInfluenceOrder
    chargedUnprovidedServices billedCoveredSyndicCommunication : Prop) : Prop :=
  pressingOrRepeatedSolicitation ∨ improperComplainantContact ∨ benefitToInfluenceOrder ∨
    chargedUnprovidedServices ∨ billedCoveredSyndicCommunication

/-- Section 33. Report reasonable grounds for suspected ethics breach to Order. -/
def ethicsReportRequired
    (reasonToBelieveMemberBreachedProfessionalEthics : Prop) : Prop :=
  reasonToBelieveMemberBreachedProfessionalEthics

/-- Section 34. Reply to covered official requests within determined time and by required means. -/
def orderRequestResponseComplies
    (coveredOfficialRequest responded onTime byRequiredMeans : Prop) : Prop :=
  coveredOfficialRequest → responded ∧ onTime ∧ byRequiredMeans

/-- Section 35. Protection of colleagues’ good faith, trust and credit. -/
def colleagueConductComplies
    (abusesGoodFaith breachesTrust unfairTactics claimsAnothersWork : Prop) : Prop :=
  ¬ abusesGoodFaith ∧ ¬ breachesTrust ∧ ¬ unfairTactics ∧ ¬ claimsAnothersWork

/-- Section 36. Contribution within ability through sharing and Order courses or activities. -/
def professionalDevelopmentComplies
    (withinMembersAbility contributedBySharingOrOrderActivities : Prop) : Prop :=
  withinMembersAbility → contributedBySharingOrOrderActivities

/-- Section 37. Covers advertising made or allowed by member; FR 2026-07-23 expands illustrative entity wording from partnership or company to organization. -/
def advertisingConductComplies
    (madeOrAllowedFalseMisleadingIncompleteOrDeceptiveAdvertising : Prop) : Prop :=
  ¬ madeOrAllowedFalseMisleadingIncompleteOrDeceptiveAdvertising

/-- Section 38. Specific skill or quality claims require substantiation. -/
def specialSkillClaimComplies
    (claimedSpecialSkill ableToSubstantiate : Prop) : Prop :=
  claimedSpecialSkill → ableToSubstantiate

/-- Section 40. Fee advertising identifies service scope, possible extras and is understandable to layperson. -/
def feeAdvertisingComplies
    (advertisesFees includedScopeDisclosed possibleAdditionalServicesDisclosed
    understandableToLayperson : Prop) : Prop :=
  advertisesFees → includedScopeDisclosed ∧ possibleAdditionalServicesDisclosed ∧
    understandableToLayperson

/-- Section 41. Every advertisement identifies name or practice name and title. -/
def advertisingIdentificationComplies
    (nameOrPracticeNameGiven professionalTitleGiven : Prop) : Prop :=
  nameOrPracticeNameGiven ∧ professionalTitleGiven

/-- Section 42. Complete original copy retained for two years and supplied to syndic on request. -/
def advertisingRetentionComplies
    (completeOriginalCopyRetainedTwoYearsAfterLastPublication syndicRequests suppliedCopy :
    Prop) : Prop :=
  completeOriginalCopyRetainedTwoYearsAfterLastPublication ∧ (syndicRequests → suppliedCopy)

/-- Section 44. Prohibits advertising liable to disparage colleague or covered firm. -/
def colleagueAdvertisingComplies
    (liableToDiscreditColleagueOrFirm : Prop) : Prop :=
  ¬ liableToDiscreditColleagueOrFirm

/-- Section 45. Naming and reserved-title rules, with version-specific entity classification. FR 2026-07-23 says organization; EN specifies partnership or joint-stock company. -/
def organizationNameComplies
    (coveredEntityUnderApplicableText deceptiveOrDishonourableOrNumeric usesReservedTitles
    allServicesOfferedByMembers : Prop) : Prop :=
  coveredEntityUnderApplicableText → ¬ deceptiveOrDishonourableOrNumeric ∧ (usesReservedTitles →
    allServicesOfferedByMembers)

/-- Section 46. One-year rule with contrary agreement exception. FR 2026-07-23 uses organization, withdrawal and any document; EN uses partnership/company, retirement and advertising. -/
def formerMemberNameComplies
    (coveredEntityUnderApplicableText withdrawalOrDeath oneYearRemovalDeadlineReached
    retainedNameInCoveredMaterial contraryAgreement : Prop) : Prop :=
  coveredEntityUnderApplicableText ∧ withdrawalOrDeath ∧ oneYearRemovalDeadlineReached ∧
    retainedNameInCoveredMaterial → contraryAgreement

/-- Section 47. Symbol conformity when reproduced for advertising. -/
def orderSymbolReproductionComplies
    (symbolUsedForAdvertising conformsToSecretarysOriginal : Prop) : Prop :=
  symbolUsedForAdvertising → conformsToSecretarysOriginal

/-- Section 48. Required designation and liability warning, except on business card. -/
def orderSymbolDisclaimerComplies
    (symbolUsedForAdvertising businessCard requiredDisclaimerIncluded : Prop) : Prop :=
  symbolUsedForAdvertising ∧ ¬ businessCard → requiredDisclaimerIncluded

/-- Section 27.1. Prompt warning and a client record of the decision, circumstances and recipients. -/
def protectiveDisclosureFollowupComplies (disclosedUnderSection27_1 notifiedAuthorizedRecipientWithoutDelay
    recordedReasonsAndInstigatorIdentityContact recordedInformationAndRecipientIdentityContactRole :
    Prop) : Prop :=
  disclosedUnderSection27_1 → notifiedAuthorizedRecipientWithoutDelay ∧
    recordedReasonsAndInstigatorIdentityContact ∧ recordedInformationAndRecipientIdentityContactRole

/-- Section 32(b). A person subject to notice of inquiry or service of complaint needs prior written authorization. -/
def improperComplainantContact (inquiryNoticeOrComplaintService contactedComplainant
    priorWrittenAuthorizationFromSyndicOrAssistant : Prop) : Prop :=
  inquiryNoticeOrComplaintService ∧ contactedComplainant ∧
    ¬ priorWrittenAuthorizationFromSyndicOrAssistant

/-- Section 32(f)–(j) in the older archived version, subject to independently established applicability. -/
def legacyEntityConductDerogatory (legacyProvisionsApply knowinglyPractisesOrInvestsWithDerogatoryActor
    sanctionedPersonInCoveredOrganization timelySeparationStepsCompleted failedToReportCoveredBreach
    practisesInFalselyRepresentedOrganization agreementThreatensProfessionalIndependenceOrCompliance :
    Prop) : Prop :=
  legacyProvisionsApply ∧ (knowinglyPractisesOrInvestsWithDerogatoryActor ∨
    (sanctionedPersonInCoveredOrganization ∧ ¬ timelySeparationStepsCompleted) ∨
    failedToReportCoveredBreach ∨ practisesInFalselyRepresentedOrganization ∨
    agreementThreatensProfessionalIndependenceOrCompliance)

/-- Legacy section 32(g). Verify each applicable separation step within ten days of enforceability. -/
def legacySeparationStepTimely (daysSinceEnforceableSanction : Nat) : Prop :=
  daysSinceEnforceableSanction ≤ 10

end QuebecLaw.ProfessionalCode.TranslatorEthicsSecrecyAndAdvertising
