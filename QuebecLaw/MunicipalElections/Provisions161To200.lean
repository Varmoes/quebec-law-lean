namespace QuebecLaw.MunicipalElections.Provisions161To200

/-- E-2.2 s. 127. Discretionary notice grounds. -/
def returningOfficerMayNotifyListIssue
    (reasonableGroundsMissingEligible reasonableGroundsListedIneligible reasonableGroundsInaccurate
      : Prop) : Prop :=
  reasonableGroundsMissingEligible ∨ reasonableGroundsListedIneligible ∨ reasonableGroundsInaccurate

/-- E-2.2 s. 128. Self-removal grounds. -/
def selfRemovalApplicationGround
    (shouldNotBeListed doesNotWishToBeListed wrongQualifyingLocation : Prop) : Prop :=
  shouldNotBeListed ∨ doesNotWishToBeListed ∨ wrongQualifyingLocation

/-- E-2.2 s. 129. Third-party application for same-subdivision removal.. -/
def otherElectorRemovalApplicationPermitted
    (applicantEntitledInSubdivision targetListedThereWithoutEntitlement : Prop) : Prop :=
  applicantEntitledInSubdivision ∧ targetListedThereWithoutEntitlement

/-- E-2.2 s. 130. Correction for listed particulars.. -/
def electorCorrectionApplicationPermitted (elector errorInNameAddressOrBirthdate : Prop) : Prop :=
  elector ∧ errorInNameAddressOrBirthdate

/-- E-2.2 s. 131. Family or cohabitant applications excluding third-party removal. -/
def proxyRevisionApplicationPermitted (section129Application spouseRelativeOrCohabitant : Prop) : Prop :=
  ¬ section129Application ∧ spouseRelativeOrCohabitant

/-- E-2.2 s. 132. Application routes. -/
def revisionApplicationChannelPermitted
    (inPersonAtFixedTime meansDeterminedByReturningOfficer : Prop) : Prop :=
  inPersonAtFixedTime ∨ meansDeterminedByReturningOfficer

/-- E-2.2 s. 133. Oath and special documentation for domiciled entry. -/
def revisionApplicationProofComplies
    (underOath domiciledEntryApplication oldDomicileAddress twoRequiredDocuments : Prop) : Prop :=
  underOath ∧ (domiciledEntryApplication → oldDomicileAddress ∧ twoRequiredDocuments)

/-- E-2.2 s. 134. Examination and decision timing. -/
def revisionDecisionPromptnessComplies
    (examinedOnReceipt immediateDecisionPossible decidedImmediately : Prop) : Prop :=
  examinedOnReceipt ∧ (immediateDecisionPossible → decidedImmediately)

/-- E-2.2 s. 134.1. Accessible written route. -/
def accessibleWrittenRevisionApplicationAllowed
    (qualifyingApplicant timelyWrittenApplicationToReturningOfficer requiredDocuments : Prop) : Prop
      :=
  qualifyingApplicant ∧ timelyWrittenApplicationToReturningOfficer ∧ requiredDocuments

/-- E-2.2 s. 135. Board or authorized member inquiry. -/
def voterEntitlementInquiryAuthorized (boardOrAuthorizedMember listedOrSeekingEntry : Prop) : Prop :=
  boardOrAuthorizedMember ∧ listedOrSeekingEntry

/-- E-2.2 s. 136. Own-motion gateways. -/
def electorListOwnMotionChangeAllowed
    (entryOrRemovalDecisionEntailsOtherEntryOrRemoval verifiedOfficerInformationWarrantsChange :
      Prop) : Prop :=
  entryOrRemovalDecisionEntailsOtherEntryOrRemoval ∨ verifiedOfficerInformationWarrantsChange

/-- E-2.2 s. 137. One clear day advance notice and exceptions. -/
def advanceRevisionNoticeRequired
    (proposedRemovalOrRefusal personPresent provedDisqualifiedUnder288OrDeceasedForRemoval
      confirmedIneligibilityToRevisingOfficer : Prop) : Prop :=
  proposedRemovalOrRefusal ∧ ¬ personPresent ∧ ¬ provedDisqualifiedUnder288OrDeceasedForRemoval ∧ ¬
    confirmedIneligibilityToRevisingOfficer

/-- E-2.2 s. 137.1. Grounds for review or revocation of adverse decisions.. -/
def adverseRevisionDecisionReviewGround
    (newFactCouldChangeDecision sufficientReasonPreventedObservations : Prop) : Prop :=
  newFactCouldChangeDecision ∨ sufficientReasonPreventedObservations

/-- E-2.2 s. 137.2. Immediate written notice and judgment exception.. -/
def absentPersonRevisionDecisionNoticeRequired
    (decisionInPersonsAbsence disqualifiedByCivilCode288Judgment : Prop) : Prop :=
  decisionInPersonsAbsence ∧ ¬ disqualifiedByCivilCode288Judgment

/-- E-2.2 s. 138. Decision transmission and officer list update.. -/
def revisionDecisionsProcessed
    (sentUnderReturningOfficerDirectives changesIncorporatedOrAbstractPrepared : Prop) : Prop :=
  sentUnderReturningOfficerDirectives ∧ changesIncorporatedOrAbstractPrepared

/-- E-2.2 s. 139. Prompt free distribution to specified participants. -/
def revisedElectorListDistributionRequired
    (decisionsReceived recipientAuthorizedPartyOrRecognizedTicket : Prop) : Prop :=
  decisionsReceived ∧ recipientAuthorizedPartyOrRecognizedTicket

/-- E-2.2 s. 140. Transmission to chief electoral officer for domiciled persons. -/
def domiciledElectorChangeTransmissionRequired (changeConcernsMunicipalDomiciliary : Prop) : Prop :=
  changeConcernsMunicipalDomiciliary

/-- E-2.2 s. 141. Abstract remains part until incorporation.. -/
def revisionAbstractPartOfList (changesNotYetIncorporated : Prop) : Prop :=
  changesNotYetIncorporated

/-- E-2.2 s. 144. Commencement events and alternative if unrevised. -/
def electorListCommencement
    (revised : Bool) (revisionCompletedOrInterrupted nominationWindowExpired : Prop) : Prop :=
  if revised then revisionCompletedOrInterrupted else nominationWindowExpired

/-- E-2.2 s. 145. List remains effective until replacement.. -/
def currentElectorListContinues (replacementListInForce : Prop) : Prop :=
  ¬ replacementListInForce

/-- E-2.2 s. 146. Ordinary single-office rule and distinct double nomination rule. -/
def ordinaryMunicipalNominationComplies (eligible filedNominationPaper oneOfficeAtATime : Prop) : Prop :=
  eligible ∧ filedNominationPaper ∧ oneOfficeAtATime

/-- E-2.2 s. 147. Authorized party or recognized ticket according to statutory regime.. -/
def candidateGroupingComplies
    (chapterXIIIApplies : Bool) (authorizedParty recognizedTicket : Prop) : Prop :=
  if chapterXIIIApplies then authorizedParty else recognizedTicket

/-- E-2.2 s. 149. Application actor, form, recipient and abstract contents. -/
def ticketRecognitionApplicationSubmitted
    (leaderSentWrittenApplication toReturningOfficer requiredParticularsIncluded : Prop) : Prop :=
  leaderSentWrittenApplication ∧ toReturningOfficer ∧ requiredParticularsIncluded

/-- E-2.2 s. 150. Recognition and name exclusions.. -/
def ticketRecognitionRequired
    (applicationComplies nameIncludesIndependent nameLikelyToMislead : Prop) : Prop :=
  applicationComplies ∧ ¬ nameIncludesIndependent ∧ ¬ nameLikelyToMislead

/-- E-2.2 s. 151. Name exclusions for returning officer approval. -/
def ticketNameChangeApprovalPermitted
    (newNameIncludesIndependent newNameLikelyToMislead : Prop) : Prop :=
  ¬ newNameIncludesIndependent ∧ ¬ newNameLikelyToMislead

/-- E-2.2 s. 152. Withdrawal grounds. -/
def ticketRecognitionWithdrawalRequired
    (changedName changedNameIncludesIndependent changedNameLikelyToMislead
      changedDuringElectionPeriod : Prop) : Prop :=
  changedName ∧ (changedNameIncludesIndependent ∨ changedNameLikelyToMislead ∨ changedDuringElectionPeriod)

/-- E-2.2 s. 153. Inclusive 44-to-30-day filing window. -/
def nominationFiledInStatutoryWindow (daysBeforePoll : Nat) (authorizedOfficeOpen : Prop) : Prop :=
  30 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 44 ∧ authorizedOfficeOpen

/-- E-2.2 s. 154. Core particulars. -/
def nominationPaperCoreContents (name dateOfBirth address office swornEligibility : Prop) : Prop :=
  name ∧ dateOfBirth ∧ address ∧ office ∧ swornEligibility

/-- E-2.2 s. 155. Common name and good faith.. -/
def commonCandidateNamePermitted
    (commonlyKnownName alwaysUsedInPoliticalProfessionalOrSocialLife goodFaith : Prop) : Prop :=
  commonlyKnownName ∧ alwaysUsedInPoliticalProfessionalOrSocialLife ∧ goodFaith

/-- E-2.2 s. 156. Address for qualifying domicile or residence. -/
def candidateAddressComplies
    (identifiesQualifyingDomicileOrResidence includesApplicableStreetAndApartmentNumber : Prop) :
      Prop :=
  identifiesQualifyingDomicileOrResidence ∧ includesApplicableStreetAndApartmentNumber

/-- E-2.2 s. 157. Councillor designation options.. -/
def councillorNominationDesignationComplies (electoralDistrict ward seatNumber : Prop) : Prop :=
  electoralDistrict ∨ ward ∨ seatNumber

/-- E-2.2 s. 158. Party or ticket identification and co-candidate status where applicable.. -/
def partyOrTicketNominationContents
    (identifiesPartyOrTicket isCoCandidate disclosesCoCandidacy : Prop) : Prop :=
  identifiesPartyOrTicket ∧ (isCoCandidate → disclosesCoCandidacy)

/-- E-2.2 s. 159. Candidate signature.. -/
def nominationPaperSigned (candidateSigned : Prop) : Prop :=
  candidateSigned

/-- E-2.2 s. 160. Number of required supporting signatures by office and population. -/
def supportingSignatureMinimum (mayorOrBoroughMayor : Bool) (population : Nat) : Nat :=
  if population < 5000 then 5
  else if population < 20000 then 10
  else if !mayorOrBoroughMayor then 25
  else if population < 50000 then 50
  else if population < 100000 then 100
  else 200

/-- E-2.2 s. 160. Required elector signature counts by office and population. -/
def nominationSignatureThresholdMet
    (mayorOrBoroughMayor : Bool) (population validSupportingSignatures : Nat) : Prop :=
  supportingSignatureMinimum mayorOrBoroughMayor population ≤ validSupportingSignatures

/-- E-2.2 s. 161. Authorized collectors only.. -/
def nominationSignaturesCollectorAuthorized
    (intendedCandidate designatedOnNominationPaper : Prop) : Prop :=
  intendedCandidate ∨ designatedOnNominationPaper

/-- E-2.2 s. 162. Proof and signed attestation. -/
def nominationIdentityAndCertificationComply
    (authorizedIdentityDocument nameAndBirthdate collectorSigned
      attestsKnowledgePresenceAndElectorStatus : Prop) : Prop :=
  authorizedIdentityDocument ∧ nameAndBirthdate ∧ collectorSigned ∧ attestsKnowledgePresenceAndElectorStatus

/-- E-2.2 s. 146. Double nomination exception under a municipal by-law. -/
def doubleMunicipalNominationPermitted
    (population : Nat)
    (bylawInForce44DaysBeforePoll eligibleAuthorizedPartyMayorCandidate
      councillorCandidacyWithPartyCoCandidate : Prop) : Prop :=
  100000 ≤ population ∧ bylawInForce44DaysBeforePoll ∧ eligibleAuthorizedPartyMayorCandidate ∧
    councillorCandidacyWithPartyCoCandidate

end QuebecLaw.MunicipalElections.Provisions161To200
