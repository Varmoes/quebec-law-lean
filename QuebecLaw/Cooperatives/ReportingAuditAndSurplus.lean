namespace QuebecLaw.Cooperatives.ReportingAuditAndSurplus

/-- Section 128. Member activities are legally not a means of earning profit irrespective of rebate and preferred-share interest policy. -/
def memberBusinessNotProfitMeans
    (businessWithMembers : Prop) : Prop :=
  businessWithMembers

/-- Section 128.1. Prescribed business proportion, special calculations, aggregate business and annual reasons for shortfall. -/
def memberBusinessReportingCompliant
    (solidarityCooperative separateUserAndWorkerCalculations collectiveInterestCooperative prescribedCalculationFollowed thresholdMet reasonsReported includesSubsidiaryAndTransfereeTrustBusiness : Prop) : Prop :=
   (solidarityCooperative → separateUserAndWorkerCalculations) ∧ (collectiveInterestCooperative → prescribedCalculationFollowed) ∧ (¬ thresholdMet → reasonsReported) ∧ includesSubsidiaryAndTransfereeTrustBusiness

/-- Section 128.2. Omitted annual report proportion deemed below threshold absent timely auditor attestation. -/
def memberShareDeemedBelowThreshold
    (annualProportionReported establishesProportionByAuditorAttestation : Prop) (daysFromNoticeReceipt : Nat) : Prop :=
  ¬ annualProportionReported ∧ ¬ (establishesProportionByAuditorAttestation ∧ daysFromNoticeReceipt ≤ 90)

/-- Section 130. Calendar-year default. -/
def calendarYearDefault
    (bylawsSpecifyDifferentYear : Prop) : Prop :=
  ¬ bylawsSpecifyDifferentYear

/-- Section 131. Required books and regulated financial statement form and content. -/
def financialRecordsCompliant
    (keepsNecessaryBooks financialStatementsFollowRegulatedFormAndContent : Prop) : Prop :=
  keepsNecessaryBooks ∧ financialStatementsFollowRegulatedFormAndContent

/-- Section 132. Board report within six months and listed contents. -/
def annualReportCompliant
    (withinSixMonths preparedByBoard identityAndDomicileAndOtherNames leadershipNames noDirectorElectionAgreed disclosedNoDirectorElection membershipCounts statements shareCapitalStatement auditorReport annualMeetingDate employeeCountIfAny affiliationIfAny trainingAndPublicInformationMeasures otherBylawInformation : Prop) : Prop :=
  withinSixMonths ∧ preparedByBoard ∧ identityAndDomicileAndOtherNames ∧ leadershipNames ∧ (noDirectorElectionAgreed → disclosedNoDirectorElection) ∧ membershipCounts ∧ statements ∧ shareCapitalStatement ∧ auditorReport ∧ annualMeetingDate ∧ employeeCountIfAny ∧ affiliationIfAny ∧ trainingAndPublicInformationMeasures ∧ otherBylawInformation

/-- Section 133. Statement approval and two-director certification, reflecting board recommendation and next-year adjustment. -/
def financialStatementsApprovalCompliant
    (boardApproved twoAuthorizedDirectorsCertified reflectsBoardSurplusRecommendation memberDecisionDiffers differenceReflectedNextYear : Prop) : Prop :=
  boardApproved ∧ twoAuthorizedDirectorsCertified ∧ reflectsBoardSurplusRecommendation ∧ (memberDecisionDiffers → differenceReflectedNextYear)

/-- Section 134. Copy to Minister and applicable federation within 30 days. -/
def annualReportDistributionCompliant
    (daysAfterMeeting : Nat) (sentToMinister belongsToFederation sentToFederation : Prop) : Prop :=
  daysAfterMeeting ≤ 30 ∧ sentToMinister ∧ (belongsToFederation → sentToFederation)

/-- Section 135. Ordinary annual appointment and expiry, regulatory exception and individual qualifications. -/
def ordinaryAuditorAppointmentCompliant
    (regulatorExemption appointedAtAnnualMeeting appointmentEndsAtNextMeeting cpaOrderMember requiredPermitApplies permitHeld : Prop) : Prop :=
   (regulatorExemption ∨ (appointedAtAnnualMeeting ∧ appointmentEndsAtNextMeeting)) ∧ cpaOrderMember ∧ (requiredPermitApplies → permitHeld)

/-- Section 136. Minister may appoint on federation or three-member application when no annual appointment. -/
def ministerAuditorAppointmentAllowed
    (noAnnualAppointment federationApplies : Prop) (memberApplicants : Nat) : Prop :=
  noAnnualAppointment ∧ (federationApplies ∨ 3 ≤ memberApplicants)

/-- Section 136.1. Special-meeting dismissal excluding ministerial appointments. -/
def auditorDismissalAllowed
    (appointedByMinister specialMeetingCalledForDismissal : Prop) : Prop :=
  ¬ appointedByMinister ∧ specialMeetingCalledForDismissal

/-- Section 139. Two-thirds consent from present members or representatives permits review engagement. -/
def auditReviewSubstitutionAllowed
    (present consenting : Nat) (annualMeeting : Prop) : Prop :=
  annualMeeting ∧ 0 < present ∧ consenting ≤ present ∧ 2 * present ≤ 3 * consenting

/-- Section 140. Power to require necessary documents and information, distinct from direct access to records. -/
def auditorMayRequireMaterials
    (fromDirectorOfficerMemberOrEmployee necessaryToDuties : Prop) : Prop :=
  fromDirectorOfficerMemberOrEmployee ∧ necessaryToDuties

/-- Section 141. Report to members in the prescribed manner. -/
def auditorMemberReportingCompliant
    (reportedToMembers followsGovernmentRegulation : Prop) : Prop :=
  reportedToMembers ∧ followsGovernmentRegulation

/-- Section 142. Report sent to board and incorporated into annual report. -/
def auditorBoardReportingCompliant
    (sentToBoard includedInAnnualReport : Prop) : Prop :=
  sentToBoard ∧ includedInAnnualReport

/-- Section 143. General meeting allocation on recommendations and net surplus basis. Subparagraph 4 repealed. -/
def surplusDecisionCompliant
    (generalMeeting consideredBoardRecommendations followsPriorIncomeStatement netOfPreferredInterest lawfulAllocation : Prop) : Prop :=
  generalMeeting ∧ consideredBoardRecommendations ∧ followsPriorIncomeStatement ∧ netOfPreferredInterest ∧ lawfulAllocation

/-- Section 144. Three destination classes, subject to listed sections. -/
def surplusDestinationAllowed
    (generalReserve futureRebatesReserveApplies rebate compliesWithSections146148148One149 : Prop) : Prop :=
   (generalReserve ∨ futureRebatesReserveApplies ∨ rebate) ∧ compliesWithSections146148148One149

/-- Section 145. Reserve aggregates accumulated allocations, devolved sums and contributed surplus. -/
def generalReserveBalance
    (yearlyAccumulatedAllocations devolvedSums contributedSurplus recordedBalance : Nat) : Prop :=
  recordedBalance = yearlyAccumulatedAllocations + devolvedSums + contributedSurplus

/-- Section 146. Two separate minimum 10% allocations while equity is below 40% of debts. -/
def mandatoryReserveAllocationCompliant
    (netSurplus equity debts firstReserveAllocation extraReserveAllocation extraShareRebates : Nat) : Prop :=
  5 * equity < 2 * debts → (netSurplus ≤ 10 * firstReserveAllocation ∧ netSurplus ≤ 10 * (extraReserveAllocation + extraShareRebates))

/-- Section 146.0.1. Auxiliary-member business surplus to general reserve without enabling by-law. -/
def auxiliaryShareMustGoToGeneralReserve
    (bylawAllowsAuxiliaryRebates resultingSurplusUnder149SecondParagraph : Prop) : Prop :=
  ¬ bylawAllowsAuxiliaryRebates ∧ resultingSurplusUnder149SecondParagraph

/-- Section 146.1. Qualifying devolved sums go to reserve except Conseil redistribution under board policy. -/
def devolvedSumMustGoToGeneralReserve
    (qualifyingDevolution councilRedistributesToEligibleEntityUnderBoardPolicy : Prop) : Prop :=
  qualifyingDevolution ∧ ¬ councilRedistributesToEligibleEntityUnderBoardPolicy

/-- Section 147. Bars division and draws from general reserve. -/
def generalReserveUseProhibited
    (generalReserve dividedAmongMembersOrAuxiliaryMembers drawnUponIncludingForRebates : Prop) : Prop :=
  generalReserve ∧ (dividedAmongMembersOrAuxiliaryMembers ∨ drawnUponIncludingForRebates)

/-- Section 148. Both articles restrictions required for non-profit declaration and for collective-interest cooperative. -/
def articlesRestrictionsCompliant
    (declaresNonProfit collectiveInterestCooperative barsRebates barsMemberPreferredShareInterest : Prop) : Prop :=
   (declaresNonProfit ∨ collectiveInterestCooperative) → (barsRebates ∧ barsMemberPreferredShareInterest)

/-- Section 148.1. Authorized undertaking to lender barring rebates or limiting form. -/
def financialAssistanceRebateUndertakingAllowed
    (bylawAuthorizes conditionsAndPeriodMet counterpartyProvidesAssistance barsMemberRebates limitsRebatesToSection152Form : Prop) : Prop :=
  bylawAuthorizes ∧ conditionsAndPeriodMet ∧ counterpartyProvidesAssistance ∧ (barsMemberRebates ∨ limitsRebatesToSection152Form)

/-- Section 149. Proportionate cap for member and auxiliary business allocations. -/
def memberBusinessSurplusCap
    (netSurplus eligibleBusiness totalBusiness intendedAllocation : Nat) : Prop :=
  0 < totalBusiness ∧ eligibleBusiness ≤ totalBusiness ∧ intendedAllocation * totalBusiness ≤ netSurplus * eligibleBusiness

/-- Section 149.0.1. Future rebate reserve created by by-law to stabilize payments if articles permit rebates. -/
def futureRebateReserveCreationAllowed
    (articlesBarRebates formedByBylaw stabilizationPurpose : Prop) : Prop :=
  ¬ articlesBarRebates ∧ formedByBylaw ∧ stabilizationPurpose

/-- Section 149.0.2. Required rebate authority and optional compliant winding-up provision. -/
def futureRebateReserveBylawsCompliant
    (permitsRebatesToMembersAndApplicableAuxiliaries providesWindingUpRemittance windingUpTermsMatch183Eight : Prop) : Prop :=
  permitsRebatesToMembersAndApplicableAuxiliaries ∧ (providesWindingUpRemittance → windingUpTermsMatch183Eight)

/-- Section 149.0.3. Board allotment of proportional reserve rebates on by-law basis subject to adapted section 38. -/
def futureReserveRebateAllowed
    (bylawsContainRequiredAuthority followsBylawsOrBoardPolicy eligibleMemberOrAuxiliary proportionalToEligibleBusinessWithinBylawPeriod adaptedSection38Met : Prop) : Prop :=
  bylawsContainRequiredAuthority ∧ followsBylawsOrBoardPolicy ∧ eligibleMemberOrAuxiliary ∧ proportionalToEligibleBusinessWithinBylawPeriod ∧ adaptedSection38Met

/-- Section 149.0.4. Annual reserve statement includes total rebates allotted for fiscal year. -/
def futureReserveStatementCompliant
    (hasFutureRebateReserve providesReserveStatement includesAnnualTotalRebates : Prop) : Prop :=
  hasFutureRebateReserve → providesReserveStatement ∧ includesAnnualTotalRebates

/-- Section 149.1. Specified cooperative classes may create enhancement reserve by by-law. -/
def enhancementReserveCreationAllowed
    (producer work shareholdingWorkers constitutedByBylaw enhancesServiceUse : Prop) : Prop :=
   (producer ∨ work ∨ shareholdingWorkers) ∧ constitutedByBylaw ∧ enhancesServiceUse

/-- Section 149.2. Reserve by-laws permit rebates to former members and may specify qualifying winding-up remittance. -/
def enhancementReserveBylawsCompliant
    (permitsRebatesToFormerMembersOrAuxiliaries includesWindingUpRemittance windingUpTermsMatch183Nine : Prop) : Prop :=
  permitsRebatesToFormerMembersOrAuxiliaries ∧ (includesWindingUpRemittance → windingUpTermsMatch183Nine)

/-- Section 149.3. Board allocation of otherwise unavailable surplus, with positive general reserve and proportional cap. -/
def enhancementReserveAllocationAllowed
    (boardActs existingEnhancementReserve positiveGeneralReserve surplusCannotBeAllottedToMembersOrAuxiliaries : Prop) (netSurplus memberBusiness totalBusiness allocation : Nat) : Prop :=
  boardActs ∧ existingEnhancementReserve ∧ positiveGeneralReserve ∧ surplusCannotBeAllottedToMembersOrAuxiliaries ∧ memberBusinessSurplusCap netSurplus memberBusiness totalBusiness allocation

/-- Section 136. Directors may appoint on vacancy. -/
def boardMayAppointAuditor (officeVacant : Prop) : Prop :=
  officeVacant

/-- Section 136.1. The special meeting or directors may fill the dismissal vacancy. -/
def dismissalVacancyFilled (specialMeetingAppointed boardAppointedAfterMeetingDidNot : Prop) :
    Prop :=
  specialMeetingAppointed ∨ boardAppointedAfterMeetingDidNot

/-- Section 140. The auditor has direct access to these cooperative records. -/
def auditorHasDirectAccess (booksAccountsSecuritiesOrVouchersOfCooperative : Prop) : Prop :=
  booksAccountsSecuritiesOrVouchersOfCooperative

/-- Section 143. Positive balance and, for auxiliaries, enabling by-laws. -/
def annualRebateRecipientEligible (memberDuringFiscalYear auxiliaryDuringFiscalYear
    bylawsAllowAuxiliaryRebates positiveGeneralReserve : Prop) : Prop :=
  positiveGeneralReserve ∧
    (memberDuringFiscalYear ∨ (auxiliaryDuringFiscalYear ∧ bylawsAllowAuxiliaryRebates))

def annualSurplusRebatePeriodAllowed (fiscalYears : Nat) (bylawsAuthorizeConsecutivePeriod : Prop) :
    Prop :=
  fiscalYears = 1 ∨ (2 ≤ fiscalYears ∧ fiscalYears ≤ 4 ∧ bylawsAuthorizeConsecutivePeriod)

/-- Section 149. The board calculates even when auxiliary rebates are unavailable. -/
def hypotheticalAuxiliarySurplusRequired (bylawAllowsAuxiliaryRebates : Prop) : Prop :=
  ¬ bylawAllowsAuxiliaryRebates

end QuebecLaw.Cooperatives.ReportingAuditAndSurplus
