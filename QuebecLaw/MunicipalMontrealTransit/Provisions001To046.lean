namespace QuebecLaw.MunicipalMontrealTransit.Provisions001To046

/-- C-60.1 was repealed on 2017-06-01. Verify that the archived wording of
    the specific section applies to the event before invoking its model. -/
def historicalApplicability (eventDate : Nat) (archivedWordingVerified : Prop) : Prop :=
  eventDate < 20170601 ∧ archivedWordingVerified

/-- Section 1. Municipality definition by schedule or governmental inclusion order. -/
def municipalityWithinAct
    (eventDate : Nat) (archivedWordingVerified : Prop) (listedInScheduleI broughtInByGovernmentOrder : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (listedInScheduleI ∨ broughtInByGovernmentOrder)

/-- Section 1.1. Three components of the statutory service definition. -/
def coveredServiceElement
    (eventDate : Nat) (archivedWordingVerified : Prop) (route frequency tripSchedule : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (route ∨ frequency ∨ tripSchedule)

/-- Section 2. By-law authorizes municipal agreement, and approving governmental order establishes board. -/
def intermunicipalBoardEstablishment
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipalBylawAuthorizes agreementWithOtherMunicipality governmentOrderApproves : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (municipalBylawAuthorizes ∧ agreementWithOtherMunicipality ∧ governmentOrderApproves)

/-- Section 3. Only a contracted carrier can supply the service. -/
def serviceSupplierGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (carrier underContractWithBoard : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (carrier ∧ underContractWithBoard)

/-- Section 4. Alternative vehicle permission subject to restriction on pupil transport in those vehicles. -/
def schoolCarrierVehicleRestriction
    (eventDate : Nat) (archivedWordingVerified : Prop) (schoolCarrierUnderSection3 usesOtherAllowedVehicle transportsPupilsInIt : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (schoolCarrierUnderSection3 ∧ usesOtherAllowedVehicle ∧ ¬ transportsPupilsInIt)

/-- Section 5. Mandatory head office location in territory of a party. -/
def boardAgreementHeadOfficeGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (headOfficeLocationStated officeInSignatoryTerritory : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (headOfficeLocationStated ∧ officeInSignatoryTerritory)

/-- Section 6. Agreement must be submitted for approval with authorizing by-laws. -/
def governmentAgreementSubmissionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (submittedForGovernmentApproval authorizingBylawsAccompany : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (submittedForGovernmentApproval ∧ authorizingBylawsAccompany)

/-- Section 7. Two substantive addition grounds requested by reasoned resolutions of parties. -/
def initialJoiningRequestGround
    (eventDate : Nat) (archivedWordingVerified : Prop) (eachSignatoryResolvesWithReasons unlistedMunicipality equitableOnProjectedUsage refusal jeopardizesOrMakesTooCostly : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (eachSignatoryResolvesWithReasons ∧ ((unlistedMunicipality ∧ equitableOnProjectedUsage) ∨ (refusal ∧ jeopardizesOrMakesTooCostly)))

/-- Section 8. Order approving agreement and establishing board specifies first meeting date and location. -/
def governmentEstablishmentOrderGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentApproves fixesFirstMeetingDate fixesFirstMeetingPlace : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentApproves ∧ fixesFirstMeetingDate ∧ fixesFirstMeetingPlace)

/-- Section 9. Deemed consent to amendment after Minister's request and failure to transmit in time. -/
def deemedAgreementToAmendment
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerRequestsObjectionResolution notSentWithinFixedTime : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerRequestsObjectionResolution ∧ notSentWithinFixedTime)

/-- Section 10. Direct whole-number references to the Act respecting municipal debts and loans. -/
def municipalDebtSectionsDirectlyApplied
    (eventDate : Nat) (archivedWordingVerified : Prop) (sectionNumber : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (sectionNumber = 1 ∨ sectionNumber = 2 ∨ (4 ≤ sectionNumber ∧ sectionNumber ≤ 8) ∨ (12 ≤ sectionNumber ∧ sectionNumber ≤ 44) ∨ sectionNumber = 50)

/-- Section 11. Agency can disallow external link within 30 days of receipt of service by-law. -/
def agencyMayDisallowOriginalExternalLink
    (eventDate : Nat) (archivedWordingVerified : Prop) (originalServiceBylaw establishesExternalLink : Prop) (daysAfterReceipt : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (originalServiceBylaw ∧ establishesExternalLink ∧ daysAfterReceipt ≤ 30)

/-- Section 12. Board may contract with carrier by resolution after service by-law enters into force. -/
def boardCarrierContractGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (serviceBylawInForce boardResolution carrier : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (serviceBylawInForce ∧ boardResolution ∧ carrier)

/-- Section 12.4. Annual ridership projections and shortfall commitment required where payment chiefly depends on carried passengers. -/
def ridershipRemunerationTermGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (tiedWhollyOrMostlyToPassengers annualPassengerProjections shortfallCommitment : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (tiedWhollyOrMostlyToPassengers → annualPassengerProjections ∧ shortfallCommitment)

/-- Section 13. Board sends contract to Transport Minister and Commission des transports du Québec. -/
def carrierContractCopyTransmission
    (eventDate : Nat) (archivedWordingVerified : Prop) (contractMade sentToMinister sentToTransportCommission : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (contractMade → sentToMinister ∧ sentToTransportCommission)

/-- Section 14. No fare or schedule change before 15 days expire after publication and vehicle posting. -/
def fareOrScheduleEffectiveGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (certifiedResolutionPublishedAndPosted : Prop) (daysSincePublication daysSincePosting : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (certifiedResolutionPublishedAndPosted ∧ 15 ≤ daysSincePublication ∧ 15 ≤ daysSincePosting)

/-- Section 15. Draft tabled at motion notice and summary published and posted at least 15 days before adoption. -/
def serviceChangeDraftNoticeGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (draftTabledWithMotion summaryInLocalNewspaper summaryPostedInVehicles : Prop) (publicationLead postingLead : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (draftTabledWithMotion ∧ summaryInLocalNewspaper ∧ summaryPostedInVehicles ∧ 15 ≤ publicationLead ∧ 15 ≤ postingLead)

/-- Section 16. Agency can disallow external link within 30 days of receiving service change by-law. -/
def agencyMayDisallowChangedExternalLink
    (eventDate : Nat) (archivedWordingVerified : Prop) (serviceChangeBylaw establishesOrChangesExternalLink : Prop) (daysAfterReceipt : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (serviceChangeBylaw ∧ establishesOrChangesExternalLink ∧ daysAfterReceipt ≤ 30)

/-- Section 17. Board may lease or acquire property to serve its objects. -/
def propertyForBoardObjects
    (eventDate : Nat) (archivedWordingVerified : Prop) (boardLeasesOrAcquires relatedToBoardObjects : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (boardLeasesOrAcquires ∧ relatedToBoardObjects)

/-- Section 18. Service improvement agreement through approved board by-law with municipality, board or transit authority. -/
def serviceImprovementAgreementGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (eligibleCounterparty serviceImprovement approvingAgency approvedBylaw : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (eligibleCounterparty ∧ serviceImprovement ∧ approvingAgency ∧ approvedBylaw)

/-- Section 18.1. Nested board needs enclosing board's prior approval for links outside nested territory. -/
def nestedBoardExternalLinkGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (whollyWithinAnotherBoard externalLink enclosingBoardPriorApproval : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((whollyWithinAnotherBoard ∧ externalLink) → enclosingBoardPriorApproval)

/-- Section 18.2. Covered draft reaches transit body and all affected local municipalities at least 30 days before planned adoption. -/
def externalBodyDraftNoticeGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (sentToPublicBody sentToAllAffectedLocalMunicipalities : Prop) (daysBeforeAdoption : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (sentToPublicBody ∧ sentToAllAffectedLocalMunicipalities ∧ 30 ≤ daysBeforeAdoption)

/-- Section 18.3. Board attaches copies of received transit body and municipal notices when sending covered by-law. -/
def attachReceivedNotices
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredBySection18_2 sendsBylawToAgency copiesOfReceivedNoticesAttached : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((coveredBySection18_2 ∧ sendsBylawToAgency) → copiesOfReceivedNoticesAttached)

/-- Section 18.4. Board may promote or support public transport services not organized by itself. -/
def externalServiceSupportGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (boardConsidersAppropriate outsideBoardOrganizedService supportsPromotionOrUsersOrOrganizers : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (boardConsidersAppropriate ∧ outsideBoardOrganizedService ∧ supportsPromotionOrUsersOrOrganizers)

/-- Section 18.5. Existing agreements continue despite expiry until new board established. -/
def priorAgreementsContinuePendingMerger
    (eventDate : Nat) (archivedWordingVerified : Prop) (amalgamationOrdered newBoardEstablished : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (amalgamationOrdered ∧ ¬ newBoardEstablished)

/-- Section 18.6. Government may establish successor board upon expiry of Minister's deadline. -/
def governmentReplacementBoardGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerFixedDeadline expired : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerFixedDeadline ∧ expired)

/-- Section 18.7. Old boards cease and are replaced on date fixed by establishing order. -/
def priorBoardsEndOnOrderDate
    (eventDate : Nat) (archivedWordingVerified : Prop) (amalgamationOrdered : Prop) (dateFixedInNewBoardOrder : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (amalgamationOrdered ∧ eventDate = dateFixedInNewBoardOrder)

/-- Section 18.8. Successor inherits obligations and rights and replaces parties without continuance of suit. -/
def successorBoardStandsInPlace
    (eventDate : Nat) (archivedWordingVerified : Prop) (newBoard priorBoardCeasedByAmalgamation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (newBoard ∧ priorBoardCeasedByAmalgamation)

/-- Section 18.9. Prior acts continue with attribution to new board. -/
def priorBoardActsContinue
    (eventDate : Nat) (archivedWordingVerified : Prop) (actOfBoardCeasedByAmalgamation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (actOfBoardCeasedByAmalgamation)

/-- Section 18.10. Covered employees protected from merger-only layoff or dismissal. -/
def mergerOnlyDismissalBar
    (eventDate : Nat) (archivedWordingVerified : Prop) (workerOfCeasedBoard dismissalOrLayoffOnlyDueToMerger : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (workerOfCeasedBoard ∧ dismissalOrLayoffOnlyDueToMerger)

/-- Section 18.11. Prior plan membership continues and successor must participate. -/
def successorPensionParticipation
    (eventDate : Nat) (archivedWordingVerified : Prop) (workerOfCeasedBoard priorPlanMembership : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (workerOfCeasedBoard ∧ priorPlanMembership)

/-- Section 18.12. New board of more than ten municipalities can by by-law create executive committee. -/
def newBoardExecutiveCommitteeGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (newBoard establishesByBylaw : Prop) (municipalities : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (newBoard ∧ establishesByBylaw ∧ 10 < municipalities)

/-- Section 18.13. Government may establish regional board with legal personality for whole or part of named RCM territories. -/
def regionalBoardEstablishment
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentOrder territoryWithinSpecifiedRcms : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentOrder ∧ territoryWithinSpecifiedRcms)

/-- Section 18.14. Order assigns existing territorial board powers or additional necessary public transport powers. -/
def regionalBoardPowerGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (assignedByOrder withinPublicTransport existingTerritorialBoardPowerOrNecessaryAdditionalPower : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (assignedByOrder ∧ withinPublicTransport ∧ existingTerritorialBoardPowerOrNecessaryAdditionalPower)

/-- Section 18.15. Order must provide governance, costs and dissolution allocation. -/
def regionalBoardOrderContents
    (eventDate : Nat) (archivedWordingVerified : Prop) (composition operation costApportionment dissolutionAllocation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (composition ∧ operation ∧ costApportionment ∧ dissolutionAllocation)

/-- Section 18.16. Two additional user representatives designated at first meeting after December 31, 2001, with votes assigned. -/
def firstPost2001MeetingUserDesignations
    (eventDate : Nat) (archivedWordingVerified : Prop) (firstMeetingAfterCutoff qualifiedGeneralUser qualifiedAdaptedServiceUser votesAssignedToBoth : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (firstMeetingAfterCutoff → qualifiedGeneralUser ∧ qualifiedAdaptedServiceUser ∧ votesAssignedToBoth)

/-- Section 19. Renews at term for same duration and conditions absent specified applications. -/
def automaticRenewalGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (termEnded applicationUnder20 applicationUnder22 : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (termEnded ∧ ¬ applicationUnder20 ∧ ¬ applicationUnder22)

/-- Section 20. Renewal exit requested by party's by-law at least 120 days before end, with transmission and proof. -/
def renewalExitApplicationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (party appliesByBylaw sendsToOtherPartiesWithin15 evidenceOfSending : Prop) (daysBeforeEnd : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (party ∧ appliesByBylaw ∧ sendsToOtherPartiesWithin15 ∧ evidenceOfSending ∧ 120 ≤ daysBeforeEnd)

/-- Section 21. Covered municipality can seek exclusion or oppose it by reasoned resolution within 30 days of receipt. -/
def exitBylawResponseGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (reasonedResolution fromCoveredMunicipality : Prop) (daysSinceReceipt : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (reasonedResolution ∧ fromCoveredMunicipality ∧ daysSinceReceipt ≤ 30)

/-- Section 22. Agreement is not renewed after unanimous timely notices of nonrenewal or exclusion. -/
def agreementNotRenewedUnanimousNotice
    (eventDate : Nat) (archivedWordingVerified : Prop) (allPartiesNotifyNonrenewalOrExit : Prop) (daysBeforeEnd : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (allPartiesNotifyNonrenewalOrExit ∧ 120 ≤ daysBeforeEnd)

/-- Section 23. In other cases Government can order renewal or nonrenewal. -/
def discretionaryRenewalOrderGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (automaticRenewal mandatoryNonrenewal governmentActsByOrder : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (¬ automaticRenewal ∧ ¬ mandatoryNonrenewal ∧ governmentActsByOrder)

/-- Section 24. Undecided agreements extend no more than 60 days or until decision if earlier. -/
def temporaryExtensionAtTerm
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentUndecidedAtExpiry governmentStillUndecided : Prop) (daysAfterEnd : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentUndecidedAtExpiry ∧ governmentStillUndecided ∧ daysAfterEnd ≤ 60)

/-- Section 25. Government must dissolve board by order on nonrenewal. -/
def dissolutionOrderRequired
    (eventDate : Nat) (archivedWordingVerified : Prop) (agreementNotRenewed : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (agreementNotRenewed)


end QuebecLaw.MunicipalMontrealTransit.Provisions001To046
