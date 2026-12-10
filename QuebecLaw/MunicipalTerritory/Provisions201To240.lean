namespace QuebecLaw.MunicipalTerritory.Provisions201To240

/-- O-9, s. 155. Written appointment and time notice to both municipalities. -/
def conciliatorDesignationNoticeComplies (writtenToBothMunicipalities namesConciliator statesTimeForAgreement : Prop) : Prop :=
  writtenToBothMunicipalities ∧ namesConciliator ∧ statesTimeForAgreement

/-- O-9, s. 156. Three statutory requester classes. -/
def annexationNegotiationExtensionMayBeRequested (annexingMunicipality affectedMunicipality conciliator : Prop) : Prop :=
  annexingMunicipality ∨ affectedMunicipality ∨ conciliator

/-- O-9, s. 157. Agreement or report transmission. -/
def annexationConciliatorTransmissionComplies (agreementReached copySentToMinister noAgreementByDeadline reportSentToMinister : Prop) : Prop :=
  (agreementReached → copySentToMinister) ∧ (noAgreementByDeadline → reportSentToMinister)

/-- O-9, s. 158. Adapted §§143–153 apply to Ministerial agreement amendment proposal. -/
def annexationAmendmentProcedureApplies (ministerProposedAgreementAmendment : Prop) : Prop :=
  ministerProposedAgreementAmendment

/-- O-9, s. 159. Prior two-council and conditional voter approvals for amendments. -/
def annexationAgreementAmendmentApprovalGate (annexingCouncilApproves affectedCouncilApproves voterApprovalApplies qualifiedVotersApprove : Prop) : Prop :=
  annexingCouncilApproves ∧ affectedCouncilApproves ∧ (voterApprovalApplies → qualifiedVotersApprove)

/-- O-9, s. 160. Agreement prevails over conflicting bylaw. -/
def annexationAgreementPrevails (bindingAnnexationAgreement bylawProvisionInconsistent : Prop) : Prop :=
  bindingAnnexationAgreement ∧ bylawProvisionInconsistent

/-- O-9, s. 160.1. Written refusal notice after first copy under §§131 and 139. -/
def annexationRefusalNoticeAvailable (firstPrescribedCopyReceived : Prop) : Prop :=
  firstPrescribedCopyReceived

/-- O-9, s. 161. Council approval and conditional affected council approval before amendment. -/
def annexationBylawAmendmentApprovalGate (annexingCouncilApproves affectedCouncilApprovalApplies affectedCouncilApproves : Prop) : Prop :=
  annexingCouncilApproves ∧ (affectedCouncilApprovalApplies → affectedCouncilApproves)

/-- O-9, s. 162. Gazette notice with bylaw and conditional agreement disposition. -/
def annexationApprovalGazetteNoticeComplies (publishedInGazette statesBylawApproval agreementApplies statesAgreementDisposition : Prop) : Prop :=
  publishedInGazette ∧ statesBylawApproval ∧ (agreementApplies → statesAgreementDisposition)

/-- O-9, s. 163. Ministerial approval of §130 plan before publication. -/
def annexationPlanPriorApprovalGate (planApprovedByNaturalResourcesMinister beforeGazetteNotice : Prop) : Prop :=
  planApprovedByNaturalResourcesMinister ∧ beforeGazetteNotice

/-- O-9, s. 164. Gazette date or later stated commencement. -/
def annexationBylawCommencementDay (publicationDay : Nat) (laterIndicatedDay : Option Nat) : Nat :=
  max publicationDay (laterIndicatedDay.getD publicationDay)

/-- O-9, s. 165. Prompt clerk public notice following Gazette publication. -/
def localAnnexationNoticeRequired (gazetteNoticePublished : Prop) : Prop :=
  gazetteNoticePublished

/-- O-9, s. 166. Succession to rights, obligations and proceedings. -/
def successionOnTotalAnnexationApplies (totalAnnexation : Prop) : Prop :=
  totalAnnexation

/-- O-9, s. 168. Continuation and exception for loan bylaw in partial annexation. -/
def annexedAreaActRemainsInForce (priorActApplicable noCessationOrReplacement partialAnnexationLoanBylaw : Prop) : Prop :=
  priorActApplicable ∧ noCessationOrReplacement ∧ ¬ partialAnnexationLoanBylaw

/-- O-9, s. 169. Continuing effects and deemed adoption by successor when expedient. -/
def annexedAreaCompletedActRetainsEffects (priorActForAnnexedArea remainsExpedient : Prop) : Prop :=
  priorActForAnnexedArea ∧ remainsExpedient

/-- O-9, s. 169.1. Adapted §§210.83–210.84 apply. -/
def annexationRegionalDetachmentAdaptationApplies (annexationDetachesLocalMunicipalityFromRcm : Prop) : Prop :=
  annexationDetachesLocalMunicipalityFromRcm

/-- O-9, s. 170. Prior tax sale, repurchase or redemption continues with initiator. -/
def taxSaleRelatedProceedingContinuesWithInitiator (taxSaleRepurchaseOrRedemption commencedBeforeAnnexationBylawInForce : Prop) : Prop :=
  taxSaleRepurchaseOrRedemption ∧ commencedBeforeAnnexationBylawInForce

/-- O-9, s. 171. Exact adjustment relation for integer amounts with positive divisor. -/
def assessmentRollAdjustmentEquation (oldValue oldMedian newMedian adjustedValue : Nat) : Prop :=
  0 < oldMedian ∧ adjustedValue * oldMedian = oldValue * newMedian

/-- O-9, s. 172. Exception to using adjusted values where a rate was fixed but not yet in force at annexation. -/
def priorTaxRateBlocksAdjustedValues (rateFixed rateAlreadyInForce : Prop) : Prop :=
  rateFixed ∧ ¬ rateAlreadyInForce

/-- O-9, s. 173. Existing and adjusted annexed rolls together form operative roll. -/
def annexingMunicipalityRollCompositionComplies (existingRollIncluded adjustedAnnexedRollsIncluded : Prop) : Prop :=
  existingRollIncluded ∧ adjustedAnnexedRollsIncluded

/-- O-9, s. 173.1. Employee transfer guarantees. -/
def totalAnnexationEmployeeTransferComplies (totalAnnexation preservedSalary seniorityAndBenefitsRetained : Prop) : Prop :=
  totalAnnexation → preservedSalary ∧ seniorityAndBenefitsRetained

/-- O-9, s. 174. Classified regional county reassignment trigger. -/
def annexedAreaChangesRcmAffiliation (formerlySplitBetweenRcms areaAnnexed : Prop) : Prop :=
  formerlySplitBetweenRcms ∧ areaAnnexed

/-- O-9, s. 175. Credit of qualifying pre-annexation residence or related period. -/
def preAnnexationEligibilityPeriodCredited (qualifyingPreAnnexationPeriod qualifyingElectorCandidateOrVoter : Prop) : Prop :=
  qualifyingPreAnnexationPeriod ∧ qualifyingElectorCandidateOrVoter

/-- O-9, s. 175.1. Ten-year assistance floor equals sum of counterfactual grants or entitlements. -/
def totalAnnexationAssistanceFloorComplies (coveredTotalAnnexation withinFirstTenYears : Prop) (paid : Nat) (counterfactualAmounts : List Nat) : Prop :=
  coveredTotalAnnexation ∧ withinFirstTenYears → counterfactualAmounts.sum ≤ paid

/-- O-9, s. 176. Ordinary rules subject to agreement and bylaw conditions. -/
def defaultAnnexationDivisionApplicable (agreementOrBylawDisplacesRule : Prop) : Prop :=
  ¬ agreementOrBylawDisplacesRule

/-- O-9, s. 176.1. Scope of statutory labour transition purpose. -/
def postAmalgamationLabourChapterPurposeApplies (labourCodeIssueArisingFromAmalgamation : Prop) : Prop :=
  labourCodeIssueArisingFromAmalgamation

/-- O-9, s. 176.2. Separate firefighter bargaining unit. -/
def bargainingAgreementFirefighterUnitComplies (includesFirefighters exclusivelyFirefighters : Prop) : Prop :=
  includesFirefighters → exclusivelyFirefighters

/-- O-9, s. 176.3. Association designation by agreement for covered unit. -/
def agreedBargainingRepresentativeAvailable (coveredAssociationsAgree groupCoveredByDescribedUnit : Prop) : Prop :=
  coveredAssociationsAgree ∧ groupCoveredByDescribedUnit

/-- O-9, s. 176.4. Written agreement and prompt Tribunal transmission. -/
def labourTransitionAgreementFormalitiesComply (evidencedInWriting sentPromptlyToTribunal : Prop) : Prop :=
  evidencedInWriting ∧ sentPromptlyToTribunal

/-- O-9, s. 176.5. Secret ballot threshold of at least 40% unrepresented employees. -/
def certificationRepresentativenessVoteRequired (unrepresentedEmployees totalUnitEmployees : Nat) : Prop :=
  0 < totalUnitEmployees ∧ 2 * totalUnitEmployees ≤ 5 * unrepresentedEmployees

/-- O-9, s. 176.6. Tribunal route after 45-day window without agreement. -/
def municipalityMaySeekBargainingUnitDescription (negotiationWindowExpired noAgreementWithinWindow : Prop) : Prop :=
  negotiationWindowExpired ∧ noAgreementWithinWindow

/-- O-9, s. 176.7. 30-day certification application period. -/
def associationCertificationFilingTimely (eligibleAssociation : Prop) (daysAfterDescriptionWindow : Nat) : Prop :=
  eligibleAssociation ∧ daysAfterDescriptionWindow ≤ 30

/-- O-9, s. 176.8. Tribunal discretion to designate a person for agreement efforts. -/
def tribunalMayDesignateLabourConciliator (tribunalConsidersAppropriate : Prop) : Prop :=
  tribunalConsidersAppropriate

/-- O-9, s. 176.9. 180-day decision period after order commencement. -/
def labourTransitionTribunalDecisionTimely (daysAfterOrderCommencement : Nat) : Prop :=
  daysAfterOrderCommencement ≤ 180

/-- O-9, s. 176.10. Selected termination branch. -/
def priorLabourProceedingTerminatesOnAmalgamation (orderInForce coveredPredecessorCertificationArbitrationOrNegotiation : Prop) : Prop :=
  orderInForce ∧ coveredPredecessorCertificationArbitrationOrNegotiation

/-- O-9, s. 176.11. Tribunal priority for covered §46 motion. -/
def labourTransitionDifficultyHasPriority (interestedPartyApplied coveredDifficultyFromDifferingEmploymentConditions : Prop) : Prop :=
  interestedPartyApplied ∧ coveredDifficultyFromDifferingEmploymentConditions

/-- O-9, s. 176.12. Statutory strike suspension interval. -/
def strikeSuspensionAppliesDuringTransition (atOrAfterOrderCommencement beforeStatutoryNinetiethDayAfterFirstAnniversary : Prop) : Prop :=
  atOrAfterOrderCommencement ∧ beforeStatutoryNinetiethDayAfterFirstAnniversary

/-- O-9, s. 176.13. Earlier of original expiry and order’s first anniversary. -/
def predecessorCollectiveAgreementExpiryDay (ordinaryExpiry firstOrderAnniversary : Nat) : Nat :=
  min ordinaryExpiry firstOrderAnniversary

/-- O-9, s. 176.14. Default first-anniversary threshold with agreement exception. -/
def postAmalgamationNegotiationNoticeGate (firstOrderAnniversaryReached earlierWrittenNegotiationAgreement : Prop) : Prop :=
  firstOrderAnniversaryReached ∨ earlierWrittenNegotiationAgreement

end QuebecLaw.MunicipalTerritory.Provisions201To240
