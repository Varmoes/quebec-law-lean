namespace QuebecLaw.QuebecPensionPlan.GermanyAgreement

/-- Verify applicability of the archived Agreement article to the legal date and circumstances. -/
structure Context where
  articleApplies : Nat → Prop

/-- Article 1. Québec national definition for this agreement. -/
def quebecNational (c : Context) (canadianCitizen subjectOrPreviouslySubjectToQuebecLaw : Prop) : Prop :=
  c.articleApplies 1 ∧
    (canadianCitizen ∧ subjectOrPreviouslySubjectToQuebecLaw)

/-- Article 2. The two Québec branches of social security covered by the Agreement. -/
def quebecMaterialScope (c : Context) (quebecPensionPlanLaw industrialAccidentsAndOccupationalDiseasesLaw : Prop) : Prop :=
  c.articleApplies 2 ∧
    (quebecPensionPlanLaw ∨ industrialAccidentsAndOccupationalDiseasesLaw)

/-- Article 3. All five personal scope categories, with derived rights verified externally. -/
def ordinaryPersonalScope (c : Context) (nationalOfEitherParty treatyRefugee treatyStateless derivedRight thirdStateNational : Prop) : Prop :=
  c.articleApplies 3 ∧
    (nationalOfEitherParty ∨ treatyRefugee ∨ treatyStateless ∨ derivedRight ∨ thirdStateNational)

/-- Article 4. Equal treatment with own nationals for covered residents, subject to agreement exceptions. -/
def residentEqualityOfTreatment (c : Context) (article3FirstFour residentOfEitherTerritory agreementException : Prop) : Prop :=
  c.articleApplies 4 ∧
    (article3FirstFour ∧ residentOfEitherTerritory ∧ ¬ agreementException)

/-- Article 5. Displacement of territorial entitlement or payment requirement for a qualifying claimant. -/
def territorialConditionDisplaced (c : Context) (article3FirstFour residentOrStayingInOtherTerritory agreementException : Prop) : Prop :=
  c.articleApplies 5 ∧
    (article3FirstFour ∧ residentOrStayingInOtherTerritory ∧ ¬ agreementException)

/-- Article 6. Default exclusive law of the working territory. -/
def ordinaryWorkTerritoryRule (c : Context) (worksInPartyTerritory exceptionUnderArticles7To10 : Prop) : Prop :=
  c.articleApplies 6 ∧
    (worksInPartyTerritory ∧ ¬ exceptionUnderArticles7To10)

/-- Article 7. Retains origin law during first 60 calendar months of qualifying secondment. -/
def originLawDuringSecondment (c : Context) (salariedEmploymentInOrigin secondedBySameEmployerToWorkInOtherTerritory : Prop) (calendarMonthNumber : Nat) : Prop :=
  c.articleApplies 7 ∧
    (salariedEmploymentInOrigin ∧ secondedBySameEmployerToWorkInOtherTerritory ∧ 1 ≤ calendarMonthNumber ∧ calendarMonthNumber ≤ 60)

/-- Article 8. German flag priority and remaining Québec branch for dual-coverage ship crew. -/
def dualCoverageSeamanLaw (c : Context) (crewEmploymentOtherwiseDualCovered : Prop) (authorizedGermanFlag germanLawApplies : Bool) : Prop :=
  c.articleApplies 8 ∧
    (crewEmploymentOtherwiseDualCovered ∧ germanLawApplies = authorizedGermanFlag)

/-- Article 9. Host-law exception for continuing local residents absent valid origin-law election. -/
def publicEmployerHostResidence (c : Context) (coveredPublicSectorEmployee residentBeforeAndStillInHost exercisedValidElectionForOriginLaw : Prop) : Prop :=
  c.articleApplies 9 ∧
    (coveredPublicSectorEmployee ∧ residentBeforeAndStillInHost ∧ ¬ exercisedValidElectionForOriginLaw)

/-- Article 10. Request, mutual agreement and continuing one-party coverage for exception to Articles 6–9. -/
def consensualCoverageException (c : Context) (jointEmployeeEmployerOrSelfEmployedRequest competentBodiesAgreed subjectToOnePartyLaw : Prop) : Prop :=
  c.articleApplies 10 ∧
    (jointEmployeeEmployerOrSelfEmployedRequest ∧ competentBodiesAgreed ∧ subjectToOnePartyLaw)

/-- Article 11. Treats the other party’s covered incident as local for applicable assessments. -/
def recognizeOtherTerritoryAccidentOrDisease (c : Context) (domesticLawConsidersOtherIncidents coveredIncidentUnderOtherPartyLaw : Prop) : Prop :=
  c.articleApplies 11 ∧
    (domesticLawConsidersOtherIncidents ∧ coveredIncidentUnderOtherPartyLaw)

/-- Article 12. Authorization gate for in-kind benefit territorial equality during a transfer of residence or stay. -/
def authorizationForCareTransfer (c : Context) (transferredDuringCurativeTreatment toOtherTerritory competentInstitutionAuthorization : Prop) : Prop :=
  c.articleApplies 12 ∧
    (transferredDuringCurativeTreatment ∧ toOtherTerritory ∧ competentInstitutionAuthorization)

/-- Article 13. Local substitute provision at expense of responsible institution. -/
def localSubstituteProvision (c : Context) (benefitInKindDueForPersonInOtherTerritory suppliedByLocalInstitution chargedToCompetentInstitution : Prop) : Prop :=
  c.articleApplies 13 ∧
    (benefitInKindDueForPersonInOtherTerritory ∧ suppliedByLocalInstitution ∧ chargedToCompetentInstitution)

/-- Article 14. Reimbursement to local institution for qualifying actual expenses. -/
def reimburseNonAdministrativeExpenditure (c : Context) (actualExpenseInQualifyingCase administrativeExpense : Prop) : Prop :=
  c.articleApplies 14 ∧
    (actualExpenseInQualifyingCase ∧ ¬ administrativeExpense)

/-- Article 15. Recognizes admissible other-party insurance only as needed and without overlap. -/
def totalizableInsurancePeriod (c : Context) (admissiblePeriodsInBothTerritories foreignPeriodNeededForEntitlement overlapsLocalPeriod : Prop) : Prop :=
  c.articleApplies 15 ∧
    (admissiblePeriodsInBothTerritories ∧ foreignPeriodNeededForEntitlement ∧ ¬ overlapsLocalPeriod)

/-- Article 16. Recognizes a Québec contribution year for a calendar year with at least three admissible German months. -/
def germanInsuranceYearRecognizedInQuebec (c : Context) (article15Applies : Prop) (admissibleGermanMonths : Nat) : Prop :=
  c.articleApplies 16 ∧
    (article15Applies ∧ 3 ≤ admissibleGermanMonths)

/-- Article 17. Qualifies Québec service for the German miners’ plan when that institution is competent. -/
def quebecServiceRecognizedByMinersPlan (c : Context) (article15Needed germanMinersInstitutionCompetent undergroundMiningService : Prop) : Prop :=
  c.articleApplies 17 ∧
    (article15Needed ∧ germanMinersInstitutionCompetent ∧ undergroundMiningService)

/-- Article 18. Implementation agreement, administrative procedure and liaison designations. -/
def implementationArrangementDuty (c : Context) (byPartiesOrTheirDesignates setsImplementationAndAdministrativeTerms designatesBothLiaisons : Prop) : Prop :=
  c.articleApplies 18 ∧
    (byPartiesOrTheirDesignates ∧ setsImplementationAndAdministrativeTerms ∧ designatesBothLiaisons)

/-- Article 19. No-charge assistance except for cash disbursements. -/
def ordinaryFreeAdministrativeAssistance (c : Context) (assistanceUnderAgreement involvesCashDisbursements freeOfCharge : Prop) : Prop :=
  c.articleApplies 19 ∧
    (assistanceUnderAgreement ∧ ¬ involvesCashDisbursements ∧ freeOfCharge)

/-- Article 20. Gate for necessary transmission between relevant agencies subject to verified law and arrangements. -/
def necessaryInformationExchange (c : Context) (informationHeld necessaryForAgreementOrCoveredLegislation transmissionCompliesWithApplicableRules : Prop) : Prop :=
  c.articleApplies 20 ∧
    (informationHeld ∧ necessaryForAgreementOrCoveredLegislation ∧ transmissionCompliesWithApplicableRules)

/-- Article 21. Bank-transfer day exchange rate when paid in the other party currency. -/
def crossTerritoryCurrencyConversion (c : Context) (paidInOtherPartyCurrency : Prop) (transferDay exchangeRateReferenceDay : Nat) : Prop :=
  c.articleApplies 21 ∧
    (paidInOtherPartyCurrency ∧ exchangeRateReferenceDay = transferDay)

/-- Article 22. Extends domestic administrative fee relief to certificates or documents for other party law. -/
def extendDocumentFeeRelief (c : Context) (feeExemptionOrReductionForIssuance documentsForOtherPartyLaw reliefExtended : Prop) : Prop :=
  c.articleApplies 22 ∧
    (feeExemptionOrReductionForIssuance ∧ documentsForOtherPartyLaw ∧ reliefExtended)

/-- Article 23. Same-date deemed filing following receipt by an authorized claimant agency in the other territory. -/
def crossTerritoryFilingDate (c : Context) (similarClaimAgencyAuthorized : Prop) (actualFilingDay deemedFilingDay : Nat) : Prop :=
  c.articleApplies 23 ∧
    (similarClaimAgencyAuthorized ∧ deemedFilingDay = actualFilingDay)

/-- Article 24. Bar on refusal solely because the examination occurred in the other territory. -/
def foreignMedicalExamRecognition (c : Context) (medicalExamUnderFirstParagraph refusedSolelyBecauseForeignProceeding : Prop) : Prop :=
  c.articleApplies 24 ∧
    (medicalExamUnderFirstParagraph ∧ ¬ refusedSolelyBecauseForeignProceeding)

/-- Article 25. Official-language direct communication for relevant agencies and purposes. -/
def officialLanguageCommunications (c : Context) (agencyCoveredByArticle19 purposeCovered usesOfficialLanguage : Prop) : Prop :=
  c.articleApplies 25 ∧
    (agencyCoveredByArticle19 ∧ purposeCovered ∧ usesOfficialLanguage)

/-- Article 26. Referral to arbitration on qualifying unresolved dispute at either party’s request. -/
def arbitrationAfterAuthorityFailure (c : Context) (interpretationOrAdministrationDispute unresolvedByCompetentAuthorities partyRequestedArbitration : Prop) : Prop :=
  c.articleApplies 26 ∧
    (interpretationOrAdministrationDispute ∧ unresolvedByCompetentAuthorities ∧ partyRequestedArbitration)

/-- Article 27. New Agreement does not create entitlement to payment for a pre-effective period. -/
def preEffectivePaymentBar (c : Context) (benefitPeriodBeforeEffectiveDate newAgreementEstablishesPaymentRight : Prop) : Prop :=
  c.articleApplies 27 ∧
    (benefitPeriodBeforeEffectiveDate ∧ ¬ newAgreementEstablishesPaymentRight)

/-- Article 28. Integrates the Final Protocol as part of the agreement. -/
def finalProtocolIncluded (c : Context) (finalProtocolTreatedAsPartOfAgreement : Prop) : Prop :=
  c.articleApplies 28 ∧
    (finalProtocolTreatedAsPartOfAgreement)

/-- Article 29. First day of the second month after last notification receipt, using sequential months. -/
def effectiveMonthFromLastNotification (c : Context) (lastNotificationReceiptMonth effectiveMonth : Nat) : Prop :=
  c.articleApplies 29 ∧
    (effectiveMonth = lastNotificationReceiptMonth + 2)

/-- Article 30. Termination on December 31 of the year following notification. -/
def notificationTerminationDate (c : Context) (notificationYear terminationDateYYYYMMDD : Nat) : Prop :=
  c.articleApplies 30 ∧
    (terminationDateYYYYMMDD = (notificationYear + 1) * 10000 + 1231)

end QuebecLaw.QuebecPensionPlan.GermanyAgreement
