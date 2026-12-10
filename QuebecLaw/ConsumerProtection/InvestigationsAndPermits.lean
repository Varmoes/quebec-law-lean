namespace QuebecLaw.ConsumerProtection.InvestigationsAndPermits

/-- Section 318.2. Models prior notice and observation rights and the urgent post-order route. -/
def orderObservationProcedureComplies
    (noticeAsRequired observationsAllowedBefore urgentOrIrreparablePrejudice
    observationsAllowedAfter : Prop) (daysAllowed : Nat) : Prop :=
  10 ≤ daysAllowed ∧ ((noticeAsRequired ∧ observationsAllowedBefore) ∨
    (urgentOrIrreparablePrejudice ∧ observationsAllowedAfter))

/-- Section 318.3. Models requirements for original and amended orders. -/
def orderReasonsAndNotificationComply
    (givesReasons notifiedPersonConcerned : Prop) : Prop :=
  givesReasons ∧ notifiedPersonConcerned

/-- Section 318.4. Models judgment effect from filing an enforceable order. -/
def orderHasSuperiorCourtJudgmentEffect
    (enforceableOrder filedCopyByPresidentAtSuperiorCourt : Prop) : Prop :=
  enforceableOrder ∧ filedCopyByPresidentAtSuperiorCourt

/-- Section 318.5. Models the legal gate for the AMF president and CEO's powers. -/
def financialAuthorityPowersApply
    (contravenes238_1 representationsConcernSpecifiedFinancialActivity : Prop) : Prop :=
  contravenes238_1 ∧ representationsConcernSpecifiedFinancialActivity

/-- Section 318.6. Models entitlement and deadline to contest at the Financial Markets Administrative Tribunal. -/
def mayContestFinancialAuthorityOrder
    (daysAfterNotification : Nat) (orderUnder318_5 imposedOnPerson : Prop) : Prop :=
  orderUnder318_5 ∧ imposedOnPerson ∧ daysAfterNotification ≤ 30

/-- Section 319. Models specific or general authorization for listed powers. -/
def mayExerciseSpecificallyDelegatedPower
    (authorizedByPresident listedIn319 : Prop) : Prop :=
  authorizedByPresident ∧ listedIn319

/-- Section 320. Models broader delegation to an eligible internal role. -/
def mayExerciseOfficeDelegatedPower
    (authorizedByPresident vicePresidentOrOfficeStaff powerUnderSupervisedInstrument : Prop) :
    Prop :=
  authorizedByPresident ∧ vicePresidentOrOfficeStaff ∧ powerUnderSupervisedInstrument

/-- Section 321. Models the permit rule subject to category-specific and regulatory exemptions. -/
def permitRequired
    (inListedCategory prescribedException : Prop) : Prop :=
  inListedCategory ∧ ¬ prescribedException

/-- Section 322. Models the alternative remedy and guards its high-cost credit limb pending commencement. -/
def maySeekCreditChargeRelief
    (merchantLacksRequiredPermit ordinaryLoanOrOpenCreditOrHighCostLongTermLease
    highCostCreditContract highCostCreditCommencementVerified : Prop) : Prop :=
  merchantLacksRequiredPermit ∧ (ordinaryLoanOrOpenCreditOrHighCostLongTermLease ∨
    (highCostCreditContract ∧ highCostCreditCommencementVerified))

/-- Section 323. Models the application requirements and conditional security. -/
def permitApplicationComplies
    (sentToPresident prescribedFormAndDocuments securityRequired submittedPrescribedSecurity :
    Prop) : Prop :=
  sentToPresident ∧ prescribedFormAndDocuments ∧ (securityRequired →
    submittedPrescribedSecurity)

/-- Section 323.1. Models the exception requiring security on these applications. -/
def vehicleDealerOrRecyclerApplicationSecurityComplies
    (dealerOrRecyclerApplication prescribedSecurityProvided : Prop) : Prop :=
  dealerOrRecyclerApplication → prescribedSecurityProvided

/-- Section 324. Models the representative application gate. -/
def mayApplyForItinerantMerchants
    (multipleItinerantMerchants sameMerchantOrManufacturerGoodsOrServices
    qualifyingMerchantOrManufacturerApplicant : Prop) : Prop :=
  multipleItinerantMerchants ∧ sameMerchantOrManufacturerGoodsOrServices ∧
    qualifyingMerchantOrManufacturerApplicant

/-- Section 325. Models the eight classes of refusal grounds. -/
def mayRefusePermit
    (financialInability publicInterestGround confusingName unmetRequirement breachedUndertaking
    continuingNoncomplianceAfterPenalty unpaidFinalPenalty nomineeGround : Prop) : Prop :=
  financialInability ∨ publicInterestGround ∨ confusingName ∨ unmetRequirement ∨
    breachedUndertaking ∨ continuingNoncomplianceAfterPenalty ∨ unpaidFinalPenalty ∨
    nomineeGround

/-- Section 326. Models when an associated person may be required to meet applicant standards. -/
def mayRequireApplicantStandardsForRelatedPerson
    (qualifyingDirectorOrPartner ultimateBeneficiary : Prop) : Prop :=
  qualifyingDirectorOrPartner ∨ ultimateBeneficiary

/-- Section 327. Models general discretionary refusal for specified recent unpardoned convictions. -/
def mayRefusePermitForRecentConviction
    (withinThreeYears supervisedEnactmentOffence merchantRelatedIndictableOffence pardoned :
    Prop) : Prop :=
  withinThreeYears ∧ (supervisedEnactmentOffence ∨ merchantRelatedIndictableOffence) ∧ ¬
    pardoned

/-- Section 327.1. Models the separate five-year refusal ground. -/
def mayRefuseVehiclePermitForRecentConviction
    (roadVehicleDealerOrRecyclerApplicant withinFiveYears specifiedVehicleRelatedCriminalOffence
    pardoned : Prop) : Prop :=
  roadVehicleDealerOrRecyclerApplicant ∧ withinFiveYears ∧
    specifiedVehicleRelatedCriminalOffence ∧ ¬ pardoned

/-- Section 327.2. Models the occupation-related conviction and recommendation route. -/
def mayRefuseVehiclePermitOnSAAQRecommendation
    (roadVehicleDealerOrRecyclerApplicant saaqRecommendedRefusal
    occupationRelatedSafetyCodeOffence pardoned : Prop) : Prop :=
  roadVehicleDealerOrRecyclerApplicant ∧ saaqRecommendedRefusal ∧
    occupationRelatedSafetyCodeOffence ∧ ¬ pardoned

/-- Section 328. Models suspension or cancellation for specified term-time convictions. -/
def maySuspendOrCancelForConviction
    (foundGuiltyDuringPermitTerm supervisedEnactmentOffence merchantRelatedIndictableOffence :
    Prop) : Prop :=
  foundGuiltyDuringPermitTerm ∧ (supervisedEnactmentOffence ∨ merchantRelatedIndictableOffence)

/-- Section 329. Models suspension or cancellation on any of eight grounds during the permit term. -/
def maySuspendOrCancelForTermTimeGround
    (duringPermitTerm unmetIssuanceRequirement financialInability publicInterestInability
    breachedSections260_7Through260_13 breachedUndertaking continuedNoncomplianceAfterPenalty
    unpaidFinalPenalty nomineeGround : Prop) : Prop :=
  duringPermitTerm ∧ (unmetIssuanceRequirement ∨ financialInability ∨ publicInterestInability ∨
    breachedSections260_7Through260_13 ∨ breachedUndertaking ∨
    continuedNoncomplianceAfterPenalty ∨ unpaidFinalPenalty ∨ nomineeGround)

end QuebecLaw.ConsumerProtection.InvestigationsAndPermits
