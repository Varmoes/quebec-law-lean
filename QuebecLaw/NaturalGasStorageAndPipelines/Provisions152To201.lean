namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201

/-- S-34.1, s. 145. -/
def storageTitleNoncomplianceSuspensionOrRevocation (verifiedApplicableVersion : Prop)
    (coveredTitle applicableConditionObligationOrRestrictionBreached : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTitle ∧ applicableConditionObligationOrRestrictionBreached)

/-- S-34.1, s. 146. -/
def revokedTitleDocumentDeliveryDuty (verifiedApplicableVersion : Prop)
    (titleRevoked sentAllRequiredDocuments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (titleRevoked → sentAllRequiredDocuments)

/-- S-34.1, s. 147. -/
def preDecisionNoticeAndObservationsDuty (verifiedApplicableVersion : Prop)
    (ministerToSuspendOrRevoke sentWrittenAdministrativeJusticeNotice : Prop) (daysAllowedForObservations : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ministerToSuspendOrRevoke → sentWrittenAdministrativeJusticeNotice ∧ 15 ≤ daysAllowedForObservations)

/-- S-34.1, s. 148. -/
def storageTitleSuspensionEffectiveDate (verifiedApplicableVersion : Prop)
    (enforceabilityDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (effectiveDate = enforceabilityDate)

/-- S-34.1, s. 149. -/
def pipelineRightsRegisterLocation (verifiedApplicableVersion : Prop)
    (registerAtMinistryOfEconomyInnovationAndEnergy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registerAtMinistryOfEconomyInnovationAndEnergy)

/-- S-34.1, s. 150. -/
def registrarCertificateDuty (verifiedApplicableVersion : Prop)
    (interestedPerson requestsCertificateOfAnEntry registrarIssuesCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestedPerson ∧ requestsCertificateOfAnEntry → registrarIssuesCertificate)

/-- S-34.1, s. 151. -/
def transferOrActEnforceabilityAgainstState (verifiedApplicableVersion : Prop)
    (coveredTransferOrAct enforceableAgainstState registered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTransferOrAct ∧ enforceableAgainstState → registered)

/-- S-34.1, s. 152. -/
def publicRegisterFeeSubjects (verifiedApplicableVersion : Prop)
    (searchConsultRegistrationCopiesExtractsOrCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (searchConsultRegistrationCopiesExtractsOrCertificate)

/-- S-34.1, s. 153. -/
def statutoryInspectionEntryGate (verifiedApplicableVersion : Prop)
    (ministerAuthorizedInspector reasonableTime inspectionPurposeUnderActOrRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorizedInspector ∧ reasonableTime ∧ inspectionPurposeUnderActOrRegulations)

/-- S-34.1, s. 154. -/
def statutoryInspectorRequestGate (verifiedApplicableVersion : Prop)
    (requestRelatesToActOrRegulations byRegisteredMailOrPersonalService specifiesReasonableTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestRelatesToActOrRegulations ∧ byRegisteredMailOrPersonalService ∧ specifiesReasonableTime)

/-- S-34.1, s. 155. -/
def wellSuspensionGrounds (verifiedApplicableVersion : Prop)
    (reasonableGroundsActOrRegulationsContravened : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableGroundsActOrRegulationsContravened)

/-- S-34.1, s. 156. -/
def applicationInvestigationPower (verifiedApplicableVersion : Prop)
    (ministerOrMinisterDesignatedInvestigator matterRelatesToActOrRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerOrMinisterDesignatedInvestigator ∧ matterRelatesToActOrRegulations)

/-- S-34.1, s. 157. -/
def investigatorSimultaneousReportDuty (verifiedApplicableVersion : Prop)
    (investigationToInformDecisionAffectingTitleHolderRights sendsMinisterReport sendsHolderCopyAtSameTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (investigationToInformDecisionAffectingTitleHolderRights → sendsMinisterReport ∧ sendsHolderCopyAtSameTime)

/-- S-34.1, s. 158. -/
def inspectorOrInvestigatorCredentialDuty (verifiedApplicableVersion : Prop)
    (inspectorOrInvestigatorAsked producesIdentification showsMinisterSignedAuthorityCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectorOrInvestigatorAsked → producesIdentification ∧ showsMinisterSignedAuthorityCertificate)

/-- S-34.1, s. 159. -/
def inspectorOrInvestigatorGoodFaithProtection (verifiedApplicableVersion : Prop)
    (coveredInspectorOrInvestigator actsInOfficialFunctions actsInGoodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredInspectorOrInvestigator ∧ actsInOfficialFunctions ∧ actsInGoodFaith)

/-- S-34.1, s. 160. -/
def listedDecisionFormDuty (verifiedApplicableVersion : Prop)
    (coveredDecision inWriting includesReasons sentToInterestedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDecision → inWriting ∧ includesReasons ∧ sentToInterestedPerson)

/-- S-34.1, s. 161. -/
def caseRecordAccessDuty (verifiedApplicableVersion : Prop)
    (interestedApplicant caseOfSection160Decision sentCopyBeforeDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestedApplicant ∧ caseOfSection160Decision → sentCopyBeforeDecision)

/-- S-34.1, s. 162. -/
def advanceNoticeToRegisteredCreditors (verifiedApplicableVersion : Prop)
    (intendsNonrenewalOrRevocationOfSection15Right registeredCreditor sentThirtyDayNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (intendsNonrenewalOrRevocationOfSection15Right ∧ registeredCreditor → sentThirtyDayNotice)

/-- S-34.1, s. 163. -/
def titleTermSuspendedPendingEnforceability (verifiedApplicableVersion : Prop)
    (coveredNonrenewalSuspensionOrRevocation decisionEnforceable termSuspended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredNonrenewalSuspensionOrRevocation ∧ ¬ decisionEnforceable → termSuspended)

/-- S-34.1, s. 164. -/
def ordinaryMinisterialReviewRequestGate (verifiedApplicableVersion : Prop)
    (interestedPerson receivedCoveredDecision writtenRequestToMinister includesReasonsAndAllRelevantFacts : Prop) (daysAfterReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (interestedPerson ∧ receivedCoveredDecision ∧ writtenRequestToMinister ∧ includesReasonsAndAllRelevantFacts ∧ daysAfterReceipt ≤ 30)

/-- S-34.1, s. 165. -/
def lateMinisterialReviewGate (verifiedApplicableVersion : Prop)
    (interestedPerson unableToActSoonerForSeriousValidReasons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestedPerson ∧ unableToActSoonerForSeriousValidReasons)

/-- S-34.1, s. 166. -/
def reviewDecisionCommunicationDuty (verifiedApplicableVersion : Prop)
    (reviewDecision writtenCommunicatedReasoned informedOfCourtOfQuebecContestationRight : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reviewDecision → writtenCommunicatedReasoned ∧ informedOfCourtOfQuebecContestationRight)

/-- S-34.1, s. 167. -/
def courtContestationStanding (verifiedApplicableVersion : Prop)
    (partyToSection166Decision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyToSection166Decision)

/-- S-34.1, s. 168. -/
def courtContestationDefaultStay (verifiedApplicableVersion : Prop)
    (contestationFiled courtDecidesOtherwise executionSuspended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contestationFiled ∧ ¬ courtDecidesOtherwise → executionSuspended)

/-- S-34.1, s. 169. -/
def courtContestationApplicationDuty (verifiedApplicableVersion : Prop)
    (contestation madeByApplicationServedOnMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contestation → madeByApplicationServedOnMinister)

/-- S-34.1, s. 170. -/
def courtApplicationFilingGate (verifiedApplicableVersion : Prop)
    (filedInCourtOfQuebec relevantJudicialDistrict : Prop) (daysAfterDecisionReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedInCourtOfQuebec ∧ relevantJudicialDistrict ∧ daysAfterDecisionReceipt ≤ 30)

/-- S-34.1, s. 171. -/
def ministerSendsContestedRecordDuty (verifiedApplicableVersion : Prop)
    (applicationServed recordTransmittedToCourtOfQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationServed → recordTransmittedToCourtOfQuebec)

/-- S-34.1, s. 172. -/
def preferentialCourtReviewDuty (verifiedApplicableVersion : Prop)
    (coveredContestation heardAndDecidedByPreference decisionBasedOnRecordAndOtherPartyEvidence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredContestation → heardAndDecidedByPreference ∧ decisionBasedOnRecordAndOtherPartyEvidence)

/-- S-34.1, s. 173. -/
def courtRegulationPowerGate (verifiedApplicableVersion : Prop)
    (deemedNecessaryForChapter adoptedUnderCCPArticles63To65 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedNecessaryForChapter ∧ adoptedUnderCCPArticles63To65)

/-- S-34.1, s. 174. -/
def designatedCourtJudgeJurisdiction (verifiedApplicableVersion : Prop)
    (courtOfQuebecJudge designatedByChiefJudge : Prop) : Prop :=
  verifiedApplicableVersion ∧ (courtOfQuebecJudge ∧ designatedByChiefJudge)

/-- S-34.1, s. 175. -/
def courtOfAppealLeaveGate (verifiedApplicableVersion : Prop)
    (courtOfQuebecDecision leaveGrantedByCourtOfAppealJudge : Prop) : Prop :=
  verifiedApplicableVersion ∧ (courtOfQuebecDecision ∧ leaveGrantedByCourtOfAppealJudge)

/-- S-34.1, s. 176. -/
def stateHeldRightReferralDuty (verifiedApplicableVersion : Prop)
    (disputesSection15RightHeldByState ministerRefersToCourtOfQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disputesSection15RightHeldByState → ministerRefersToCourtOfQuebec)

/-- S-34.1, s. 177. -/
def administrativePenaltyPowerGate (verifiedApplicableVersion : Prop)
    (ministerDesignatedDecisionMaker noncomplianceInCoveredCase statutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDesignatedDecisionMaker ∧ noncomplianceInCoveredCase ∧ statutoryConditionsMet)

/-- S-34.1, s. 178. -/
def alreadyServedOffenceStatementNotificationBar (verifiedApplicableVersion : Prop)
    (offenceStatementAlreadyServed sameProvision sameDay sameFacts penaltyDecisionNotified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (offenceStatementAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts → ¬ penaltyDecisionNotified)

/-- S-34.1, s. 179. -/
def noncomplianceNoticeContentsDuty (verifiedApplicableVersion : Prop)
    (noncomplianceNotice warnsOfMonetaryPenaltyAndPenalProceedings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noncomplianceNotice → warnsOfMonetaryPenaltyAndPenalProceedings)

/-- S-34.1, s. 180. -/
def duplicateMonetaryPenaltyBar (verifiedApplicableVersion : Prop)
    (samePerson sameProvision sameDay sameFacts : Prop) (penaltyCount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (samePerson ∧ sameProvision ∧ sameDay ∧ sameFacts → penaltyCount ≤ 1)

/-- S-34.1, s. 181. -/
def administrativePenaltyReviewRequest (verifiedApplicableVersion : Prop)
    (madeInWriting : Prop) (daysAfterNoticeOfClaim : Nat) : Prop :=
  verifiedApplicableVersion ∧ (madeInWriting ∧ daysAfterNoticeOfClaim ≤ 30)

/-- S-34.1, s. 182. -/
def penaltyReviewerIndependence (verifiedApplicableVersion : Prop)
    (designatedReviewer differentAdministrativeAuthorityFromOriginalDecisionMaker : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedReviewer → differentAdministrativeAuthorityFromOriginalDecisionMaker)

/-- S-34.1, s. 183. -/
def penaltyReviewParticipationDuty (verifiedApplicableVersion : Prop)
    (reviewDecision opportunityToProvideObservationsAndDocuments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reviewDecision → opportunityToProvideObservationsAndDocuments)

/-- S-34.1, s. 184. -/
def latePenaltyReviewInterestPause (verifiedApplicableVersion : Prop)
    (noDecisionWithinThirtyDaysFromApplicableStart pendingReviewDecision interestAccrualCeases : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noDecisionWithinThirtyDaysFromApplicableStart ∧ pendingReviewDecision → interestAccrualCeases)

/-- S-34.1, s. 185. -/
def administrativePenaltyPrescription (verifiedApplicableVersion : Prop)
    (falseRepresentationsToMinister withinTwoYearsOfBreach withinTwoYearsOfDiscoveryInspectionOrInquiryStart : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((falseRepresentationsToMinister → withinTwoYearsOfDiscoveryInspectionOrInquiryStart) ∧ (¬ falseRepresentationsToMinister → withinTwoYearsOfBreach))

/-- S-34.1, s. 186. -/
def continuingPenaltyBreachDailyCount (verifiedApplicableVersion : Prop)
    (continuingApplicableBreach : Prop) (days breachCount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (continuingApplicableBreach ∧ 1 < days → breachCount = days)

/-- S-34.1, s. 187. -/
def section187MonetaryPenalty (verifiedApplicableVersion : Prop)
    (section187Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section187Breach ∧ dollars = (if naturalPerson then 250 else 1000))

/-- S-34.1, s. 188. -/
def section188MonetaryPenalty (verifiedApplicableVersion : Prop)
    (section188Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section188Breach ∧ dollars = (if naturalPerson then 500 else 2500))

/-- S-34.1, s. 189. -/
def section189MonetaryPenalty (verifiedApplicableVersion : Prop)
    (section189Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section189Breach ∧ dollars = (if naturalPerson then 1000 else 5000))

/-- S-34.1, s. 190. -/
def section190MonetaryPenalty (verifiedApplicableVersion : Prop)
    (section190Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section190Breach ∧ dollars = (if naturalPerson then 2000 else 10000))

/-- S-34.1, s. 191. -/
def regulationPenaltyCeiling (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dollars ≤ (if naturalPerson then 2000 else 10000))

/-- S-34.1, s. 192. -/
def ordinaryClaimInterestStart (verifiedApplicableVersion : Prop)
    (otherRuleProvided : Prop) (daysAfterNotificationAtAccrualStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ otherRuleProvided ∧ daysAfterNotificationAtAccrualStart = 31)

/-- S-34.1, s. 193. -/
def confirmedPenaltyTribunalContestation (verifiedApplicableVersion : Prop)
    (personConcerned reviewDecisionConfirmsPenalty : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedApplicableVersion ∧ (personConcerned ∧ reviewDecisionConfirmsPenalty ∧ daysAfterNotification ≤ 30)

/-- S-34.1, s. 194. -/
def corporateDefaultSolidaryLiabilityGate (verifiedApplicableVersion : Prop)
    (legalPersonDefaulted coveredDirectorOrOfficer establishesDueCareAndDiligence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (legalPersonDefaulted ∧ coveredDirectorOrOfficer ∧ ¬ establishesDueCareAndDiligence)

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201
