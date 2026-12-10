namespace QuebecLaw.Securities.HolderRemediesAndInvestigations

/-- Section 230. Holder may intervene in §228 or §229 action if §229 conditions met. -/
def holderInterventionAvailable
    (holderMeetsSection229Conditions actionInstitutedUnder228Or229 : Prop) : Prop :=
  holderMeetsSection229Conditions ∧ actionInstitutedUnder228Or229

/-- Section 231. Evidence of failure to bring or diligently prosecute action needed for §229 authorization. -/
def holderAuthorizationFailureGround
    (issuerOrFundOfficersAndDirectorsFailedToInstitute failedToProsecuteDiligently : Prop) : Prop :=
  issuerOrFundOfficersAndDirectorsFailedToInstitute ∨ failedToProsecuteDiligently

/-- Section 232. Court may facilitate timely holder action/intervention and may charge holder costs to issuer. -/
def holderFacilitationOrderAvailable
    (orderNeededForTimelyExerciseOfHolderActionOrIntervention : Prop) : Prop :=
  orderNeededForTimelyExerciseOfHolderActionOrIntervention

/-- Section 233. Authority has standing under §§229–230 in same manner as holder. -/
def authorityHasHolderStanding
    (actionOrInterventionUnder229Or230 : Prop) : Prop :=
  actionOrInterventionUnder229Or230

/-- Section 233.1. Court rectification on motion by listed parties, with copy sent to Authority; possible cancellation, divestiture, voting restraint or compensation. -/
def bidRectificationApplicationAvailable
    (authorizedIssuerOfferorOfficerDirectorOrSecuritiesHolder takeoverOrIssuerBidContravention requestedOrderWouldRectifyConsequences : Prop) : Prop :=
  authorizedIssuerOfferorOfficerDirectorOrSecuritiesHolder ∧ takeoverOrIssuerBidContravention ∧ requestedOrderWouldRectifyConsequences

/-- Section 233.2. Tribunal may order restraint, correction and distribution, or compliance in covered bids. -/
def tribunalBidOrderAvailable
    (applicationByInterestedPerson tribunalFindsNoncomplianceInCoveredBid listedOrder : Prop) : Prop :=
  applicationByInterestedPerson ∧ tribunalFindsNoncomplianceInCoveredBid ∧ listedOrder

/-- Section 234. Three-year prescription from transaction for rescission or price revision. -/
def rescissionOrPriceRevisionWithinLimitation
    (rescissionOrPriceRevisionUnderTitle withinThreeYearsFromTransaction : Prop) : Prop :=
  rescissionOrPriceRevisionUnderTitle ∧ withinThreeYearsFromTransaction

/-- Section 235. Ordinary three-year knowledge route and exception for negligence, with deemed knowledge and suspension described separately. -/
def damagesWithinOrdinaryLimitation
    (damagesUnderTitle withinThreeYearsFromApplicableKnowledge noProvenPlaintiffNegligenceInTardyKnowledge : Prop) : Prop :=
  damagesUnderTitle ∧ withinThreeYearsFromApplicableKnowledge ∧ noProvenPlaintiffNegligenceInTardyKnowledge

/-- Section 236. Two five-year outer limits and six-month authorization press-release limit for secondary-market claims. -/
def outerLimitationSatisfied
    (transactionCategory filedDocumentCategory divisionTwoSecondaryMarketCategory withinFiveYearsFromTransaction withinFiveYearsFromFiling withinSixMonthsFromQualifyingPressRelease : Prop) : Prop :=
  (transactionCategory → withinFiveYearsFromTransaction) ∧ (filedDocumentCategory → withinFiveYearsFromFiling) ∧ (divisionTwoSecondaryMarketCategory → withinSixMonthsFromQualifyingPressRelease)

/-- Section 236.1. Plaintiff-residence forum, Québec law for qualifying resident purchasers and ineffectiveness of contrary clauses. -/
def plaintiffResidenceForumAvailable
    (titleAction ordinaryActionOnDistributionOrCoveredBid plaintiffsResidenceCourt : Prop) : Prop :=
  (titleAction ∨ ordinaryActionOnDistributionOrCoveredBid) ∧ plaintiffsResidenceCourt

/-- Section 237. Authority or agent demands relevant documents/info from enumerated targets and may require affidavit; qualified self-regulatory delegation. -/
def authorityInformationDemandAvailable
    (authorityOrAppointedAgent listedPerson consideredExpedientToDischargeFunctions : Prop) : Prop :=
  authorityOrAppointedAgent ∧ listedPerson ∧ consideredExpedientToDischargeFunctions

/-- Section 238. Authority or agent may require oath examination of specified persons. -/
def examinationUnderOathAvailable
    (authorityOrAppointedAgent section237PersonOrItsOfficerDirectorEmployee : Prop) : Prop :=
  authorityOrAppointedAgent ∧ section237PersonOrItsOfficerDirectorEmployee

/-- Section 239. Five purposes authorize ordering investigation. -/
def investigationMayBeOrdered
    (verifyCompliance repressLocalContravention repressExtraJurisdictionContravention withinSection33Agreement assessReceiverAppointmentRequest : Prop) : Prop :=
  verifyCompliance ∨ repressLocalContravention ∨ repressExtraJurisdictionContravention ∨ withinSection33Agreement ∨ assessReceiverAppointmentRequest

/-- Section 240. Superior Court judge powers except imprisonment; designated C-37 sections apply with modifications. -/
def superiorCourtPowerAvailableInInvestigation
    (section239Investigation superiorCourtJudgePower ordersImprisonment : Prop) : Prop :=
  section239Investigation ∧ superiorCourtJudgePower ∧ ¬ ordersImprisonment

/-- Section 241. Limits refusal of testimony/documents on exposure grounds subject to Canada Evidence Act. -/
def selfIncriminationRefusalBar
    (testifyingInInvestigationOrExaminedUnderOath refusalBasedOnExposureToIncriminationPenaltyOrCivilProceedings canadaEvidenceActPermitsRefusal : Prop) : Prop :=
  testifyingInInvestigationOrExaminedUnderOath ∧ refusalBasedOnExposureToIncriminationPenaltyOrCivilProceedings ∧ ¬ canadaEvidenceActPermitsRefusal

/-- Section 242. Demand for documents tied to investigation; Authority decides on return. -/
def investigationDocumentDemandAvailable
    (authorityRequests documentRelatedToObjectOfInvestigation : Prop) : Prop :=
  authorityRequests ∧ documentRelatedToObjectOfInvestigation

/-- Section 243. Remitter can inspect or copy at own expense by arrangement. -/
def remittedDocumentAccessAvailable
    (remittedUnderSection242 arrangedWithAuthority accessOrCopyAtRemitterExpense : Prop) : Prop :=
  remittedUnderSection242 ∧ arrangedWithAuthority ∧ accessOrCopyAtRemitterExpense

/-- Section 244. §239 investigations held in camera. -/
def closedInvestigationRequired
    (investigationUnderSection239 : Prop) : Prop :=
  investigationUnderSection239

/-- Section 245. Prohibition may extend to investigation information except disclosure to own advocate. -/
def investigationDisclosureProhibitionAvailable
    (informationRelatesToInvestigation recipientIsPersonsAdvocate : Prop) : Prop :=
  informationRelatesToInvestigation ∧ ¬ recipientIsPersonsAdvocate

/-- Section 246. Witness may be assisted by advocate of choice. -/
def advocateAssistanceAvailable
    (calledToTestifyAtInvestigationOrExamination : Prop) : Prop :=
  calledToTestifyAtInvestigationOrExamination

/-- Section 247. Authority designates staff or may appoint outsider subject to prescribed oath. -/
def outsideInvestigatorAppointmentCompliant
    (authorityAppointedNonStaff swornBeforeQuebecCourtJudgeOrAuthorityMember section2OathWithAdaptations : Prop) : Prop :=
  authorityAppointedNonStaff ∧ swornBeforeQuebecCourtJudgeOrAuthorityMember ∧ section2OathWithAdaptations

/-- Section 248. Investigator has Authority powers except contempt; appointment proof, report and record delivery duties below. -/
def investigatorPowerAvailable
    (forInvestigation authorityHasPower citesContemptOfCourt : Prop) : Prop :=
  forInvestigation ∧ authorityHasPower ∧ ¬ citesContemptOfCourt

/-- Section 249. Authority seeks Tribunal preservation orders on three specified asset routes. -/
def assetPreservationRequestAvailable
    (authorityRequestsTribunal forPurposesOfOrDuringInvestigation listedPreservationRoute : Prop) : Prop :=
  authorityRequestsTribunal ∧ forPurposesOfOrDuringInvestigation ∧ listedPreservationRoute

/-- Section 250. Notice and discretionary extension, default twelve-month period after notification, revocation/amendment possible. -/
def assetPreservationExtensionAvailable
    (extensionHearingNoticeAtLeastFifteenDays intentToBeHeardIndicated establishedOriginalReasonsCeased : Prop) : Prop :=
  extensionHearingNoticeAtLeastFifteenDays ∧ (¬ intentToBeHeardIndicated ∨ ¬ establishedOriginalReasonsCeased)

/-- Section 235. Deemed knowledge for the specified secondary-market actions. -/
def knowledgeDeemedAtDisclosureEvent (divisionTwoChapterTwoAction firstDocumentReleaseOrStatementOrRequiredDisclosure :
    Prop) : Prop :=
  divisionTwoChapterTwoAction ∧ firstDocumentReleaseOrStatementOrRequiredDisclosure

def damagesPrescriptionSuspended (section225Point4RequestFiled finalUnappealableDecision
    discontinued article2908ApplicableExclusionTimeReached : Prop) : Prop :=
  section225Point4RequestFiled ∧ ¬ finalUnappealableDecision ∧ ¬ discontinued ∧
    ¬ article2908ApplicableExclusionTimeReached

/-- Section 236.1. Québec law governs a covered distribution for a resident subscriber or purchaser. -/
def quebecLawAppliesToDistribution (securityDistribution subscriberOrPurchaserResidesInQuebec :
    Prop) : Prop :=
  securityDistribution ∧ subscriberOrPurchaserResidesInQuebec

def contraryForumOrLawClauseWithoutEffect (section236Point1Applies contraryClause : Prop) : Prop :=
  section236Point1Applies ∧ contraryClause

/-- Section 247. The Authority designates staff to carry out the investigation. -/
def staffInvestigatorDesignationDutyMet (authorityInvestigation designatedMemberOfStaff :
    Prop) : Prop :=
  authorityInvestigation → designatedMemberOfStaff

/-- Section 248. An investigator must make the record available and prove appointment on request. -/
def investigatorAccountabilityCompliant (appointmentProofRequested appointmentProved
    reportSubmitted transcriptAndDocumentsMadeAvailable : Prop) : Prop :=
  (appointmentProofRequested → appointmentProved) ∧ reportSubmitted ∧
    transcriptAndDocumentsMadeAvailable

/-- Section 250. The default binding term begins at notification. -/
def defaultOrderDurationMonths : Nat := 12

def assetPreservationOrderEffective (personConcernedNotified : Prop) : Prop :=
  personConcernedNotified

end QuebecLaw.Securities.HolderRemediesAndInvestigations
