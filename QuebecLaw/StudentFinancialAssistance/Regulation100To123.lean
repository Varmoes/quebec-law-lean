namespace QuebecLaw.StudentFinancialAssistance.Regulation100To123

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 89. No guarantee certificate for assistance below $100. -/
def guaranteeCertificateAmountPrerequisiteMet (c : Context) (assistanceDollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (100 ≤ assistanceDollars)

/-- Section 90. Loans program assistance limited to fourteen trimesters. -/
def loanEligibilityTrimesterCapMet (c : Context) (claimedTrimesters : Nat) : Prop :=
  c.applicableEditionVerified ∧ (claimedTrimesters ≤ 14)

/-- Section 91. Aggregate guaranteed loans balance no more than $8,000 under the loans program. -/
def partTimeGuaranteedLoanBalanceWithinLimit (c : Context) (aggregateBalanceDollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (aggregateBalanceDollars ≤ 8000)

/-- Section 92. Incorporates Chapter I Division XIII with necessary modifications for qualifying loan. -/
def divisionThirteenAppliesWithModifications (c : Context) (loanUnderActChapter3Division2 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (loanUnderActChapter3Division2)

/-- Section 93. Québec residence gate with educational setting and nine classified grounds. -/
def quebecResidenceCriteriaMet (c : Context) (studiesInQuebec studyingAwayButResidentInQuebec oneOfNineListedSituations : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((studiesInQuebec ∨ studyingAwayButResidentInQuebec) ∧ oneOfNineListedSituations)

/-- Section 94. Deemed residence after departure subject to five-year absence cap and two-year prior residence plus one further ground. -/
def residenceDeemedForStudentOutsideQuebec (c : Context) (studiesOutsideQuebec qualifyingSection93SituationAtDeparture parentOrSponsorResident parentOrSponsorFormerResidentAwayUnder3Years noFullTimeInterruptionOver12ConsecutiveMonths : Prop) (yearsAway yearsResidentBeforeDeparture : Nat) : Prop :=
  c.applicableEditionVerified ∧ (studiesOutsideQuebec ∧ qualifyingSection93SituationAtDeparture ∧ yearsAway ≤ 5 ∧ 2 ≤ yearsResidentBeforeDeparture ∧ (parentOrSponsorResident ∨ parentOrSponsorFormerResidentAwayUnder3Years ∨ noFullTimeInterruptionOver12ConsecutiveMonths))

/-- Section 95. Thirty-day limit following last study month in allocation year. -/
def aidApplicationWithinFilingLimit (c : Context) (daysAfterLastStudyMonth : Nat) : Prop :=
  c.applicableEditionVerified ∧ (daysAfterLastStudyMonth ≤ 30)

/-- Section 95.1. Required documents received by December 29 following end of allocation year. -/
def supportingDocumentsTimely (c : Context) (receivedByDecember29FollowingAllocationYearEnd : Prop) : Prop :=
  c.applicableEditionVerified ∧ (receivedByDecember29FollowingAllocationYearEnd)

/-- Section 96. Advance aid routes and $500 or $775 amount. -/
def advanceAssistanceWithinAuthority (c : Context) (appliedForAid seriousExceptionalNeedsUnderPrescribedTest listedBenefitReceivedPreviousMonth : Prop) (cohabitsWithOwnOrSpousesChild : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (appliedForAid ∧ (seriousExceptionalNeedsUnderPrescribedTest ∨ listedBenefitReceivedPreviousMonth) ∧ dollars = (if cohabitsWithOwnOrSpousesChild then 775 else 500))

/-- Section 97. Change taken into account only from following month. -/
def changeAffectsAidFromFollowingMonth (c : Context) (affectsAidAmount atOrAfterFollowingMonth : Prop) : Prop :=
  c.applicableEditionVerified ∧ (affectsAidAmount ∧ atOrAfterFollowingMonth)

/-- Section 98. Overpayment base equals received aid less $1,000 and greater of entitlement or section 54 portion. -/
def loanOverpaymentRecoveryAmountComplies (c : Context) (received entitlement section54Portion recovered : Nat) : Prop :=
  c.applicableEditionVerified ∧ (recovered = received - (1000 + max entitlement section54Portion))

/-- Section 99. One-, two- and three-year recovery schedule at statutory thresholds. -/
def recoveryScheduleDurationComplies (c : Context) (recoveryDollars durationYears : Nat) : Prop :=
  c.applicableEditionVerified ∧ (durationYears = (if recoveryDollars ≤ 2000 then 1 else if recoveryDollars ≤ 4000 then 2 else 3))

/-- Section 100. Recovery from later loan or bursary subject to distinct statutory routes. -/
def bursaryOverpaymentRecoveredFromLaterAid (c : Context) (bursaryReceivedWithoutEntitlement subsequentAllocationYear rulesForLoanOrBursaryRespected : Prop) : Prop :=
  c.applicableEditionVerified ∧ (bursaryReceivedWithoutEntitlement ∧ subsequentAllocationYear ∧ rulesForLoanOrBursaryRespected)

/-- Section 101. Variable interest on unentitled bursary after full exemption period. -/
def unentitledBursaryBearsVariableInterest (c : Context) (bursaryReceivedWithoutEntitlement fullExemptionPeriodEnded : Prop) : Prop :=
  c.applicableEditionVerified ∧ (bursaryReceivedWithoutEntitlement ∧ fullExemptionPeriodEnded)

/-- Section 102. Borrower may switch recognized lender for all guaranteed loans with accepting institution. -/
def guaranteedLoanAssignmentOnBorrowerDesignationRequired (c : Context) (designatedOtherRecognizedLender appliesToAllBorrowerGuaranteedLoans designatedLenderAgreesToLoanAgreement : Prop) : Prop :=
  c.applicableEditionVerified ∧ (designatedOtherRecognizedLender ∧ appliesToAllBorrowerGuaranteedLoans ∧ designatedLenderAgreesToLoanAgreement)

/-- Section 103. Mandatory transfer when recognition ceases for loan on which Minister pays interest. -/
def guaranteedLoanAssignmentAfterRecognitionCeasesRequired (c : Context) (ministerCeasedRecognizingLender ministerPaysGuaranteedLoanInterest targetRecognizedLender designatedByBorrowerOrMinisterIfNoBorrowerDesignation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerCeasedRecognizingLender ∧ ministerPaysGuaranteedLoanInterest ∧ targetRecognizedLender ∧ designatedByBorrowerOrMinisterIfNoBorrowerDesignation)

/-- Section 104. Lender statement is proof of debt absent contrary proof in qualifying proceeding. -/
def lenderAccountIsRebuttableDebtProof (c : Context) (qualifyingFinancialInstitutionStatement reimbursementRequestedUnderActSection28 borrowerInDefault contraryProof : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingFinancialInstitutionStatement ∧ reimbursementRequestedUnderActSection28 ∧ borrowerInDefault ∧ ¬ contraryProof)

/-- Section 105. Replacement of predecessor regulation under O.C. 844-90 of June 20, 1990. -/
def predecessorRegulationReplaced (c : Context) (orderNumber orderYear : Nat) : Prop :=
  c.applicableEditionVerified ∧ (orderNumber = 844 ∧ orderYear = 1990)

/-- Section 107. Interest on qualifying microcomputer loan included as allowable expense in loans and bursaries calculation. -/
def computerLoanInterestAllowableExpense (c : Context) (microcomputerLoansProgramLoan loanInterestPaidInAllocationYear : Prop) : Prop :=
  c.applicableEditionVerified ∧ (microcomputerLoansProgramLoan ∧ loanInterestPaidInAllocationYear)

end QuebecLaw.StudentFinancialAssistance.Regulation100To123
