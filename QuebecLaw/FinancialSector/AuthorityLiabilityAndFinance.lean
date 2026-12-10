namespace QuebecLaw.FinancialSector.AuthorityLiabilityAndFinance

/-- Section 31. Models the financial disclosures required of personnel exercising delegated functions. -/
def delegatedStaffDisclosureComplies
    (coveredStaff exercisesDelegatedAdministrativePower deadlineMet declaredRelevantInterests
    declaredOutstandingLoansAndConditions : Prop) : Prop :=
  (coveredStaff ∧ exercisesDelegatedAdministrativePower) → deadlineMet ∧
    declaredRelevantInterests ∧ declaredOutstandingLoansAndConditions

/-- Section 32. Models the liability protection. -/
def goodFaithProceedingBarApplies
    (protectedActor exercisesCoveredFunction actedInGoodFaith : Prop) : Prop :=
  protectedActor ∧ exercisesCoveredFunction ∧ actedInGoodFaith

/-- Section 32.1. Models the ordinary defence and damages duty subject to fault exceptions. -/
def thirdPartyDefenceProtectionApplies
    (staffMemberOrAgent pursuedByThirdParty officialAct grossFault separablePersonalFault :
    Prop) : Prop :=
  staffMemberOrAgent ∧ pursuedByThirdParty ∧ officialAct ∧ ¬ grossFault ∧ ¬
    separablePersonalFault

/-- Section 32.2. Models court-ordered costs when the Authority loses. -/
def authorityMustPayDefenceCostsAfterLoss
    (authorityProsecutedStaffOrAgent officialAct authorityLoses courtOrdersPayment : Prop) :
    Prop :=
  authorityProsecutedStaffOrAgent ∧ officialAct ∧ authorityLoses ∧ courtOrdersPayment

/-- Section 33. Models the personal information clause by statutory purpose. -/
def mayIncludePersonalInformationCommunication
    (lawfulAgreement facilitatesSection7ActOrSimilarForeignLegislation : Prop) : Prop :=
  lawfulAgreement ∧ facilitatesSection7ActOrSimilarForeignLegislation

/-- Section 33.1. Models the authorization distinction for outsourced examination of complaints. -/
def thirdPartyComplaintAgreementAuthorized
    (withinQuebec ministerAuthorized governmentAuthorized coveredComplaint : Prop) : Prop :=
  coveredComplaint ∧ ((withinQuebec ∧ ministerAuthorized) ∨ (¬ withinQuebec ∧
    governmentAuthorized))

/-- Section 34. Models the Authority's bulletin mandate. -/
def periodicBulletinDutyComplies
    (periodicallyPublished informsRequiredAudiences publishesDraftAndFinalRegulations : Prop) :
    Prop :=
  periodicallyPublished ∧ informsRequiredAudiences ∧ publishesDraftAndFinalRegulations

/-- Section 34.1. Models the jurisdictional exception to the statutory procedural bar. -/
def jurisdictionalExceptionAvailable
    (judicialReviewOrInjunctionAgainstAuthority questionOfJurisdiction : Prop) : Prop :=
  judicialReviewOrInjunctionAgainstAuthority ∧ questionOfJurisdiction

/-- Section 35. Models application of J-3, Title I, Chapter I to Authority decisions. -/
def administrativeJusticeChapterApplies
    (authorityDecision : Prop) : Prop :=
  authorityDecision

/-- Section 35.1. Models ordinary own-decision review and statutory limits. -/
def authorityMayReviewOwnDecision
    (authorityDecision errorOfLaw specifiedRecourseLimitsReview : Prop) : Prop :=
  authorityDecision ∧ ¬ errorOfLaw ∧ ¬ specifiedRecourseLimitsReview

/-- Section 36. Models the applicability of A-2.1. -/
def publicAccessActAppliesToAuthority
    (entityIsAuthority : Prop) : Prop :=
  entityIsAuthority

/-- Section 36.1. Models the special narrow delegation under A-25. -/
def mayDelegateAutomobileExperienceFunctions
    (authorityCEO agencyManagementMember qualifyingAccessOrCorrection
    insuredDrivingExperienceOnly : Prop) : Prop :=
  authorityCEO ∧ agencyManagementMember ∧ qualifyingAccessOrCorrection ∧
    insuredDrivingExperienceOnly

/-- Section 37. Models the fee regulation and government approval gate. -/
def authorityFeeRegulationComplies
    (prescribesCoveredChargesOrPaymentConditions governmentApproved : Prop) : Prop :=
  prescribesCoveredChargesOrPaymentConditions ∧ governmentApproved

/-- Section 38. Models the regulated pool and exemption of persons or entities from allocation. -/
def expenseShareMayBeAllocated
    (chargedEntityConductsSection7Activity withinGovernmentDetermination
    shareDeterminedByAuthority exemptionApplies : Prop) : Prop :=
  chargedEntityConductsSection7Activity ∧ withinGovernmentDetermination ∧
    shareDeterminedByAuthority ∧ ¬ exemptionApplies

/-- Section 38.1. Models the exception requiring full remittance. -/
def fullRemittanceRequired
    (penaltyUnderD9_2Section115_2Or419 prescribedException : Prop) : Prop :=
  penaltyUnderD9_2Section115_2Or419 ∧ ¬ prescribedException

/-- Section 38.2. Models retention of all qualifying proceeds despite section 38.1. -/
def miningTransparencyProceedsRetained
    (proceedsUnderM11_5 administrativePenaltyOrFine : Prop) : Prop :=
  proceedsUnderM11_5 ∧ administrativePenaltyOrFine

/-- Section 38.3. Models the permitted purpose of a contingency reserve. -/
def mayEstablishContingencyReserve
    (authorityEstablishes inPursuitOfMission : Prop) : Prop :=
  authorityEstablishes ∧ inPursuitOfMission

/-- Section 38.4. Models timing and the permitted deposit institutions. -/
def depositOfReceivedSumsComplies
    (depositedAsReceived authorizedListedBank financialServicesCooperative : Prop) : Prop :=
  depositedAsReceived ∧ (authorizedListedBank ∨ financialServicesCooperative)

/-- Section 38.5. Models excluded receipts. -/
def receiptFormsAuthorityRevenue
    (sumReceived insuranceFundContribution financialServicesCompensationContribution
    depositInsurancePremium : Prop) : Prop :=
  sumReceived ∧ ¬ (insuranceFundContribution ∨ financialServicesCompensationContribution ∨
    depositInsurancePremium)

/-- Section 38.6. Models three classes of investment, subject to funding and policy. -/
def authorityInvestmentAuthorized
    (eligibleFunds conformsToInvestmentPolicy qualifyingGovernmentSecurity
    authorizedQuebecInstitutionInstrument depositWithCaisse : Prop) : Prop :=
  eligibleFunds ∧ conformsToInvestmentPolicy ∧ (qualifyingGovernmentSecurity ∨
    authorizedQuebecInstitutionInstrument ∨ depositWithCaisse)

/-- Section 39. Models the transactions requiring authorization. -/
def governmentAuthorizationRequired
    (loanRaisesAggregateOverLimit financialCommitmentOutsideLimitsOrTerms
    assetAcquisitionOrTransferOutsideLimitsOrTerms : Prop) : Prop :=
  loanRaisesAggregateOverLimit ∨ financialCommitmentOutsideLimitsOrTerms ∨
    assetAcquisitionOrTransferOutsideLimitsOrTerms

/-- Section 40. Models guarantees and advances as alternative authorized forms. -/
def governmentFinancialSupportAuthorized
    (governmentConditionsSatisfied qualifyingPrincipalInterestOrObligationGuarantee
    qualifyingAuthorizedAdvance : Prop) : Prop :=
  governmentConditionsSatisfied ∧ (qualifyingPrincipalInterestOrObligationGuarantee ∨
    qualifyingAuthorizedAdvance)

/-- Section 41. Models the statutory year-end. -/
def authorityFiscalYearEndMatches
    (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 42. Models filing deadline and content. -/
def annualFilingsComply
    (byJuly31 priorYearStatements managementReport coversAdministrationAndRegulatoryPowers
    containsRequiredInformation : Prop) : Prop :=
  byJuly31 ∧ priorYearStatements ∧ managementReport ∧ coversAdministrationAndRegulatoryPowers ∧
    containsRequiredInformation

/-- Section 43. Models different start events for the thirty-day clock. -/
def assemblyTablingTimely
    (assemblySittingAtReceipt : Bool) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  if assemblySittingAtReceipt then daysFromReceipt ≤ 30 else daysFromResumption ≤ 30

/-- Section 43.1. Models the duty to provide requested information and reports. -/
def ministerInformationRequestTriggersDuty
    (ministerRequires informationOrReportAboutAuthorityActivities : Prop) : Prop :=
  ministerRequires ∧ informationOrReportAboutAuthorityActivities

/-- Section 44. Models the mandatory audit occasions. -/
def auditorGeneralReportDuty
    (annualAudit governmentOrdersAudit : Prop) : Prop :=
  annualAudit ∨ governmentOrdersAudit

/-- Section 45. Models continued indemnity eligibility after specified status changes. -/
def terminationOrSuspensionDoesNotBarIndemnity
    (otherwiseEligible priorBusinessRelationship lossConductWithinTwoYears
    applicableRegulatoryExclusion : Prop) : Prop :=
  otherwiseEligible ∧ priorBusinessRelationship ∧ lossConductWithinTwoYears ∧ ¬
    applicableRegulatoryExclusion

end QuebecLaw.FinancialSector.AuthorityLiabilityAndFinance
