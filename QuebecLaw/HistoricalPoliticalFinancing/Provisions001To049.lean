import Std

namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions001To049

/-- Historical applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  beforeReplacementOrVerifiedSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.beforeReplacementOrVerifiedSaving

/-- Section 1. Ordinary contribution definition for monetary and in-kind contributions, subject to statutory exclusions. -/
def ordinaryContribution (a : Applicability) (contextUsesOrdinaryDefinition qualifyingPoliticalRecipient politicalPurpose moneyDonated freeService freeGoods excludedUnderSection2 : Prop) : Prop :=
  a.verified ∧ (contextUsesOrdinaryDefinition ∧ qualifyingPoliticalRecipient ∧ politicalPurpose ∧ (moneyDonated ∨ freeService ∨ freeGoods) ∧ ¬ excludedUnderSection2)

/-- Section 2. Historical $25 limits for annual individual dues, convention registration and political event admission. -/
def smallPaymentExclusion (a : Applicability) (cents : Nat) (annualMembershipPaidByNaturalPerson conventionRegistration politicalActivityEntry : Prop) : Prop :=
  a.verified ∧ (cents ≤ 2500 ∧ (annualMembershipPaidByNaturalPerson ∨ conventionRegistration ∨ politicalActivityEntry))

/-- Section 2.1. Director general of elections is responsible for administration. -/
def responsibilityForAdministration (a : Applicability) (isDirectorGeneral : Prop) : Prop :=
  a.verified ∧ (isDirectorGeneral)

/-- Section 3. Prior authorization required to solicit or collect contributions or make expenditures. -/
def authorityForFinancialActivity (a : Applicability) (partyAssociationOrCandidate solicitsOrCollectsOrSpends authorizedUnderChapter : Prop) : Prop :=
  a.verified ∧ (partyAssociationOrCandidate ∧ solicitsOrCollectsOrSpends → authorizedUnderChapter)

/-- Section 33. Director general’s authorization required under the division. -/
def authorizationFromDirector (a : Applicability) (partyAssociationOrIndependentCandidate seeksFinancialActivity authorizedByDirectorUnderDivision : Prop) : Prop :=
  a.verified ∧ (partyAssociationOrIndependentCandidate ∧ seeksFinancialActivity → authorizedByDirectorUnderDivision)

/-- Section 34. Shared written-designation case. French expressly applies writing to designation of the official representative, while English expressly mentions writing for the leader’s designation of a substitute. -/
def representativeDesignation (a : Applicability) (applicantInCoveredClass officialRepresentative designatedByApplicablePerson designationWritten : Prop) : Prop :=
  a.verified ∧ (applicantInCoveredClass ∧ officialRepresentative ∧ designatedByApplicablePerson ∧ designationWritten)

/-- Section 35. One official representative and at most one delegate per division with authorized party and written approval. -/
def representativeAndDelegateLimits (a : Applicability) (officialRepresentatives delegatesInDivision : Nat) (authorizedParty leaderApprovalWritten : Prop) : Prop :=
  a.verified ∧ (officialRepresentatives = 1 ∧ delegatesInDivision ≤ 1 ∧ (0 < delegatesInDivision → authorizedParty ∧ leaderApprovalWritten))

/-- Section 35.1. Gazette publication gate for authorizations taking new electoral divisions into account. -/
def newDivisionAuthorization (a : Applicability) (divisionListPublishedUnderR241 authorizationUsesNewDivisions : Prop) : Prop :=
  a.verified ∧ (divisionListPublishedUnderR241 ∧ authorizationUsesNewDivisions)

/-- Section 36. Agent disqualification under section 104 extends to representatives and delegates. -/
def representativeOrDelegateEligible (a : Applicability) (barredAsAgentUnder104 : Prop) : Prop :=
  a.verified ∧ (¬ barredAsAgentUnder104)

/-- Section 37. Resignation notice must be written and sent to both recipients. -/
def submitResignation (a : Applicability) (representativeOrDelegate written sentToAppointingPerson sentToDirector : Prop) : Prop :=
  a.verified ∧ (representativeOrDelegate ∧ written ∧ sentToAppointingPerson ∧ sentToDirector)

/-- Section 38. Prompt replacement and notice to director when representative vacancy arises. -/
def representativeReplacement (a : Applicability) (authorizedEntity noLongerHasRepresentative replacementWithoutDelay directorInformed : Prop) : Prop :=
  a.verified ∧ (authorizedEntity ∧ noLongerHasRepresentative → replacementWithoutDelay ∧ directorInformed)

/-- Section 39. Application route under paragraph d for convention-elected leader, ten associations and commitment to candidates in ten divisions. -/
def newPartyAuthorizationRoute (a : Applicability) (associationDivisions plannedCandidateDivisions : Nat) (writtenLeaderApplication leaderElectedAtConvention : Prop) : Prop :=
  a.verified ∧ (writtenLeaderApplication ∧ leaderElectedAtConvention ∧ 10 ≤ associationDivisions ∧ 10 ≤ plannedCandidateDivisions)

/-- Section 40. Party application identifying details and at most two permanent office addresses. -/
def partyApplicationDetails (a : Applicability) (permanentOfficesListed : Nat) (nameProvided communicationsAndRecordsAddressesProvided officialRepresentativeDetails leaderDetails applicableDelegateDetails : Prop) : Prop :=
  a.verified ∧ (permanentOfficesListed ≤ 2 ∧ nameProvided ∧ communicationsAndRecordsAddressesProvided ∧ officialRepresentativeDetails ∧ leaderDetails ∧ applicableDelegateDetails)

/-- Section 41. Extra proof, disclosure and remittance for paragraph d party concerning funds after April 1, 1978. -/
def paragraphDPartyCompliance (a : Applicability) (proofOfAssociations swornLeaderStatement amountOfFundsDisclosed postApril1978CollectionAccountedFor improperPostApril1978FundsRemitted : Prop) : Prop :=
  a.verified ∧ (proofOfAssociations ∧ swornLeaderStatement ∧ amountOfFundsDisclosed ∧ postApril1978CollectionAccountedFor ∧ improperPostApril1978FundsRemitted)

/-- Section 42. Mandatory refusal for a prohibited or misleading party name. -/
def partyNameRefusal (a : Applicability) (containsIndependentWord likelyMisleadsContributor : Prop) : Prop :=
  a.verified ∧ (containsIndependentWord ∨ likelyMisleadsContributor)

/-- Section 43. Written application by eligible party authority plus specified association details. -/
def associationAuthorization (a : Applicability) (writtenApplication authorizedParty leaderOrWrittenDesignee associationName addresses representativeDetails : Prop) : Prop :=
  a.verified ∧ (writtenApplication ∧ authorizedParty ∧ leaderOrWrittenDesignee ∧ associationName ∧ addresses ∧ representativeDetails)

/-- Section 44. Written independent application with identity, division, records and representative details. -/
def independentAuthorization (a : Applicability) (independentCandidate writtenApplication nameAndAddress divisionIdentified communicationsAndRecordsAddresses representativeDetails : Prop) : Prop :=
  a.verified ∧ (independentCandidate ∧ writtenApplication ∧ nameAndAddress ∧ divisionIdentified ∧ communicationsAndRecordsAddresses ∧ representativeDetails)

end QuebecLaw.HistoricalPoliticalFinancing.Provisions001To049
