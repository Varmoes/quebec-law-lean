namespace QuebecLaw.FinancialCooperatives.EstablishmentNameAndOrganisation

/-- Section 13. Power to require indicated additional material for review. -/
def AdditionalDocumentsMayBeRequired
    (informationIndicatedForExamination : Prop) : Prop :=
  informationIndicatedForExamination

/-- Section 14. Receipt gate for preparing the report. -/
def ReportRequired
    (articlesDocumentsFeesReceived additionalRequirementsSatisfied : Prop) : Prop :=
  articlesDocumentsFeesReceived ∧ additionalRequirementsSatisfied

/-- Section 14.1. Name compliance gates forwarding the report and establishment application to the Minister. -/
def ReportForwarded
    (reportReady proposedNameCompliant : Prop) : Prop :=
  reportReady ∧ proposedNameCompliant

/-- Section 15. Ministerial discretion gate. -/
def EstablishmentMayBeAuthorized
    (ministerConsidersAdvisable : Prop) : Prop :=
  ministerConsidersAdvisable

/-- Section 16. Certificate date determines the establishment date, including a date after issuance. -/
def EstablishedOn
    (dateInCertificate dateConsidered : Nat) : Prop :=
  dateInCertificate = dateConsidered

/-- Section 17. Eleven disqualifying facts for a cooperative name. -/
def NameComplies
    (charter reservedExpression offensive juridicalForm nonprofit publicAuthority affiliation confusing misleading association partnership : Prop) : Prop :=
  ¬ (charter ∨ reservedExpression ∨ offensive ∨ juridicalForm ∨ nonprofit ∨ publicAuthority ∨ affiliation ∨ confusing ∨ misleading ∨ association ∨ partnership)

/-- Section 18. Domestic name requires an authorized expression, with caisse d’économie reserved for group credit unions. -/
def CreditUnionDomesticNameComplies
    (authorizedExpression usesCaisseDEconomie groupCreditUnion : Prop) : Prop :=
  authorizedExpression ∧ (usesCaisseDEconomie → groupCreditUnion)

/-- Section 19. Federation admission undertaking and consent gate the regulated expression. -/
def RegulatedExpressionPermitted
    (includesRegulatedExpression prescribedFederationUndertookAdmission prescribedFederationConsented : Prop) : Prop :=
  includesRegulatedExpression → prescribedFederationUndertookAdmission ∧ prescribedFederationConsented

/-- Section 21. Conditional submission deadline after cessation of membership. -/
def RenameArticlesTimely
    (isRegulatedExpression membershipCeased submittedForRename : Prop) (elapsedDays : Nat) : Prop :=
  isRegulatedExpression ∧ membershipCeased ∧ submittedForRename ∧ elapsedDays ≤ 60

/-- Section 22. Power to reassign a name when the prescribed time expires without filing. -/
def AuthorityMayAssignName
    (authorizingFederationMembershipCeased timelyRenameArticlesFiled : Prop) (elapsedDays : Nat) : Prop :=
  authorizingFederationMembershipCeased ∧ 60 ≤ elapsedDays ∧ ¬ timelyRenameArticlesFiled

/-- Section 23. Standing, fee and inconsistency for rename application. -/
def RenameOrderApplicationEligible
    (interestedParty prescribedFeePaid inconsistentWithAct : Prop) : Prop :=
  interestedParty ∧ prescribedFeePaid ∧ inconsistentWithAct

/-- Section 24. Observations opportunity before issuing a section 23 order. -/
def PreOrderObservationsSatisfied
    (allInterestedPartiesGivenOpportunity : Prop) : Prop :=
  allInterestedPartiesGivenOpportunity

/-- Section 25. Required form of decision. -/
def ValidDecisionForm
    (written reasoned signed : Prop) : Prop :=
  written ∧ reasoned ∧ signed

/-- Section 25.1. Administrative Tribunal contest gate and notification-based deadline. -/
def RenameDecisionMayBeContested
    (decisionUnder22 decisionUnder23 believesWronged : Prop) (daysSinceNotification : Nat) : Prop :=
  (decisionUnder22 ∨ decisionUnder23) ∧ believesWronged ∧ daysSinceNotification ≤ 30

/-- Section 25.2. Only confirmation or quashing is modeled. -/
def TribunalOutcomePermitted
    (confirmed quashed : Prop) : Prop :=
  confirmed ∨ quashed

/-- Section 25.3. Trigger for transmitting notice to the registrar for deposit. -/
def ContestationNoticeRequired
    (contested under23 : Prop) : Prop :=
  contested ∧ under23

/-- Section 25.4. Conditional attribution when the registrar changes a decision under section 23. -/
def TribunalAttributionRequired
    (changesApplicable under23 : Prop) : Prop :=
  changesApplicable ∧ under23

/-- Section 26. Independent bases to change a name. -/
def AuthorityMayChangeName
    (orderDisobeyed breaches17FirstSixOrSecondParagraph breaches18 breaches19 : Prop) : Prop :=
  orderDisobeyed ∨ breaches17FirstSixOrSecondParagraph ∨ breaches18 ∨ breaches19

/-- Section 27. Certificate date determines effectiveness of name change. -/
def ChangeEffectiveOn
    (certificateDate consideredDate : Nat) : Prop :=
  certificateDate = consideredDate

/-- Section 28. Federation authorization for member credit unions, subject to legal-name identification on documents. -/
def AlternateIdentificationPermitted
    (ownNameLegibleOnRequiredDocuments memberCreditUnion federationAuthorized : Prop) : Prop :=
  ownNameLegibleOnRequiredDocuments ∧ (memberCreditUnion → federationAuthorized)

/-- Section 29. Proceedings may continue under new name without continuance of suit. -/
def PendingProceedingsMayContinue
    (pendingByOrAgainst changeOfName : Prop) : Prop :=
  pendingByOrAgainst ∧ changeOfName

/-- Section 31. Board resolution and both ten-day notice channels for within-district move. -/
def SameDistrictMoveNoticesTimely
    (sameDistrict boardResolved declarationFiled authorityNotified : Prop) (declarationDays noticeDays : Nat) : Prop :=
  sameDistrict ∧ boardResolved ∧ declarationFiled ∧ authorityNotified ∧ declarationDays ≤ 10 ∧ noticeDays ≤ 10

/-- Section 32. Amended articles and accompanying address notice for district transfer. -/
def OtherDistrictTransferRequirements
    (articlesAmended addressNoticeAccompaniesAmendment : Prop) : Prop :=
  articlesAmended ∧ addressNoticeAccompaniesAmendment

/-- Section 33. Founders’ meeting timing with calendar classification as input. -/
def OrganisationMeetingTimely
    (heldInYearFollowingConstitution : Prop) : Prop :=
  heldInYearFollowingConstitution

/-- Section 34. Secretary ordinarily calls, with fallback for inability or refusal. -/
def MeetingCallAuthorized
    (secretaryCalled secretaryUnableOrRefused calledByTwoFounders : Prop) : Prop :=
  secretaryCalled ∨ (secretaryUnableOrRefused ∧ calledByTwoFounders)

/-- Section 35. Deemed credit-union founder for meeting purposes. -/
def TreatedAsFounderForMeeting
    (naturalPerson appliedToSecretaryBeforeNotice acceptedAtStartByNamedFounders : Prop) : Prop :=
  naturalPerson ∧ appliedToSecretaryBeforeNotice ∧ acceptedAtStartByNamedFounders

/-- Section 36. One qualifying share by default or the number specified by by-laws. -/
def QualifyingSharesComply
    (specifiedShares : Option Nat) (subscribedShares : Nat) : Prop :=
  subscribedShares = specifiedShares.getD 1

/-- Section 37. Conditionally required documents and thirty-day transmission deadline. -/
def MeetingReportTimely
    (officersList fiscalYearNotice creditUnion certifiedRatificationCopy auditorApplicable auditorNotice : Prop) (elapsedDays : Nat) : Prop :=
  officersList ∧ fiscalYearNotice ∧ (creditUnion → certifiedRatificationCopy) ∧ (auditorApplicable → auditorNotice) ∧ elapsedDays ≤ 30

end QuebecLaw.FinancialCooperatives.EstablishmentNameAndOrganisation
