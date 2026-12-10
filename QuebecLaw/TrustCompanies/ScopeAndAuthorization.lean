namespace QuebecLaw.TrustCompanies.ScopeAndAuthorization

/-- Section 1. Supervisory and control scope for trust-company businesses. -/
def TrustBusinessInSupervisoryScope
    (trustCompany authorizedTrustCompany : Prop) : Prop :=
  trustCompany ∨ authorizedTrustCompany

/-- Section 2. Legal person and enumerated trust-company activities. -/
def IsTrustCompanyActivity
    (legalPerson trustee tutorToProperty sequestrator successionLiquidator legalPersonLiquidator partnershipLiquidator : Prop) : Prop :=
  legalPerson ∧ (trustee ∨ tutorToProperty ∨ sequestrator ∨ successionLiquidator ∨ legalPersonLiquidator ∨ partnershipLiquidator)

/-- Section 3. Three routes to classification as a financial institution activity. -/
def IsFinancialInstitutionActivity
    (trustCompanyActivity creditActivity restrictedToAuthorizedInstitutionOrBank : Prop) : Prop :=
  trustCompanyActivity ∨ creditActivity ∨ restrictedToAuthorizedInstitutionOrBank

/-- Section 4. Five authorized-institution categories. -/
def IsAuthorizedFinancialInstitution
    (authorizedTrustCompany authorizedOtherDepositInstitution financialServicesCooperative authorizedInsurer registeredDealerAdviserOrFundManager : Prop) : Prop :=
  authorizedTrustCompany ∨ authorizedOtherDepositInstitution ∨ financialServicesCooperative ∨ authorizedInsurer ∨ registeredDealerAdviserOrFundManager

/-- Section 5. Foreign entity organ with ordinary board powers is deemed its board. -/
def ForeignBodyDeemedBoard
    (constitutedOutsideQuebec bodyHasOrdinaryBoardPowers : Prop) : Prop :=
  constitutedOutsideQuebec ∧ bodyHasOrdinaryBoardPowers

/-- Section 6. Strict majority voting threshold or majority-director selection, subject to voting-system exception. -/
def CorporateControlHeld
    (oneMemberOneVote canChooseMajorityOfDirectors : Prop) (votesHeld totalVotes : Nat) : Prop :=
  ¬ oneMemberOneVote ∧ (2 * votesHeld > totalVotes ∨ canChooseMajorityOfDirectors)

/-- Section 7. At least ten percent for voting or equity capital measure. -/
def SignificantInterestThreshold
    (portion total : Nat) : Prop :=
  0 < total ∧ portion ≤ total ∧ total ≤ 10 * portion

/-- Section 8. Each qualifying participant deemed a holder of control. -/
def ConcertedControlDeemed
    (controlPossible participatesInOngoingConcertedExercise exerciseConfersControl : Prop) : Prop :=
  controlPossible ∧ participatesInOngoingConcertedExercise ∧ exerciseConfersControl

/-- Section 9. Enumerated concerted-exercise presumptions. -/
def ConcertedControlParticipationDeemed
    (sameControllerParticipants participatingController sameTrustTrustees sameFederationMutualCompanies naturalPersonsWithFamilyTies : Prop) : Prop :=
  sameControllerParticipants ∨ participatingController ∨ sameTrustTrustees ∨ sameFederationMutualCompanies ∨ naturalPersonsWithFamilyTies

/-- Section 10. Control transmits through a controlled group. -/
def IndirectControlHeld
    (controlsIntermediate intermediateControlsTarget : Prop) : Prop :=
  controlsIntermediate ∧ intermediateControlsTarget

/-- Section 11. Significant interests attributed to the holder of control. -/
def ControlledGroupInterestAttributed
    (holderControlsGroup groupHoldsSignificantInterest : Prop) : Prop :=
  holderControlsGroup ∧ groupHoldsSignificantInterest

/-- Section 12. Security entitlement treatment with acting-intermediary exception. -/
def SecurityEntitlementTreatedAsSecurity
    (securityEntitlement intermediaryActingInCapacity : Prop) : Prop :=
  securityEntitlement ∧ ¬ intermediaryActingInCapacity

/-- Section 13. Financial group classification. -/
def AffiliateAggregateIsFinancialGroup
    (aggregateOfAffiliates includesAuthorizedTrustCompany : Prop) : Prop :=
  aggregateOfAffiliates ∧ includesAuthorizedTrustCompany

/-- Section 14. Statutory and regulation-based economic tie categories. -/
def EconomicTiesRecognized
    (familyTies significantInterestHolderAndCorporation partnerAndPartnership partnersInSamePartnership entityAndDirectorOrOfficer successionOrTrustRelationship additionalRegulatedTie : Prop) : Prop :=
  familyTies ∨ significantInterestHolderAndCorporation ∨ partnerAndPartnership ∨ partnersInSamePartnership ∨ entityAndDirectorOrOfficer ∨ successionOrTrustRelationship ∨ additionalRegulatedTie

/-- Section 15. Closed categories of family ties. -/
def FamilyTiesRecognized
    (spouse childOfEitherSpouse parentOfEitherSpouse : Prop) : Prop :=
  spouse ∨ childOfEitherSpouse ∨ parentOfEitherSpouse

/-- Section 16. Québec business supervision trigger for the Authority. -/
def AuthoritySupervisionApplies
    (trustCompanyBusinessInQuebec : Prop) : Prop :=
  trustCompanyBusinessInQuebec

/-- Section 17. Enterprise gate for authorization and statutory exception. -/
def TrustAuthorizationRequired
    (trustActivityInQuebec constitutesEnterprise statutoryException : Prop) : Prop :=
  trustActivityInQuebec ∧ constitutesEnterprise ∧ ¬ statutoryException

/-- Section 18. Five localization routes by activity. -/
def TrustActivityLocatedInQuebec
    (trusteeWithQuebecDomiciledContributor tutorWithQuebecDomiciledPerson successionLiquidatorWithQuebecLastDomicile entityLiquidatorUnderQuebecLaw sequestratorUnderQuebecContractLawOrCode : Prop) : Prop :=
  trusteeWithQuebecDomiciledContributor ∨ tutorWithQuebecDomiciledPerson ∨ successionLiquidatorWithQuebecLastDomicile ∨ entityLiquidatorUnderQuebecLaw ∨ sequestratorUnderQuebecContractLawOrCode

/-- Section 19. Five million dollar floor and eligible applicant classes. -/
def TrustAuthorizationApplicantClassEligible
    (titleThreeCorporation otherCanadianLegalPersonWithCapacity : Prop) (capitalDollars : Nat) : Prop :=
  5_000_000 ≤ capitalDollars ∧ (titleThreeCorporation ∨ otherCanadianLegalPersonWithCapacity)

/-- Section 20. Insurer and cooperative exemption only to regulated extent. -/
def RegulatoryAuthorizationExemptionApplies
    (authorizedInsurer governedCooperative withinGovernmentRegulation : Prop) : Prop :=
  (authorizedInsurer ∨ governedCooperative) ∧ withinGovernmentRegulation

/-- Section 21. Two classes subject to Division II of Chapter V by assimilation. -/
def TrustCompanyDivisionAppliesByAssimilation
    (financialInstitutionOperatingUnder20 securitiesAuthorizationUnder1096 : Prop) : Prop :=
  financialInstitutionOperatingUnder20 ∨ securitiesAuthorizationUnder1096

/-- Section 22. Filing responsibility, demonstration and disclosure requirements. -/
def TrustAuthorizationApplicationSatisfied
    (authorizationRequired filedWithAuthority demonstratesCompliance allApplicableInformationIncluded : Prop) : Prop :=
  authorizationRequired → filedWithAuthority ∧ demonstratesCompliance ∧ allApplicableInformationIncluded

/-- Section 23. Competence under law governing the constituting act. -/
def TrustCompanyHomeRegulatorEligible
    (competentForTrustCompanyActivities underConstitutingJurisdictionsLaw : Prop) : Prop :=
  competentForTrustCompanyActivities ∧ underConstitutingJurisdictionsLaw

/-- Section 24. Accompanying documents and fees subject to applicable scopes. -/
def AuthorizationAccompanimentsSatisfied
    (directorOfficerList resumes constitutingDocuments applicableFinancialStatements otherPrescribedDocuments feesAndCharges : Prop) : Prop :=
  directorOfficerList ∧ resumes ∧ constitutingDocuments ∧ applicableFinancialStatements ∧ otherPrescribedDocuments ∧ feesAndCharges

/-- Section 25. Mandatory grant on filing and favorable Authority findings. -/
def AuthorityMustAuthorize
    (requiredInformationDocumentsAndFeesProvided authoritySatisfiedWithCompliance noSeriousPracticeInterferenceReason nonMisleadingNameInAuthorityOpinion : Prop) : Prop :=
  requiredInformationDocumentsAndFeesProvided ∧ authoritySatisfiedWithCompliance ∧ noSeriousPracticeInterferenceReason ∧ nonMisleadingNameInAuthorityOpinion

/-- Section 26. Undertakings, conditions and restrictions based on Authority compliance assessment. -/
def AuthorityMayAttachGrantTerms
    (onGrant authorityConsidersNecessaryForCompliance : Prop) : Prop :=
  onGrant ∧ authorityConsidersNecessaryForCompliance

/-- Section 27. Existence obligation through final revocation. -/
def AuthorizedCompanyMustMaintainExistence
    (authorizationGranted finallyRevoked : Prop) : Prop :=
  authorizationGranted ∧ ¬ finallyRevoked

/-- Section 28. Written decision and prior notice with ten-day floor for refusals or unrequested terms. -/
def AdverseDecisionProcedureSatisfied
    (writtenDecisionNotified refusing attachingNonrequestedTerms priorWrittenNotice : Prop) (observationDaysGranted : Nat) : Prop :=
  writtenDecisionNotified ∧ ((refusing ∨ attachingNonrequestedTerms) → priorWrittenNotice ∧ 10 ≤ observationDaysGranted)

/-- Section 29. Existing obligation survives outsourcing of activity. -/
def OutsourcingPreservesObligation
    (existingStatutoryObligation thirdPartyEntrusted : Prop) : Prop :=
  existingStatutoryObligation ∧ thirdPartyEntrusted

/-- Section 30. Controlled-group prohibition with financial institution exception. -/
def ControlledGroupProhibitionApplies
    (companyControlsGroup prohibitionApplicableToCompany groupFinancialInstitution activityPermittedByGoverningAct : Prop) : Prop :=
  companyControlsGroup ∧ prohibitionApplicableToCompany ∧ ¬ (groupFinancialInstitution ∧ activityPermittedByGoverningAct)

end QuebecLaw.TrustCompanies.ScopeAndAuthorization
