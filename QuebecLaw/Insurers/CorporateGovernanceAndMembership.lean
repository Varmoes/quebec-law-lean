namespace QuebecLaw.Insurers.CorporateGovernanceAndMembership

/-- A-32.1, s. 264. Payment or declaration bar where reasonable grounds support current or prospective inadequacy. -/
def interestProhibited (reasonableGroundsInadequateAssetsOrCapital : Prop) : Prop :=
  reasonableGroundsInadequateAssetsOrCapital

/-- A-32.1, s. 265. Ordinary redemption bar and death or cessation exception. -/
def ordinaryRedemptionProhibited (deathOrCessation reasonableGroundsInadequacy : Prop) : Prop :=
  ¬ deathOrCessation ∧ reasonableGroundsInadequacy

/-- A-32.1, s. 266. Ordinary Québec majority and special one-third threshold. -/
def quebecResidencyThresholdMet (directors quebecResidents : Nat) (exceptionApplies : Prop) : Prop :=
  (exceptionApplies ∧ directors ≤ 3 * quebecResidents) ∨ (¬ exceptionApplies ∧ directors < 2 * quebecResidents)

/-- A-32.1, s. 267. Special resolution and by-law route for a private-act insurer. -/
def directorCountDecisionComplies (privateQuebecAct specialResolution prescribedByByLaws : Prop) : Prop :=
  privateQuebecAct ∧ specialResolution ∧ prescribedByByLaws

/-- A-32.1, s. 268. One or more directors elected exclusively by nonshareholder members within the one-third ceiling. -/
def memberElectedDirectorsComply (directors memberElected : Nat) : Prop :=
  1 ≤ memberElected ∧ 3 * memberElected ≤ directors

/-- A-32.1, s. 269. Civil Code and dishonesty conviction routes, with pardon exception. -/
def directorDisqualified (civilCodeDisqualification convictedFraudOrDishonesty pardon : Prop) : Prop :=
  civilCodeDisqualification ∨ (convictedFraudOrDishonesty ∧ ¬ pardon)

/-- A-32.1, s. 270. Authority’s discretionary removal grounds. -/
def directorRemovalGrounds (holdsOffice disqualified : Prop) : Prop :=
  holdsOffice ∧ disqualified

/-- A-32.1, s. 271. Written notice to both recipients and ten-day minimum. -/
def removalNoticeComplies (observationDays : Nat) (writtenToDirector writtenToCompanyOrAssociation : Prop) : Prop :=
  writtenToDirector ∧ writtenToCompanyOrAssociation ∧ 10 ≤ observationDays

/-- A-32.1, s. 272. Thirty-day contest deadline. -/
def removalChallengeTimely (daysAfterNotification : Nat) : Prop :=
  daysAfterNotification ≤ 30

/-- A-32.1, s. 273. Insurer ineligibility or voting bar under either specified order. -/
def regulatedDirectorDisqualified (cannotDirectInsurer votingRightsBarredByCoveredOrder : Prop) : Prop :=
  cannotDirectInsurer ∨ votingRightsBarredByCoveredOrder

/-- A-32.1, s. 274. At least half of board members are mutual members. -/
def mutualBoardCompositionComplies (directors mutualMembers : Nat) : Prop :=
  directors ≤ 2 * mutualMembers

/-- A-32.1, s. 275. Optional tenure condition and ninety-day cap. -/
def minimumMembershipConditionMet (byLawMinimum daysAsMember : Nat) : Prop :=
  byLawMinimum ≤ 90 ∧ byLawMinimum ≤ daysAsMember

/-- A-32.1, s. 276. Bar on employees of member mutual companies and affiliated groups. -/
def federatedMutualEmployeeDisqualified (federationMember employeeOfMutual employeeOfAffiliate : Prop) : Prop :=
  federationMember ∧ (employeeOfMutual ∨ employeeOfAffiliate)

/-- A-32.1, s. 277. Minimum board quorum is a strict majority of directors in office. -/
def boardQuorumMet (directorsInOffice present : Nat) : Prop :=
  directorsInOffice < 2 * present

/-- A-32.1, s. 278. Nondelegable appointment, dismissal and compensation powers. -/
def actuaryPowerNondelegable (appointment dismissal remuneration : Prop) : Prop :=
  appointment ∨ dismissal ∨ remuneration

/-- A-32.1, s. 279. Section 278’s mutual-company exception for federation-supplied service. -/
def actuaryRestrictionAppliesToMutual (memberFederationSuppliesActuary : Prop) : Prop :=
  ¬ memberFederationSuppliesActuary

/-- A-32.1, s. 280. Identifies the two adapted paragraphs of S-31.1 section 156. -/
def adaptedDistributionReferences (paragraph : Nat) : Prop :=
  paragraph = 3 ∨ paragraph = 4

/-- A-32.1, s. 281. Assent, unrecovered money and four routes to solidary restoration. -/
def directorsRestorationGrounds (votedOrConsented impermissibleCommission impermissibleInterest impermissibleRedemptionOrPayment impermissibleIndemnity amountUnrecovered : Prop) : Prop :=
  votedOrConsented ∧ amountUnrecovered ∧ (impermissibleCommission ∨ impermissibleInterest ∨ impermissibleRedemptionOrPayment ∨ impermissibleIndemnity)

/-- A-32.1, s. 282. Identifies the omitted and substituted references in S-31.1 sections 157–158. -/
def adaptedRecoveryReference (reference : Nat) : Prop :=
  reference = 155 ∨ reference = 156

/-- A-32.1, s. 283. Corporate, mutual and association membership and temporary deemed membership. -/
def insurerMembership (corporateShareholder qualifyingNonshareholder mutualMember associationParty currentDeemedMember : Prop) : Prop :=
  corporateShareholder ∨ qualifyingNonshareholder ∨ mutualMember ∨ associationParty ∨ currentDeemedMember

/-- A-32.1, s. 284. Registers and their required contents. -/
def memberRegisterComplies (keptInBooks includesRequiredNames includesRequiredAddresses : Prop) : Prop :=
  keptInBooks ∧ includesRequiredNames ∧ includesRequiredAddresses

/-- A-32.1, s. 285. One vote per mutual member in that capacity. -/
def mutualMemberVotes (isMutualMember : Bool) : Nat :=
  if isMutualMember then 1 else 0

/-- A-32.1, s. 286. Quorum route and reconvened-meeting route with preserved agenda. -/
def mutualMeetingMayProceed (membersPresent defaultOrPrescribedQuorumMet validSecondCall sameAgenda : Prop) : Prop :=
  defaultOrPrescribedQuorumMet ∨ (membersPresent ∧ validSecondCall ∧ sameAgenda)

/-- A-32.1, s. 287. By-law authorization and one-person proxy ceiling. -/
def mutualProxyComplies (represented : Nat) (byLawsPermit businessCorporationsActComplies : Prop) : Prop :=
  byLawsPermit ∧ businessCorporationsActComplies ∧ represented ≤ 1

/-- A-32.1, s. 288. Identifies the two adapted S-31.1 meeting rules and federation condition. -/
def mutualMeetingAdaptation (sectionNumber : Nat) (federationMember : Prop) : Prop :=
  sectionNumber = 163 ∨ (sectionNumber = 165 ∧ federationMember)

/-- A-32.1, s. 288.1. Default one-vote rule applies absent contrary terms. -/
def associationDefaultVote (constitutingContractProvidesOtherwise : Prop) : Prop :=
  ¬ constitutingContractProvidesOtherwise

/-- A-32.1, s. 288.2. Quorum and reconvened meeting under the association contract. -/
def associationMeetingMayProceed (membersPresent defaultOrContractQuorumMet validSecondCall sameAgenda : Prop) : Prop :=
  defaultOrContractQuorumMet ∨ (membersPresent ∧ validSecondCall ∧ sameAgenda)

/-- A-32.1, s. 288.3. The constituting contract and single-member ceiling for mandataries. -/
def associationMandateComplies (represented : Nat) (contractPermits : Prop) : Prop :=
  contractPermits ∧ represented ≤ 1

/-- A-32.1, s. 289. Federation’s cost responsibility for a supplied professional called to a meeting. -/
def federationPaysProfessionalMeetingCosts (federationSuppliesCalledProfessional calledToMeeting : Prop) : Prop :=
  federationSuppliesCalledProfessional ∧ calledToMeeting

/-- A-32.1, s. 290. Nonshareholder members receive the same financial statement rights as shareholders. -/
def nonshareholderHasFinancialStatementRights (regulatedCorporation mutualControls sameAuthorizedClass nonshareholderMember : Prop) : Prop :=
  regulatedCorporation ∧ mutualControls ∧ sameAuthorizedClass ∧ nonshareholderMember

end QuebecLaw.Insurers.CorporateGovernanceAndMembership
