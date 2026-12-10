namespace QuebecLaw.MunicipalTerritory.Provisions161To200


/-- Section 126. Metropolitan communities and Kativik deemed regional county municipalities, with their secretaries as clerk-treasurers. -/
def annexationDeemedRegionalCountyMunicipality
    (metropolitanCommunity kativikRegionalGovernment : Prop) : Prop :=
  metropolitanCommunity ∨ kativikRegionalGovernment

/-- Section 128. Absolute majority of all council members and contiguous area, excluding annexation into Kativik. -/
def annexationBylawAdoptionAllowed
    (localMunicipalCouncil contiguousMunicipalityOrUnorganizedTerritory wholeOrPart wouldPlaceTerritoryInKativik : Prop) (yesVotes totalMembers : Nat) : Prop :=
  localMunicipalCouncil ∧ contiguousMunicipalityOrUnorganizedTerritory ∧ wholeOrPart ∧ ¬ wouldPlaceTerritoryInKativik ∧ yesVotes ≤ totalMembers ∧ totalMembers < 2 * yesVotes

/-- Section 129. Land surveyor description and conditional election districts or wards, plus election window helper. -/
def annexationBylawContentsCompliant
    (landSurveyorDescription districtOrWardDesignationApplies containsRequiredDistrictOrWardPlan : Prop) : Prop :=
  landSurveyorDescription ∧ (districtOrWardDesignationApplies → containsRequiredDistrictOrWardPlan)

/-- Section 130. Certified copies to affected municipality and territorial regional body, with survey plan. -/
def annexationCertifiedCopyCompliant
    (sentToAffectedMunicipality sentToRegionalCountyMunicipality certifiedBylawCopy duplicateSurveyPlanAttached : Prop) : Prop :=
  sentToAffectedMunicipality ∧ sentToRegionalCountyMunicipality ∧ certifiedBylawCopy ∧ duplicateSurveyPlanAttached

/-- Section 131. Affected council's opinion within 30 days, with distinct disapproval and default notices. -/
def affectedCouncilOpinionCompliant
    (sentCertifiedResolutionToAnnexingMunicipality : Prop) (daysAfterBylawReceipt : Nat) : Prop :=
  sentCertifiedResolutionToAnnexingMunicipality ∧ daysAfterBylawReceipt ≤ 30

/-- Section 132. Affected clerk estimates population and sends certified copy promptly. -/
def populationEstimatePreparedAndSent
    (writtenEstimateOfAreaPopulation certifiedCopySentPromptlyToAnnexingClerk : Prop) : Prop :=
  writtenEstimateOfAreaPopulation ∧ certifiedCopySentPromptlyToAnnexingClerk

/-- Section 133. Approved by-law still submitted to affected voters with registration, waiver or result documentation. -/
def annexationAfterAffectedApprovalCompliant
    (affectedCouncilApproved submittedToAffectedQualifiedVoters e22ApprovalProcessCompliant registrationResultsOrWaiverSentPromptly pollHeld finalResultsSentPromptly : Prop) : Prop :=
  affectedCouncilApproved → submittedToAffectedQualifiedVoters ∧ e22ApprovalProcessCompliant ∧ registrationResultsOrWaiverSentPromptly ∧ (pollHeld → finalResultsSentPromptly)

/-- Section 134. Disapproval or no vote still triggers submission and gives annexing clerk referendum duties. -/
def annexationAfterDisapprovalCompliant
    (affectedCouncilDisapprovesOrFailsToVote submittedToAffectedQualifiedVoters annexingClerkPerformsElectionDuties : Prop) : Prop :=
  affectedCouncilDisapprovesOrFailsToVote → submittedToAffectedQualifiedVoters ∧ annexingClerkPerformsElectionDuties

/-- Section 135. Exclusive annexing council authority and deadline to set poll date, plus tie and cost rules. -/
def annexationPollOrderingGate
    (annexingCouncil pollOrdered dateFixedByFirstSittingAfterCertificate : Prop) : Prop :=
  annexingCouncil ∧ (pollOrdered → dateFixedByFirstSittingAfterCertificate)

/-- Section 137. Process applies municipality by municipality to qualified voters of each affected part. -/
def affectedVoterForMultiMunicipalityProcess
    (qualifiedVoterOfRelevantAnnexedPart locatedInMunicipalityUnderReview : Prop) : Prop :=
  qualifiedVoterOfRelevantAnnexedPart ∧ locatedInMunicipalityUnderReview

/-- Section 138. Regional body's failure to transmit opinion within 60 days implies approval. -/
def regionalApprovalPresumed
    (sixtyDayPeriodExpired opinionTransmittedWithinSixtyDays : Prop) : Prop :=
  sixtyDayPeriodExpired ∧ ¬ opinionTransmittedWithinSixtyDays

/-- Section 139. Annexing clerk sends certified by-law and requested material to Minister. -/
def annexingClerkTransmissionCompliant
    (certifiedBylawCopySent suppliedDocumentsRequiredByMinister suppliedInformationRequiredByMinister : Prop) : Prop :=
  certifiedBylawCopySent ∧ suppliedDocumentsRequiredByMinister ∧ suppliedInformationRequiredByMinister

/-- Section 140. Commission must hold public hearing on ministerial request. -/
def annexationPublicHearingDue
    (ministerRequestedCommissionHearing : Prop) : Prop :=
  ministerRequestedCommissionHearing

/-- Section 141. Report promptly to Minister, then certified copies to both municipalities. -/
def annexationHearingReportCompliant
    (commissionSentAfterHearingAsSoonAsPossible ministerSentCertifiedCopiesToBothMunicipalities : Prop) : Prop :=
  commissionSentAfterHearingAsSoonAsPossible ∧ ministerSentCertifiedCopiesToBothMunicipalities

/-- Section 142. Optional consultation by referendum, local voter class, minister's timing and annexing municipality pays. -/
def annexationConsultationCompliant
    (ministerOrderedPoll qualifiedVotersOfAffectedPart compliedWithE22 ministerDate finalResultsSentPromptly annexingMunicipalityPays : Prop) : Prop :=
  ministerOrderedPoll → qualifiedVotersOfAffectedPart ∧ compliedWithE22 ∧ ministerDate ∧ finalResultsSentPromptly ∧ annexingMunicipalityPays

/-- Section 143. Written proposal to annexing municipality where Minister considers change necessary. -/
def ministerAnnexationAmendmentNoticeCompliant
    (ministerConsidersAmendmentNecessary sentWrittenProposalToAnnexingMunicipality : Prop) : Prop :=
  ministerConsidersAmendmentNecessary → sentWrittenProposalToAnnexingMunicipality

/-- Section 144. Written decision and certified resolution within 30 days or valid extension. -/
def annexingAmendmentDecisionCompliant
    (decisionSentInWriting certifiedResolutionSent validExtensionDeadlineMet : Prop) (daysAfterNoticeReceipt : Nat) : Prop :=
  decisionSentInWriting ∧ certifiedResolutionSent ∧ (daysAfterNoticeReceipt ≤ 30 ∨ validExtensionDeadlineMet)

/-- Section 145. Sections 146–153 depend on approval and timeliness of received resolution. -/
def annexationAmendmentProcedureContinues
    (annexingMunicipalityApproved ministerReceivedResolutionWithinDeadline : Prop) : Prop :=
  annexingMunicipalityApproved ∧ ministerReceivedResolutionWithinDeadline

/-- Section 146. Affected municipality may comment within 30 days, after prompt transmission when required. -/
def affectedMunicipalityAmendmentOpinionTimely
    (writtenOpinionToMinister : Prop) (daysAfterNoticeAndResolution : Nat) : Prop :=
  writtenOpinionToMinister ∧ daysAfterNoticeAndResolution ≤ 30

/-- Section 147. Regional body's mandatory opinion within 30 days, subject to extension. -/
def regionalAmendmentOpinionCompliant
    (writtenOpinionToMinister validExtensionDeadlineMet : Prop) (daysAfterNoticeAndResolution : Nat) : Prop :=
  writtenOpinionToMinister ∧ (daysAfterNoticeAndResolution ≤ 30 ∨ validExtensionDeadlineMet)

/-- Section 148. Notice, content, recipients and proof, with reference-date interested person helper. -/
def publicAmendmentNoticeCompliant
    (ministerRequiredNotice promptNotice interestedAudience contentsComplete compliesWithAffectedMunicipalAct certifiedCopyAndProofSentToMinister : Prop) : Prop :=
  ministerRequiredNotice → promptNotice ∧ interestedAudience ∧ contentsComplete ∧ compliesWithAffectedMunicipalAct ∧ certifiedCopyAndProofSentToMinister

/-- Section 149. Written objection within 30 days of notice by interested person. -/
def amendmentObjectionAdmissible
    (interestedPerson submittedObjectionToMinisterInWriting : Prop) (daysAfterPublicNotice : Nat) : Prop :=
  interestedPerson ∧ submittedObjectionToMinisterInWriting ∧ daysAfterPublicNotice ≤ 30

/-- Section 150. Minister notifies both municipalities in writing of timely objections. -/
def timelyAmendmentObjectionNotificationCompliant
    (timelyObjection writtenNoticeToBothMunicipalities : Prop) : Prop :=
  timelyObjection → writtenNoticeToBothMunicipalities

/-- Section 151. Commission hearing on amendment upon ministerial request. -/
def amendmentPublicHearingDue
    (ministerRequestedCommissionHearing : Prop) : Prop :=
  ministerRequestedCommissionHearing

/-- Section 152. Commission report and certified copies to affected and annexing municipalities. -/
def amendmentHearingReportCompliant
    (commissionSentPromptlyAfterHearing ministerSentCertifiedCopiesToBothMunicipalities : Prop) : Prop :=
  commissionSentPromptlyAfterHearing ∧ ministerSentCertifiedCopiesToBothMunicipalities

/-- Section 153. Amendment referendum, prescribed ballot question and timely results. -/
def amendmentReferendumCompliant
    (ministerOrderedPoll qualifiesInSelectedAffectedPart compliantE22 ministerSetDate statutoryQuestion finalResultsSentPromptly : Prop) : Prop :=
  ministerOrderedPoll → qualifiesInSelectedAffectedPart ∧ compliantE22 ∧ ministerSetDate ∧ statutoryQuestion ∧ finalResultsSentPromptly

/-- Section 154. Mandatory appointment for assets and liabilities when requested, subject to two exceptions. -/
def annexationApportionmentConciliationDue
    (requestedByEitherMunicipality validRequestTiming bylawContainsApportionment affectedMunicipalityApproved ministerReceivedApportionmentAgreement : Prop) : Prop :=
  requestedByEitherMunicipality ∧ validRequestTiming ∧ ¬ (bylawContainsApportionment ∧ affectedMunicipalityApproved) ∧ ¬ ministerReceivedApportionmentAgreement

/-- Section 126. Covered institutions' secretaries take the role of clerk-treasurer. -/
def secretaryDeemedClerkTreasurer (secretaryOfDeemedRegionalCountyMunicipality : Prop) : Prop :=
  secretaryOfDeemedRegionalCountyMunicipality

/-- Section 129. Where electoral division for the first general election is already
effective before annexation, temporary ward treatment extends to the second election. -/
def temporaryWardTreatmentEndsAtElectionNumber
    (annexationAfterFirstDivisionInForce : Bool) : Nat :=
  if annexationAfterFirstDivisionInForce then 2 else 1

inductive AffectedCouncilResponse where
  | approves | disapproves | noTimelyVote

/-- Section 131. After disapproval, send the resolution. Following no timely vote,
prepare a certificate and transmit a certified copy to the Minister. -/
def ministerialAnnexationStatusNoticeCompliant (response : AffectedCouncilResponse)
    (disapprovingResolutionSent defaultCertificateDrawnAndCertifiedCopySent : Prop) : Prop :=
  match response with
  | .approves => True
  | .disapproves => disapprovingResolutionSent
  | .noTimelyVote => defaultCertificateDrawnAndCertifiedCopySent

/-- Section 135. Only the annexing municipality's mayor can break a tied vote. -/
def annexationCastingVoteAvailable (annexingMayor tiedVote : Prop) : Prop :=
  annexingMayor ∧ tiedVote

def annexingMunicipalityOwesPollProcessExpenses (incurredUnder133Or134 : Prop) : Prop :=
  incurredUnder133Or134

/-- Section 148. Referendum-list eligibility is assessed using the publication date. -/
def amendmentNoticeInterestedPerson (eligibleQualifiedVoterOnPublicationDate
    entitledToReferenceAreaReferendumList : Prop) : Prop :=
  eligibleQualifiedVoterOnPublicationDate ∧ entitledToReferenceAreaReferendumList

end QuebecLaw.MunicipalTerritory.Provisions161To200
