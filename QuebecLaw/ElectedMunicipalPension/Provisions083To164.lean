import Std

namespace QuebecLaw.ElectedMunicipalPension.Provisions083To164

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 63.0.11. Eligibility for equivalent credit on qualifying past regional or Baie-James council service. -/
def regionalPastServiceCredit (a : Applicability) (participatingRegionalCouncilMember eligiblePastCouncilSalary afterDecember19_2001 satisfiesEnclosedMunicipalityLimit : Prop) : Prop :=
  a.verified ∧ (participatingRegionalCouncilMember ∧ eligiblePastCouncilSalary ∧ afterDecember19_2001 ∧ satisfiesEnclosedMunicipalityLimit)

/-- Section 63.0.12. Written redemption application identifying period, copied to Regional Government and due within 90 days after leaving council. -/
def regionalRedemptionApplication (a : Applicability) (daysAfterCessation : Nat) (written specifiedPeriod copyToRegionalGovernment previouslyAppliedForPeriod : Prop) : Prop :=
  a.verified ∧ (written ∧ specifiedPeriod ∧ copyToRegionalGovernment ∧ ¬ previouslyAppliedForPeriod ∧ daysAfterCessation ≤ 90)

/-- Section 63.0.13. Participant contribution and Regional Government funding difference verified separately. -/
def regionalRedemptionPayments (a : Applicability) (participantPaid regionPaid verifiedParticipantContribution requiredFunding : Nat) : Prop :=
  a.verified ∧ (participantPaid = verifiedParticipantContribution ∧ participantPaid + regionPaid = requiredFunding)

/-- Section 63.0.14. Credited service deemed plan participation except surplus distribution. -/
def regionalRedemptionDeemedParticipation (a : Applicability) (exercisedRegionalRedemption relatesToCreditedService surplusPaymentPurpose : Prop) : Prop :=
  a.verified ∧ (exercisedRegionalRedemption ∧ relatesToCreditedService ∧ ¬ surplusPaymentPurpose)

/-- Section 63.1. Statement route after initiation of a qualifying family proceeding. -/
def formalUnionPartitionStatement (a : Applicability) (qualifyingProceeding introduced prescribedApplication : Prop) : Prop :=
  a.verified ∧ (qualifyingProceeding ∧ introduced ∧ prescribedApplication)

/-- Section 63.1.1. Conjugal eligibility, 12-month agreement window and 50% value ceiling for de facto partition. -/
def deFactoPartitionAgreement (a : Applicability) (monthsAfterSeparation conjugalYears spouseAmount accruedValue : Nat) (separated neitherMarriedOrInCivilUnion publiclyRepresented childBornOrExpected prescribedConditions : Prop) : Prop :=
  a.verified ∧ (separated ∧ neitherMarriedOrInCivilUnion ∧ publiclyRepresented ∧ prescribedConditions ∧ monthsAfterSeparation ≤ 12 ∧ ((childBornOrExpected ∧ 1 ≤ conjugalYears) ∨ 3 ≤ conjugalYears) ∧ 2 * spouseAmount ≤ accruedValue)

/-- Section 63.2. Accrued benefits determined under regulatory valuation rules for partition or assignment. -/
def partitionBenefitValuation (a : Applicability) (partitionOrAssignment underRegulatoryValuationMethod : Prop) : Prop :=
  a.verified ∧ (partitionOrAssignment ∧ underRegulatoryValuationMethod)

/-- Section 63.3. Retraite Québec pays awarded spouse funds following prescribed application. -/
def payAwardedPartitionSum (a : Applicability) (awardedToSpouse prescribedApplication paidByRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (awardedToSpouse ∧ prescribedApplication → paidByRetraiteQuebec)

/-- Section 63.4. Protection of sums paid to spouse, interest and resulting benefits. -/
def spousePartitionProtection (a : Applicability) (coveredSumInterestOrBenefit inalienable unseizable : Prop) : Prop :=
  a.verified ∧ (coveredSumInterestOrBenefit → inalienable ∧ unseizable)

/-- Section 63.5. Adjust subsequent plan sums in accordance with applicable rules after partition payment. -/
def adjustPaymentsAfterPartition (a : Applicability) (awardedSumPaid subsequentMembershipPayment adjustedUnderRules : Prop) : Prop :=
  a.verified ∧ (awardedSumPaid ∧ subsequentMembershipPayment → adjustedUnderRules)

/-- Section 63.6. Partition extinguishes other spousal claims subject to resumption of cohabitation. -/
def lossOfOtherSpouseBenefits (a : Applicability) (separationFromBedAndBoard partitionObtained accruedBenefitsIncluded resumedCohabitation : Prop) : Prop :=
  a.verified ∧ (separationFromBedAndBoard ∧ partitionObtained ∧ accruedBenefitsIncluded ∧ ¬ resumedCohabitation)

/-- Section 63.7. Chapter X review excluded for accrual establishment and assessment decisions. -/
def assessmentDecisionReviewExcluded (a : Applicability) (decisionOfRetraiteQuebec concernsEstablishmentAndAssessment : Prop) : Prop :=
  a.verified ∧ (decisionOfRetraiteQuebec ∧ concernsEstablishmentAndAssessment)

/-- Section 64. Retraite Québec has designated actuaries prepare valuation at least every three years. -/
def actuarialValuationInterval (a : Applicability) (intervalYears : Nat) (designatedActuaries : Prop) : Prop :=
  a.verified ∧ (intervalYears ≤ 3 ∧ designatedActuaries)

/-- Section 65. Rate revision by regulation effective January 1 after minister receives report. -/
def reviseContributionRate (a : Applicability) (governmentRegulation afterActuarialValuation effectiveJanuary1AfterReportReceipt : Prop) : Prop :=
  a.verified ∧ (governmentRegulation ∧ afterActuarialValuation ∧ effectiveJanuary1AfterReportReceipt)

/-- Section 66. Participants who continue on resulting council retain qualifying participation. -/
def councilContinuationAfterAmalgamation (a : Applicability) (participant becameResultingCouncilMember amalgamationOrAnnexation : Prop) : Prop :=
  a.verified ∧ (participant ∧ becameResultingCouncilMember ∧ amalgamationOrAnnexation)

/-- Section 67. May continue participation until next regular election unless amalgamation or annexation rules provide otherwise. -/
def cessationAfterAmalgamation (a : Applicability) (participant ceasedCouncilMembership followingAmalgamationOrAnnexation specialRulesOtherwise beforeOrOnNextRegularElection : Prop) : Prop :=
  a.verified ∧ (participant ∧ ceasedCouncilMembership ∧ followingAmalgamationOrAnnexation ∧ ¬ specialRulesOtherwise ∧ beforeOrOnNextRegularElection)

/-- Section 67.1. Joining bylaw can take effect at majority oath following qualifying amalgamation. -/
def amalgamationBylawEffect (a : Applicability) (formerlyParticipatingMunicipality newJoiningBylaw majorityOathDate timelyEntryIntoForce : Prop) : Prop :=
  a.verified ∧ (formerlyParticipatingMunicipality ∧ newJoiningBylaw ∧ majorityOathDate ∧ timelyEntryIntoForce)

/-- Section 67.2. Effective-date route for eligible reform cities remunerating councillors during covered period. -/
def reformCityBylawEffect (a : Applicability) (cityUnder2000Reform joiningBylaw paidRemunerationForStatutoryPeriod : Prop) : Prop :=
  a.verified ∧ (cityUnder2000Reform ∧ joiningBylaw ∧ paidRemunerationForStatutoryPeriod)

/-- Section 67.3. Continue beneficiary status following verified reconstitution. -/
def reconstitutedMunicipalityContinuation (a : Applicability) (participant becameCouncilMemberFollowingReorganization reconstitutedMunicipality : Prop) : Prop :=
  a.verified ∧ (participant ∧ becameCouncilMemberFollowingReorganization ∧ reconstitutedMunicipality)

/-- Section 68. Deposit funds with Caisse except sums immediately required for payment. -/
def depositPlanFunds (a : Applicability) (receivedUnderAct immediatelyNeeded depositedWithCaisse : Prop) : Prop :=
  a.verified ∧ (receivedUnderAct ∧ ¬ immediatelyNeeded → depositedWithCaisse)

/-- Section 70. Annual fund report to Retraite Québec and onward copy to pension committee. -/
def annualFundReport (a : Applicability) (caisseSubmittedToRetraiteQuebec copyTransmittedToCommittee : Prop) : Prop :=
  a.verified ∧ (caisseSubmittedToRetraiteQuebec ∧ copyTransmittedToCommittee)

/-- Section 70.1. Chair and six members, three jointly recommended including a beneficiary. -/
def pensionCommitteeComposition (a : Applicability) (otherMembers jointlyRecommended : Nat) (hasChair oneRecommendedBeneficiary : Prop) : Prop :=
  a.verified ∧ (hasChair ∧ otherMembers = 6 ∧ jointlyRecommended = 3 ∧ oneRecommendedBeneficiary)

/-- Section 70.2. Committee approval of financial statements within thirty days after receipt. -/
def approveFinancialStatements (a : Applicability) (daysFromReceipt : Nat) (approved : Prop) : Prop :=
  a.verified ∧ (approved ∧ daysFromReceipt ≤ 30)

/-- Section 70.2.1. Committee may request study if administrative expenses unaffected. -/
def requestAdministrationStudy (a : Applicability) (requestToRetraiteQuebec administrationStudy affectsAdministrationCosts : Prop) : Prop :=
  a.verified ∧ (requestToRetraiteQuebec ∧ administrationStudy ∧ ¬ affectsAdministrationCosts)

/-- Section 70.3. Member remains in office until replacement or reappointment. -/
def memberHoldover (a : Applicability) (termExpired replaced reappointed : Prop) : Prop :=
  a.verified ∧ (termExpired ∧ ¬ replaced ∧ ¬ reappointed)

/-- Section 70.4. Ordinary members are unpaid apart from statutory allowances and expenses. -/
def ordinaryCommitteeCompensation (a : Applicability) (committeeMember chair remunerated : Prop) : Prop :=
  a.verified ∧ (committeeMember ∧ ¬ chair → ¬ remunerated)

/-- Section 70.5. Quorum includes chair and two each from the jointly recommended and other members. -/
def committeeQuorum (a : Applicability) (recommended otherMembers : Nat) (chairPresent : Prop) : Prop :=
  a.verified ∧ (chairPresent ∧ 2 ≤ recommended ∧ 2 ≤ otherMembers)

/-- Section 70.6. Independent chair appointed by Government after consultation for up to three years. -/
def chairAppointment (a : Applicability) (termYears : Nat) (independent appointedByGovernment membersConsulted : Prop) : Prop :=
  a.verified ∧ (termYears ≤ 3 ∧ independent ∧ appointedByGovernment ∧ membersConsulted)

/-- Section 70.6.1. Temporary replacement by management-plan chair, or public employees plan chair if first unavailable. -/
def interimChairPriority (a : Applicability) (chairUnavailable managementChairAvailable replacementByManagementChair replacementByPublicEmployeeChair : Prop) : Prop :=
  a.verified ∧ (chairUnavailable ∧ ((managementChairAvailable ∧ replacementByManagementChair) ∨ (¬ managementChairAvailable ∧ replacementByPublicEmployeeChair)))

/-- Section 70.6.2. Chair votes only to break ties on eligible matters. -/
def chairVotingPower (a : Applicability) (tie excludedSubject : Prop) : Prop :=
  a.verified ∧ (tie ∧ ¬ excludedSubject)

/-- Section 70.7. Secretary selected from agency employees other than agency secretary. -/
def committeeSecretaryDesignation (a : Applicability) (designatedByRetraiteQuebec employee agencySecretary : Prop) : Prop :=
  a.verified ∧ (designatedByRetraiteQuebec ∧ employee ∧ ¬ agencySecretary)

/-- Section 70.8. Internal committee bylaws require Government approval to take effect. -/
def effectiveCommitteeBylaw (a : Applicability) (internalBylaw governmentApproved : Prop) : Prop :=
  a.verified ∧ (internalBylaw ∧ governmentApproved)

/-- Section 70.9. Approved minutes certified by an authorized officer are authentic. -/
def authenticCommitteeMinutes (a : Applicability) (approvedMinutes certifiedByAuthorizedPerson : Prop) : Prop :=
  a.verified ∧ (approvedMinutes ∧ certifiedByAuthorizedPerson)

/-- Section 70.10. Retraite Québec officers and employees excluded from committee membership. -/
def committeeMembershipBar (a : Applicability) (chiefExecutive vicePresident agencyEmployee : Prop) : Prop :=
  a.verified ∧ (chiefExecutive ∨ vicePresident ∨ agencyEmployee)

/-- Section 70.10.1. Immunity for good-faith acts or omissions in exercise of functions. -/
def goodFaithProceedingsBar (a : Applicability) (committeeOrMember goodFaith withinFunctions : Prop) : Prop :=
  a.verified ∧ (committeeOrMember ∧ goodFaith ∧ withinFunctions)

/-- Section 71. Review application to Retraite Québec within one year after decision mailed. -/
def reviewApplicationTiming (a : Applicability) (monthsAfterMailing : Nat) (eligibleApplicant listedDecisionTopic filedWithRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (eligibleApplicant ∧ listedDecisionTopic ∧ filedWithRetraiteQuebec ∧ monthsAfterMailing ≤ 12)

/-- Section 72. Four-member review committee requires four members for quorum. -/
def reviewCommitteeQuorum (a : Applicability) (membersPresent : Nat) : Prop :=
  a.verified ∧ (4 ≤ membersPresent)

/-- Section 73. Opportunity to be heard, prompt disposition and written decision notice. -/
def disposeOfReview (a : Applicability) (opportunityForObservations decidedWithoutDelay notifiedInWriting : Prop) : Prop :=
  a.verified ∧ (opportunityForObservations ∧ decidedWithoutDelay ∧ notifiedInWriting)

/-- Section 74. Equally divided review referred to arbitrator. -/
def tieReferralToArbitration (a : Applicability) (equallyDivided referredToArbitrator : Prop) : Prop :=
  a.verified ∧ (equallyDivided → referredToArbitrator)

/-- Section 74.1. Review applicant has 90 days after notice to seek arbitration. -/
def arbitrationApplicationTiming (a : Applicability) (daysAfterNotification : Nat) (applicantAppliedForReview : Prop) : Prop :=
  a.verified ∧ (applicantAppliedForReview ∧ daysAfterNotification ≤ 90)

/-- Section 74.2. Government may appoint qualified arbitrators where committee approved fewer than two and was consulted. -/
def alternateArbitratorAppointment (a : Applicability) (approvedByCommittee : Nat) (governmentConsulted eligibleNominee : Prop) : Prop :=
  a.verified ∧ (approvedByCommittee < 2 ∧ governmentConsulted ∧ eligibleNominee)

/-- Section 74.3. Apply R-10 sections 184–186 to arbitration under section 74.1. -/
def arbitrationImportedRules (a : Applicability) (applicationUnder741 verifiedRelatedR10Rule : Prop) : Prop :=
  a.verified ∧ (applicationUnder741 ∧ verifiedRelatedR10Rule)

/-- Section 75. Government may determine prescribed rates and computation rules. -/
def interestRuleAuthority (a : Applicability) (interestFixedByRegulation governmentRegulation : Prop) : Prop :=
  a.verified ∧ (interestFixedByRegulation ∧ governmentRegulation)

/-- Section 76. Transmit municipal bylaw to Retraite Québec and minister within 30 days. -/
def sendMunicipalBylawCopies (a : Applicability) (daysAfterAdoption : Nat) (sentRetraiteQuebec sentMinister : Prop) : Prop :=
  a.verified ∧ (daysAfterAdoption ≤ 30 ∧ sentRetraiteQuebec ∧ sentMinister)

/-- Section 76.1. Recipients eligible for the historical $86.3 million surplus. -/
def historicalSurplusEligible (a : Applicability) (localMunicipalityPartyAtEndOf2000 bodyUnderSection20AtEndOf2000 : Prop) : Prop :=
  a.verified ∧ (localMunicipalityPartyAtEndOf2000 ∨ bodyUnderSection20AtEndOf2000)

/-- Section 76.2. Proportional initial allocation by eligible contributions including annual compound interest. -/
def proportionalSurplusShare (a : Applicability) (entityPaidWithInterest totalPaidWithInterest totalSurplus allocated : Nat) : Prop :=
  a.verified ∧ (0 < totalPaidWithInterest ∧ entityPaidWithInterest ≤ totalPaidWithInterest ∧ allocated * totalPaidWithInterest = totalSurplus * entityPaidWithInterest)

/-- Section 76.3. Allocated surplus share determines municipality's proportional administrative costs. -/
def surplusAdministrationCosts (a : Applicability) (portion allSurplus costs share : Nat) : Prop :=
  a.verified ∧ (0 < allSurplus ∧ portion ≤ allSurplus ∧ share * allSurplus = costs * portion)

/-- Section 76.4. Coverage for 1989–2000 participants or predecessor participation with transferred sums. -/
def historicalSupplementaryEligibility (a : Applicability) (participated1989Through2000 priorGeneralPlan transferredPriorSums : Prop) : Prop :=
  a.verified ∧ (participated1989Through2000 ∨ (priorGeneralPlan ∧ transferredPriorSums))

/-- Section 76.5. Supplementary plan approved and adopted by order effective January 1, 2002. -/
def supplementaryPlanEffect (a : Applicability) (municipalUnionApproved adoptedByGovernmentOrder january1_2002Effect : Prop) : Prop :=
  a.verified ∧ (municipalUnionApproved ∧ adoptedByGovernmentOrder ∧ january1_2002Effect)

/-- Section 76.6. Retraite Québec administers and arranges valuation at least every three years. -/
def supplementaryPlanValuation (a : Applicability) (intervalYears : Nat) (administeredByRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (administeredByRetraiteQuebec ∧ intervalYears ≤ 3)

/-- Section 76.7. No credit for period of court-ordered cessation following final qualifying conviction. -/
def excludedCouncilService (a : Applicability) (finalConviction proceedingBasedOnCoveredApplication forcedCessationUnderJudgment : Prop) : Prop :=
  a.verified ∧ (finalConviction ∧ proceedingBasedOnCoveredApplication ∧ forcedCessationUnderJudgment)

/-- Section 77. Specified community executive chairs join from January 1, 1989. -/
def legacyExecutiveChairParticipation (a : Applicability) (coveredExecutiveChair predecessorParticipantAtEndOf1988 : Prop) : Prop :=
  a.verified ∧ (coveredExecutiveChair ∧ predecessorParticipantAtEndOf1988)

/-- Section 78. Refund accumulated uncredited legacy service excluding existing legacy pension recipients. -/
def refundUncreditedLegacyService (a : Applicability) (councilMemberOnOrAfterEndOf1988 appliedToRetraiteQuebec legacyServiceNotCredited alreadyReceivingLegacyPension : Prop) : Prop :=
  a.verified ∧ (councilMemberOnOrAfterEndOf1988 ∧ appliedToRetraiteQuebec ∧ legacyServiceNotCredited ∧ ¬ alreadyReceivingLegacyPension)

/-- Section 79. Deemed entitlement to former plan pension even with less than eight years of service. -/
def legacyVestingDeemed (a : Applicability) (councillorAtEndOf1988 predecessorPlanParticipantAtThatDate : Prop) : Prop :=
  a.verified ∧ (councillorAtEndOf1988 ∧ predecessorPlanParticipantAtThatDate)

/-- Section 80. Keeps legacy pension and stays out of plan absent timely election. -/
def returningLegacyPensioner (a : Applicability) (legacyPensionRecipient rejoinedCoveredMunicipalCouncil timelyElectionToParticipate : Prop) : Prop :=
  a.verified ∧ (legacyPensionRecipient ∧ rejoinedCoveredMunicipalCouncil ∧ ¬ timelyElectionToParticipate)

/-- Section 80.1. Ordinary plan pension subject to federal defined-benefit limit. -/
def federalDefinedBenefitCeiling (a : Applicability) (ordinaryPension statutoryLimit : Nat) : Prop :=
  a.verified ∧ (ordinaryPension ≤ statutoryLimit)

/-- Section 80.2. Prior-service redemption benefits subject to independently verified federal cap. -/
def redeemedPriorServiceCeiling (a : Applicability) (priorServiceBenefit statutoryLimit : Nat) : Prop :=
  a.verified ∧ (priorServiceBenefit ≤ statutoryLimit)

/-- Section 81. Administrative expenses paid from plan's Caisse fund. -/
def administrativeCostFunding (a : Applicability) (planAdministrativeCost paidFromPlanCaisseFund : Prop) : Prop :=
  a.verified ∧ (planAdministrativeCost → paidFromPlanCaisseFund)

/-- Section 82. Designated municipal affairs minister administers Act. -/
def responsiblePortfolioMinister (a : Applicability) (ministerOfNamedMunicipalAffairsPortfolio : Prop) : Prop :=
  a.verified ∧ (ministerOfNamedMunicipalAffairsPortfolio)

/-- Section 103. Provisional municipal contribution of 2.14 times participant contribution before rate regulation. -/
def provisionalContribution (a : Applicability) (municipalContribution participantContribution : Nat) (section75RateSet : Prop) : Prop :=
  a.verified ∧ (¬ section75RateSet ∧ 100 * municipalContribution = 214 * participantContribution)

end QuebecLaw.ElectedMunicipalPension.Provisions083To164
