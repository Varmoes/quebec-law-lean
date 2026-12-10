namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions221To330

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-9.2, s. 125.1. Pension-value statement request for family proceedings, mediation or joint notarial dissolution. -/
def statementAccess (filedCase priorMediation jointNotarialDissolution compliantApplication : Prop) : Prop :=
  (filedCase ∨ priorMediation ∨ jointNotarialDissolution) ∧ compliantApplication

/-- R-9.2, s. 125.1.1. Former cohabitants' partition gate and 50% ceiling. -/
def cohabitantPartition (ceased neitherMarriedNorCivilUnion threeYearConjugalAndPublic priorYearConjugalWithChild regulatoryTerms : Prop) (months sharePercent : Nat) : Prop :=
  ceased ∧ neitherMarriedNorCivilUnion ∧ (threeYearConjugalAndPublic ∨ priorYearConjugalWithChild) ∧ regulatoryTerms ∧ months ≤ 12 ∧ sharePercent ≤ 50

/-- R-9.2, s. 125.2. Applicable event date and prescribed establishment and appraisal rules. -/
def partitionValuation (caseAppropriateDate prescribedEstablishment prescribedAssessment : Prop) : Prop :=
  caseAppropriateDate ∧ prescribedEstablishment ∧ prescribedAssessment

/-- R-9.2, s. 125.3. Retraite Québec duty to pay awarded sums on a compliant application. -/
def spousePaymentDuty (awardedSum compliantApplication : Prop) : Prop :=
  awardedSum ∧ compliantApplication

/-- R-9.2, s. 125.4. Identifies inalienable and unseizable amounts and derivative benefits. -/
def spouseAssetProtected (spousePayment derivedInterest constitutedBenefit : Prop) : Prop :=
  spousePayment ∨ derivedInterest ∨ constitutedBenefit

/-- R-9.2, s. 125.5. Reduction trigger for amounts payable by reason of membership, including section 102. -/
def postPartitionReduction (spouseAwardPaid amountPayableByMembership : Prop) : Prop :=
  spouseAwardPaid ∧ amountPayableByMembership

/-- R-9.2, s. 125.6. Extinguishment following partition and resumption exception. -/
def otherSpousalClaimsExtinguished (separated benefitsIncluded familyPatrimonyPartition resumedCohabitation : Prop) : Prop :=
  separated ∧ benefitsIncluded ∧ familyPatrimonyPartition ∧ ¬ resumedCohabitation

/-- R-9.2, s. 125.7. Chapter IX exclusion for decisions establishing or assessing accrued benefits. -/
def valuationOutsideChapterIX (establishmentOrAssessmentDecision : Prop) : Prop :=
  establishmentOrAssessmentDecision

/-- R-9.2, s. 126. Retraite Québec fallback valuation duty after more than three years without committee request. -/
def valuationWithoutRequest (requestMade : Prop) (elapsedYears : Nat) : Prop :=
  ¬ requestMade ∧ 3 < elapsedYears

/-- R-9.2, s. 127. Post-2024 equal-cost service period. -/
def equalCostAfter2024 (serviceYear : Nat) : Prop :=
  2024 < serviceYear

/-- R-9.2, s. 128. Annual contribution revision gate. -/
def contributionRevision (byRegulation effectiveJanuaryFirst basedOnValuation : Prop) : Prop :=
  byRegulation ∧ effectiveJanuaryFirst ∧ basedOnValuation

/-- R-9.2, s. 129. Report required for a proposed amendment affecting the plan. -/
def actuarialImpactReport (billIntroduced amendmentsImpactPlan : Prop) : Prop :=
  billIntroduced ∧ amendmentsImpactPlan

/-- R-9.2, s. 130. Advance submission of draft regulation and effects report for consultation. -/
def draftRegulationConsultation (effectReport committeeConsulted : Prop) (daysBeforeAdoption : Nat) : Prop :=
  effectReport ∧ committeeConsulted ∧ 30 ≤ daysBeforeAdoption

/-- R-9.2, s. 131. Names the statutory plan administrator. -/
def planAdministrator : String :=
  "Retraite Québec"

/-- R-9.2, s. 132. Unreduced-payment exception to the ordinary application requirement. -/
def benefitWithoutPaymentApplication (payableWithoutActuarialReduction : Prop) : Prop :=
  payableWithoutActuarialReduction

/-- R-9.2, s. 132.1. Acceptance and lump-sum payment before expiry of the 60-day proposal. -/
def ordinaryProposalAcceptance (acceptanceBeforeExpiry lumpSumExigible lumpSumPaidBeforeExpiry : Prop) : Prop :=
  acceptanceBeforeExpiry ∧ (lumpSumExigible → lumpSumPaidBeforeExpiry)

/-- R-9.2, s. 132.1.1. Suspension of acceptance and payment obligations during timely review. -/
def suspendAcceptanceAndPayment (reviewDuringValidity finalDecisionMade : Prop) : Prop :=
  reviewDuringValidity ∧ ¬ finalDecisionMade

/-- R-9.2, s. 132.2. Cap for benefits from pre-1990 service redemption. -/
def pre1990RedemptionCap (amount definedBenefitMaximum : Nat) : Prop :=
  amount ≤ definedBenefitMaximum

/-- R-9.2, s. 132.3. Type-specific and overall absence credit limits. -/
def absenceCreditLimits (withinTypeLimit withinTotalLimit : Prop) : Prop :=
  withinTypeLimit ∧ withinTotalLimit

/-- R-9.2, s. 133. Agreement authorization for transfer of prior service. -/
def transferAgreementAuthority (committeeRecommendation governmentAuthorization eligibleCounterparty : Prop) : Prop :=
  committeeRecommendation ∧ governmentAuthorization ∧ eligibleCounterparty

/-- R-9.2, s. 133.1. Custodian of employee and employer contribution funds. -/
def contributionFundCustodian : String :=
  "Caisse de dépôt et placement du Québec"

/-- R-9.2, s. 134. Routes third-paragraph section 42 payroll contributions to employer fund. -/
def additionalContributionsDepositEmployerFund (thirdParagraph42Contribution : Prop) : Prop :=
  thirdParagraph42Contribution

/-- R-9.2, s. 134.1. Employee fund shares after reserved amounts are used. -/
def employeeFundPercent (serviceYear : Nat) : Nat :=
  if serviceYear < 2013 then 54 else if serviceYear < 2025 then 46 else 50

/-- R-9.2, s. 134.2. Section 41.1 pension credit paid from Consolidated Revenue Fund. -/
def section41CreditPaidFromRevenue (pensionCreditUnder41_1 : Prop) : Prop :=
  pensionCreditUnder41_1

/-- R-9.2, s. 134.3. Section 66.4 pension supplement funded by employee fund. -/
def supplementPaidFromEmployeeFund (supplementaryPensionUnder66_4 : Prop) : Prop :=
  supplementaryPensionUnder66_4

/-- R-9.2, s. 134.4. Consolidated Revenue Fund follows exhaustion of employer and section 43.4 funds. -/
def revenueFundFallback (employerFundExhausted capitalizedFundsExhausted : Prop) : Prop :=
  employerFundExhausted ∧ capitalizedFundsExhausted

/-- R-9.2, s. 135. Section 24 transfers into employee contribution fund, subject to employer exclusions. -/
def section24EmployeeFundTransfer (sourcePlanCovered creditedUnder24 excludedEmployerContribution : Prop) : Prop :=
  sourcePlanCovered ∧ creditedUnder24 ∧ ¬ excludedEmployerContribution

/-- R-9.2, s. 136. Principal cap for covered incoming actuarial transfers. -/
def incomingActuarialPrincipal (sourceBenefit equivalentReceivingBenefit : Nat) : Nat :=
  min sourceBenefit equivalentReceivingBenefit

/-- R-9.2, s. 137. Capped principal net of section 41.12 deduction, in nonnegative units. -/
def outgoingActuarialPrincipal (accrued deduction equivalentReceivingBenefit : Nat) : Nat :=
  min (accrued - deduction) equivalentReceivingBenefit

/-- R-9.2, s. 138. Positive actuarial difference for the later membership date scenario. -/
def salaryReplacementDeposit (originalValue substitutedValue : Nat) : Nat :=
  originalValue - substitutedValue

/-- R-9.2, s. 139. Transfer of funds originally deposited under former sections 138 and 138.1 when section 25 cancellation applies. -/
def restoreIncomingAfterCancellation (section25Cancellation originalDepositUnderFormer138 : Prop) : Prop :=
  section25Cancellation ∧ originalDepositUnderFormer138

/-- R-9.2, s. 139.1. Incoming Sûreté du Québec transfer cap. -/
def incomingPolicePlanPrincipal (sourceBenefit equivalentReceivingBenefit : Nat) : Nat :=
  min sourceBenefit equivalentReceivingBenefit

/-- R-9.2, s. 139.2. Outgoing Sûreté du Québec transfer cap. -/
def outgoingPolicePlanPrincipal (sourceBenefit equivalentReceivingBenefit : Nat) : Nat :=
  min sourceBenefit equivalentReceivingBenefit

/-- R-9.2, s. 139.3. Records establishment of the plan's pension committee. -/
def pensionCommitteeEstablished : Prop :=
  True

/-- R-9.2, s. 139.4. Chair plus 12 Government-appointed members and three-year term ceiling. -/
def committeeSizeAndTerm (otherMembers termYears : Nat) (governmentAppointed : Prop) : Prop :=
  governmentAppointed ∧ otherMembers = 12 ∧ termYears ≤ 3

/-- R-9.2, s. 139.5. Committee may set implementation terms within the budget if still undetermined. -/
def committeeImplementsUndeterminedTerms (conditionsAlreadyDetermined consistentWithBudget : Prop) : Prop :=
  ¬ conditionsAlreadyDetermined ∧ consistentWithBudget

/-- R-9.2, s. 139.6. Government maximum share of additional service administrative expenses. -/
def additionalServicesCostShare (governmentPercent : Nat) : Prop :=
  governmentPercent ≤ 54

/-- R-9.2, s. 139.7. Scope gate for independent studies and independent actuary. -/
def independentStudyPower (withinCommitteeFunctions : Prop) : Prop :=
  withinCommitteeFunctions

/-- R-9.2, s. 139.8. Authorized recipient categories for committee recommendations on plan application. -/
def planApplicationRecommendation (toGovernment toEmployeeAssociations toRetraiteQuebec toMinister : Prop) : Prop :=
  toGovernment ∨ toEmployeeAssociations ∨ toRetraiteQuebec ∨ toMinister

/-- R-9.2, s. 139.9. Holdover of incumbent committee member. -/
def continuingCommitteeOffice (termExpired replaced reappointed : Prop) : Prop :=
  termExpired ∧ ¬ replaced ∧ ¬ reappointed

/-- R-9.2, s. 139.10. Temporary replacement trigger for the R-10 section 163 committee chair. -/
def temporaryChairSubstitution (absent unableToAct : Prop) : Prop :=
  absent ∨ unableToAct

/-- R-9.2, s. 139.11. Reimbursement of justifiable committee expenses within prescribed standards. -/
def memberExpensesEntitlement (governmentStandardsMet justifiableInOffice : Prop) : Prop :=
  governmentStandardsMet ∧ justifiableInOffice

/-- R-9.2, s. 139.12. Chair may break ties other than on excluded resolutions. -/
def chairMayVote (tie excludedResolution : Prop) : Prop :=
  tie ∧ ¬ excludedResolution

/-- R-9.2, s. 139.13. Secretary must be an agency employee other than the agency secretary. -/
def committeeSecretaryGate (employeeOfRetraiteQuebec agencySecretary : Prop) : Prop :=
  employeeOfRetraiteQuebec ∧ ¬ agencySecretary

/-- R-9.2, s. 139.14. Government approval gate for committee by-laws. -/
def committeeBylawInForce (governmentApproved : Prop) : Prop :=
  governmentApproved

/-- R-9.2, s. 139.15. Authenticity of approved, properly certified minutes. -/
def authenticCommitteeMinutes (committeeApproved certifiedByAuthorizedPerson : Prop) : Prop :=
  committeeApproved ∧ certifiedByAuthorizedPerson

/-- R-9.2, s. 139.16. Delegable powers under section 139.5(1) and (3). -/
def subcommitteeDelegationPermitted (reviewPower investmentPolicyPower : Prop) : Prop :=
  reviewPower ∨ investmentPolicyPower

/-- R-9.2, s. 139.17. Retraite Québec officeholders and employees excluded. -/
def cannotSitOnCommittee (chiefExecutive vicePresident employee : Prop) : Prop :=
  chiefExecutive ∨ vicePresident ∨ employee

/-- R-9.2, s. 139.18. Proceedings bar for committee, subcommittee and member acts or omissions within functions in good faith. -/
def goodFaithProceedingsBar (protectedCommitteeParty goodFaith inExerciseOfFunctions : Prop) : Prop :=
  protectedCommitteeParty ∧ goodFaith ∧ inExerciseOfFunctions

/-- R-9.2, s. 140. Ordinary one-year committee review gate. -/
def ordinaryReviewGate (employeeOrBeneficiary listedDecision filedWithinYearOfSending : Prop) : Prop :=
  employeeOrBeneficiary ∧ listedDecision ∧ filedWithinYearOfSending

/-- R-9.2, s. 142. Deemed maintenance of agency decision and mandatory arbitration referral following deadlock. -/
def reviewTieReferral (opinionsEquallyDivided noDecision : Prop) : Prop :=
  opinionsEquallyDivided ∧ noDecision

/-- R-9.2, s. 143. Ordinary 90-day arbitration limit from sending the committee decision. -/
def arbitrationFromCommitteeDecision (eligibleApplicant : Prop) (elapsedDays : Nat) : Prop :=
  eligibleApplicant ∧ elapsedDays ≤ 90

/-- R-9.2, s. 143.1. Chapter scope for pre-2005 service and exclusions. -/
def historicalChapterScope (serviceBefore2005 eligibleMembership pensionerBefore2005 benefitsSettledBefore2005 : Prop) : Prop :=
  serviceBefore2005 ∧ eligibleMembership ∧ ¬ pensionerBefore2005 ∧ ¬ benefitsSettledBefore2005

/-- R-9.2, s. 143.2. Chapter I Division III applies to plan members, including qualified service credited elsewhere. -/
def historicalMembershipDivision (memberOfPlan : Prop) : Prop :=
  memberOfPlan

/-- R-9.2, s. 143.3. Original 1987–1988 peace-officer cohort for transitional credits. -/
def originalCorrectionalCohort (peaceOfficerAtClose1987 eligibleBargainingUnit memberAtStart1988 serviceBefore1988 : Prop) : Prop :=
  peaceOfficerAtClose1987 ∧ eligibleBargainingUnit ∧ memberAtStart1988 ∧ serviceBefore1988

/-- R-9.2, s. 143.4. Residual incoming service transition before 2005. -/
def pre2005EntryFromOtherPlan (outside143_3 priorListedPlan subsequentMemberBefore2005 : Prop) : Prop :=
  outside143_3 ∧ priorListedPlan ∧ subsequentMemberBefore2005

/-- R-9.2, s. 143.5. Outgoing transitional credit for specified service and pre-2005 move. -/
def pre2005ExitToPublicPlan (priorMember movedBefore2005ToR10OrR121 coveredPriorService : Prop) : Prop :=
  priorMember ∧ movedBefore2005ToR10OrR121 ∧ coveredPriorService

/-- R-9.2, s. 143.6. Return to this plan before 2005 after intervening public plan membership. -/
def pre2005ReturnAfterOtherPlan (priorMember interveningR10OrR121 returnedBefore2005 : Prop) : Prop :=
  priorMember ∧ interveningR10OrR121 ∧ returnedBefore2005

/-- R-9.2, s. 143.7. Other-plan credit category for section 143.6 returnees. -/
def returningMemberOtherPlanCredit (coveredBy143_6 qualifyingOtherPlanService : Prop) : Prop :=
  coveredBy143_6 ∧ qualifyingOtherPlanService

/-- R-9.2, s. 143.8. Reverse return sequence and pre-2005 cutoff. -/
def pre2005ReturnToOtherPlan (priorR10OrR121 interveningCorrectional returnedToR10OrR121Before2005 : Prop) : Prop :=
  priorR10OrR121 ∧ interveningCorrectional ∧ returnedToR10OrR121Before2005

/-- R-9.2, s. 143.9. Correctional-plan service credited upon the reverse return. -/
def reverseReturnCorrectionalServiceCredit (coveredBy143_8 qualifyingCorrectionalService : Prop) : Prop :=
  coveredBy143_8 ∧ qualifyingCorrectionalService

/-- R-9.2, s. 143.10. Teacher or civil-service transitional membership sequence. -/
def teacherOrCivilSequence (priorTeacherOrCivilPlan interveningCorrectional movedBefore2005ToR10OrR121 : Prop) : Prop :=
  priorTeacherOrCivilPlan ∧ interveningCorrectional ∧ movedBefore2005ToR10OrR121

/-- R-9.2, s. 143.11. Incorporates former sections 135–138.1 for specified transfers. -/
def formerTransferSectionsApply (transferUnder143_3Through143_10 verifiedFormerVersion : Prop) : Prop :=
  transferUnder143_3Through143_10 ∧ verifiedFormerVersion

/-- R-9.2, s. 143.12. Continued application of the former specified salary provisions. -/
def formerSalarySectionsContinue (serviceInDivision verifiedFormerVersion : Prop) : Prop :=
  serviceInDivision ∧ verifiedFormerVersion

/-- R-9.2, s. 143.13. Default December 31 qualifying date in the year required service is accumulated. -/
def simultaneousQualificationDefaultMonthDay : Nat × Nat :=
  (12, 31)

/-- R-9.2, s. 143.14. One-year combined service ceiling for covered years. -/
def concurrentServiceCap (combinedService unitsPerYear : Nat) : Prop :=
  combinedService ≤ unitsPerYear

/-- R-9.2, s. 143.15. Pre-qualification service credit branch for simultaneous membership. -/
def preQualificationConcurrentCredit (serviceCovered143_14 formerPlanCreditBeforeQualification exception143_24 : Prop) : Prop :=
  serviceCovered143_14 ∧ formerPlanCreditBeforeQualification ∧ ¬ exception143_24

/-- R-9.2, s. 143.16. Post-qualification credit gate before proportional valuation. -/
def postQualificationConcurrentCredit (otherPlanServiceAfterQualification refunded excludedCredit : Prop) : Prop :=
  otherPlanServiceAfterQualification ∧ ¬ refunded ∧ ¬ excludedCredit

/-- R-9.2, s. 143.17. Redemption principal for service uncredited under section 143.16(1). -/
def uncreditedServiceRedemptionPrincipal (contributionsWouldWithhold : Nat) : Nat :=
  contributionsWouldWithhold

/-- R-9.2, s. 143.18. Cross-rule applicability for later-year multiple concurrent employment. -/
def multipleEmploymentCrossRules (creditedUnder143_16Or17 laterThanQualificationYear concurrentAfterQualification before2005 : Prop) : Prop :=
  creditedUnder143_16Or17 ∧ laterThanQualificationYear ∧ concurrentAfterQualification ∧ before2005

/-- R-9.2, s. 143.19. Years potentially subject to prescribed basic annual salary computation after reduction under section 143.18. -/
def historicalSalaryRegulationYears (year : Nat) : Prop :=
  1988 ≤ year ∧ year ≤ 1992

/-- R-9.2, s. 143.20. Applies available offset to section 143.17 before section 143.15(2). -/
def offsetSequence (available firstClaim secondClaim : Nat) : Nat × Nat :=
  let first := min available firstClaim; (first, min (available - first) secondClaim)

/-- R-9.2, s. 143.21. Uses former sections 135–136.1 for specified concurrent-plan transfers. -/
def formerConcurrentTransferRules (coveredTransfer verifiedFormerVersion : Prop) : Prop :=
  coveredTransfer ∧ verifiedFormerVersion

/-- R-9.2, s. 143.22. Division III priority when successive membership came first. -/
def successiveRulesApplyFirst (bothDivisionsApply successiveBeforeSimultaneous : Prop) : Prop :=
  bothDivisionsApply ∧ successiveBeforeSimultaneous

/-- R-9.2, s. 143.23. Election out of default continued membership in the other plan. -/
def sequentialElectiveMembership (coveredSequentialParticipant noticeSentBeforeJune30_2006 : Prop) : Prop :=
  coveredSequentialParticipant ∧ noticeSentBeforeJune30_2006

/-- R-9.2, s. 143.24. Election out of default other-plan membership for covered concurrent participants. -/
def simultaneousElectiveMembership (coveredSimultaneousParticipant noticeSentBeforeJune30_2006 : Prop) : Prop :=
  coveredSimultaneousParticipant ∧ noticeSentBeforeJune30_2006

/-- R-9.2, s. 143.25. Requalification on first day of renewed pensionable employment. -/
def membershipOnReturn (coveredBy143_23Para2Or143_24Para3 newSection6EmploymentAfter2004 : Prop) : Prop :=
  coveredBy143_23Para2Or143_24Para3 ∧ newSection6EmploymentAfter2004

/-- R-9.2, s. 143.26. Pre-2005 statutory actuarial method according to source plan. -/
def historicActuarialStandards (coveredValuation correctFormerStatutoryMethod : Prop) : Prop :=
  coveredValuation ∧ correctFormerStatutoryMethod

/-- R-9.2, s. 143.27. Uses other plan's prescribed review route for service and salary. -/
def crossPlanServiceReview (yearsOrSalaryDecision creditedOrCountedUnderChapter otherPlanR10OrR121 : Prop) : Prop :=
  yearsOrSalaryDecision ∧ creditedOrCountedUnderChapter ∧ otherPlanR10OrR121

/-- R-9.2, s. 143.28. Threshold for grandfathered other-plan redemption. -/
def ongoingOtherPlanRedemption (divisionIVQualified redeemingUnderListedOtherPlanAtEnd2004 : Prop) : Prop :=
  divisionIVQualified ∧ redeemingUnderListedOtherPlanAtEnd2004

/-- R-9.2, s. 143.29. Regulatory power for qualifying dual membership with the Pension Plan of Certain Teachers. -/
def specialTeacherRulesAuthority (coveredSuccessiveOrConcurrentTeacherMembership : Prop) : Prop :=
  coveredSuccessiveOrConcurrentTeacherMembership

/-- R-9.2, s. 144. Default inalienability and unseizability of plan payments or refunds. -/
def planPaymentProtection (planPaymentOrRefund statutoryException : Prop) : Prop :=
  planPaymentOrRefund ∧ ¬ statutoryException

/-- R-9.2, s. 145. Service years subject to 0.5% pensionable salary surcharge. -/
def historicalEmployerSurchargeYears (year : Nat) : Prop :=
  year = 1988 ∨ year = 1989

/-- R-9.2, s. 146. First allowed contribution-rate revision date and reference valuation date. -/
def firstRevisionDates : Nat × Nat :=
  (19900101, 19880101)

/-- R-9.2, s. 147. First adjustment date for sections 102–103 amounts. -/
def firstIndexAdjustmentDate : Nat :=
  19890101

/-- R-9.2, s. 147.1. Former sections 67, 68 and 69(1) preserved for pre-1989 employee cessation. -/
def formerTerminationSections (ceasedEmployeeBefore1989 : Prop) : Prop :=
  ceasedEmployeeBefore1989

/-- R-9.2, s. 147.2. Former sections 104–105 preserved if disabling reason ceased before 1989. -/
def formerDisabilitySections (disabilityPension disabilityCeasedBefore1989 : Prop) : Prop :=
  disabilityPension ∧ disabilityCeasedBefore1989

/-- R-9.2, s. 147.3. Former specified rules continue while pre-1989 qualifying employment continues. -/
def formerEmploymentSections (pensioner heldCoveredEmploymentBefore1989 stillHoldsEmployment : Prop) : Prop :=
  pensioner ∧ heldCoveredEmploymentBefore1989 ∧ stillHoldsEmployment

/-- R-9.2, s. 147.4. Pre-1989 participation or opt-out continuation, with section 116 age limit. -/
def formerParticipationRules (pensioner qualifyingParticipationOrWrittenOptOutBefore1989 continuingEmployment isSection116 under65 : Prop) : Prop :=
  pensioner ∧ qualifyingParticipationOrWrittenOptOutBefore1989 ∧ continuingEmployment ∧ (isSection116 → under65)

/-- R-9.2, s. 147.5. Preserves former section 20 for specified redemptions. -/
def formerSection20Redemption (proposalAcceptedBefore2005 section132_1Para3AppliesFrom2005 : Prop) : Prop :=
  proposalAcceptedBefore2005 ∧ section132_1Para3AppliesFrom2005

/-- R-9.2, s. 147.6. Excludes section 30 on qualifying earlier applications. -/
def section30Exception (receivedBeforeDecember31_2004 scheduleVIAppliedOnReceipt : Prop) : Prop :=
  receivedBeforeDecember31_2004 ∧ scheduleVIAppliedOnReceipt

/-- R-9.2, s. 147.7. Former section 102 continues for pre-2005 deaths. -/
def formerDeathBenefitRule (employeeOrPensioner diedBefore2005 : Prop) : Prop :=
  employeeOrPensioner ∧ diedBefore2005

/-- R-9.2, s. 147.8. Preserves former Chapter V for covered continuing workers. -/
def formerChapterVContinues (coveredPensioner qualifyingEmploymentAtEnd2004 sameEmploymentContinuedJan1_2005 : Prop) : Prop :=
  coveredPensioner ∧ qualifyingEmploymentAtEnd2004 ∧ sameEmploymentContinuedJan1_2005

/-- R-9.2, s. 147.9. Continues prior payment conditions and former specified credit sections. -/
def formerRedemptionConditions (redeemingUnderListedSectionsAtEnd2004 : Prop) : Prop :=
  redeemingUnderListedSectionsAtEnd2004

/-- R-9.2, s. 147.10. Applicability of the initial 1% rate before replacement. -/
def initialAdditionalRateApplies (dateAtLeastJan1_2005 replacementRateInForce : Prop) : Prop :=
  dateAtLeastJan1_2005 ∧ ¬ replacementRateInForce

/-- R-9.2, s. 148. Government designates the administering minister. -/
def ministerDesignationRequired (designatedByGovernment : Prop) : Prop :=
  designatedByGovernment

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions221To330
