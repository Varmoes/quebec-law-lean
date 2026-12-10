namespace QuebecLaw.MetropolitanTransportAuthority.Provisions001To052


/-- Section 1. Authority established as public-interest legal person may use another name or acronym via resolution sent to registrar. -/
def alternateAuthorityNameGate
    (resolutionAdoptsNameOrAcronym copySentToEnterpriseRegistrar : Prop) : Prop :=
  resolutionAdoptsNameOrAcronym ∧ copySentToEnterpriseRegistrar

/-- Section 2. Authority acting in own name binds itself alone. -/
def authorityOwnNameBindsOnlyIt
    (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- Section 3. Jurisdiction comprises metropolitan community, Kahnawake reserve and Saint-Jérôme territories. -/
def withinAuthorityJurisdiction
    (montrealMetropolitanCommunity kahnawakeReserve saintJerome : Prop) : Prop :=
  montrealMetropolitanCommunity ∨ kahnawakeReserve ∨ saintJerome

/-- Section 4. Authority determines internal head office and gives concurrent Gazette and web notice. -/
def headOfficeLocationGate
    (determinedByAuthority withinJurisdiction gazettePublication concurrentWebsiteNotice : Prop) : Prop :=
  determinedByAuthority ∧ withinJurisdiction ∧ gazettePublication ∧ concurrentWebsiteNotice

/-- Section 5. Shared transportation mobility mission in jurisdiction including mobility-impaired persons. -/
def authorityMobilityMissionScope
    (sharedTransportation inJurisdiction : Prop) : Prop :=
  sharedTransportation ∧ inJurisdiction

/-- Section 6. Core determination of services responding to users and ministerial instructions. -/
def publicTransitDeterminationDuty
    (accountsForMinisterInstructions accountsForUserNeeds determinesServicesAvailable : Prop) : Prop :=
  accountsForMinisterInstructions ∧ accountsForUserNeeds ∧ determinesServicesAvailable

/-- Section 7. Public-interest directive needs government approval and starts on approval date. -/
def effectiveMinisterDirective
    (reasonablePublicInterestGrounds governmentApproved : Prop) (effectiveDate approvalDate : Nat) : Prop :=
  reasonablePublicInterestGrounds ∧ governmentApproved ∧ effectiveDate = approvalDate

/-- Section 8. Service agreement with each transit authority describes its stipulated transportation services. -/
def transportServiceAgreementGate
    (publicTransitAuthority stipulatesServicesForTerritory containsDetailedServices : Prop) : Prop :=
  publicTransitAuthority ∧ stipulatesServicesForTerritory ∧ containsDetailedServices

/-- Section 9. Necessary powers for public authority contracts under this statute. -/
def publicAuthorityContractPower
    (publicTransitAuthority contractWithAuthority purposesOfAct : Prop) : Prop :=
  publicTransitAuthority ∧ contractWithAuthority ∧ purposesOfAct

/-- Section 10. Three classes of potential agreement counterparties. -/
def authorityAgreementCounterparty
    (governmentOrDepartmentOrBody personAssociationOrPartnership indigenousCommunityRepresentedByBandCouncil : Prop) : Prop :=
  governmentOrDepartmentOrBody ∨ personAssociationOrPartnership ∨ indigenousCommunityRepresentedByBandCouncil

/-- Section 11. Specific-grant property above $25,000 requires ministerial authorization before alienation. -/
def alienationNeedsMinisterialAuthorization
    (specificGrant : Prop) (propertyValue : Nat) : Prop :=
  specificGrant ∧ 25000 < propertyValue

/-- Section 12. Authority may give property up to $10,000 to charity. -/
def charitableGiftGate
    (charity : Prop) (propertyValue : Nat) : Prop :=
  charity ∧ propertyValue ≤ 10000

/-- Section 13. Semiannual disclosure scope for alienations over $10,000 during previous six months. -/
def alienationNoticeItemRequired
    (alienatedDuringPreviousSixMonths : Prop) (propertyValue : Nat) : Prop :=
  alienatedDuringPreviousSixMonths ∧ 10000 < propertyValue

/-- Section 15. Authority alone establishes strategic plan for development in jurisdiction. -/
def exclusiveStrategicPlanningScope
    (sharedTransportationDevelopment withinAuthorityJurisdiction : Prop) : Prop :=
  sharedTransportationDevelopment ∧ withinAuthorityJurisdiction

/-- Section 16. Approval only after favorable opinion or expiry without opinion; separate 30-day plan forwarding limit. -/
def communityApprovalTimingGate
    (compliantMinisterOpinionReceived noOpinionReceived periodExpired : Prop) : Prop :=
  compliantMinisterOpinionReceived ∨ (noOpinionReceived ∧ periodExpired)

/-- Section 17. Plan deemed consistent upon expiry of ministerial service period without opinion. -/
def deemedGovernmentConsistency
    (ministerDidNotServeOpinionWithin120Days : Prop) : Prop :=
  ministerDidNotServeOpinionWithin120Days

/-- Section 18. Approved plan or amendment goes to authorities within 30 days and is posted. -/
def approvedPlanTransmissionGate
    (communityApproved sentToPublicTransitAuthorities postedOnWebsite : Prop) (daysAfterApproval : Nat) : Prop :=
  communityApproved ∧ sentToPublicTransitAuthorities ∧ postedOnWebsite ∧ daysAfterApproval ≤ 30

/-- Section 19. Strategic plan itself does not impose scheduling or terms for planned equipment and infrastructure. -/
def implementationCalendarAndTermsNotObligatoryFromPlan
    (calendarOrTermsForPlannedEquipmentOrInfrastructure : Prop) : Prop :=
  calendarOrTermsForPlannedEquipmentOrInfrastructure

/-- Section 20. Annual strategic-plan-aligned program covers next ten years. -/
def annualCapitalProgramHorizon
    (consistentWithStrategicPlan filedAnnually : Prop) (years : Nat) : Prop :=
  consistentWithStrategicPlan ∧ filedAnnually ∧ years = 10

/-- Section 21. Annual divisions must specify purpose, amount, financing mode and applicable assistance. -/
def capitalPhaseDisclosure
    (dividedAnnually eachPhaseHasObjectAmountAndFinancing applicableAssistance identifiedAssistance : Prop) : Prop :=
  dividedAnnually ∧ eachPhaseHasObjectAmountAndFinancing ∧ (applicableAssistance → identifiedAssistance)

/-- Section 22. Approval submission with transit authority programs by October 31 preceding first program fiscal year. -/
def capitalProgramSubmissionGate
    (transitAuthorityCopiesIncluded : Prop) (sendDate precedingOctober31 : Nat) : Prop :=
  transitAuthorityCopiesIncluded ∧ sendDate ≤ precedingOctober31

/-- Section 23. Program amendment submitted for approval within 30 days of adoption. -/
def capitalProgramAmendmentTiming
    (sentToCommunityForApproval : Prop) (daysAfterAdoption : Nat) : Prop :=
  sentToCommunityForApproval ∧ daysAfterAdoption ≤ 30

/-- Section 24. Approved program or amendment sent to Minister and posted publicly. -/
def approvedCapitalProgramDistributionGate
    (communityApproved sentToMinister postedOnWebsite : Prop) : Prop :=
  communityApproved ∧ sentToMinister ∧ postedOnWebsite

/-- Section 25. Exclusive authority over in-jurisdiction rate schedule. -/
def exclusiveSharedTransportationRatePower
    (sharedTransportation ratesWithinJurisdiction : Prop) : Prop :=
  sharedTransportation ∧ ratesWithinJurisdiction

/-- Section 26. Annual schedule adopted under financing policy and sent before October 1. -/
def annualRateScheduleSubmissionGate
    (pursuantToFinancingPolicy sentToCommunityAndAllTransitAuthorities : Prop) (sendDate october1 : Nat) : Prop :=
  pursuantToFinancingPolicy ∧ sentToCommunityAndAllTransitAuthorities ∧ sendDate < october1

/-- Section 27. In-year fare change posted at least 60 days before entry and within 60 days of decision. -/
def midyearFarePostingGate
    (postedOnWebsite : Prop) (decisionDay postedDay effectiveDay : Nat) : Prop :=
  postedOnWebsite ∧ decisionDay ≤ postedDay ∧ postedDay ≤ decisionDay + 60 ∧ postedDay + 60 ≤ effectiveDay

/-- Section 28. Public authority must allow ticket bearer to access indicated services. -/
def ticketAccessEntitlement
    (validBearer serviceCoveredByTicket : Prop) : Prop :=
  validBearer ∧ serviceCoveredByTicket

/-- Section 29. All qualifying ticket revenue remitted to Authority. -/
def ticketRevenueRemittanceDuty
    (authorityTickets revenueCollectedByPublicTransitAuthority : Prop) : Prop :=
  authorityTickets ∧ revenueCollectedByPublicTransitAuthority

/-- Section 30. Transit authorities use approved ticket and revenue collection system within Authority deadline. -/
def ticketRevenueSystemDuty
    (usedApprovedSystem meetsAuthorityDeadline : Prop) : Prop :=
  usedApprovedSystem ∧ meetsAuthorityDeadline

/-- Section 31. Metropolitan arterial system designated from public highways in jurisdiction. -/
def arterialDesignationCandidate
    (publicHighway withinJurisdiction : Prop) : Prop :=
  publicHighway ∧ withinJurisdiction

/-- Section 32. Reserved-lane signalization approval by maintenance actor or eligible substitute Community approval. -/
def reservedLaneApprovalGate
    (maintenanceActorApproves actorIsMinister communityApproves : Prop) : Prop :=
  maintenanceActorApproves ∨ (¬ maintenanceActorApproves ∧ ¬ actorIsMinister ∧ communityApproves)

/-- Section 33. Application needs prior notice, proposed compensation contract, statutory dispute or 90-day silence, and supporting documents. -/
def communityLaneFilingGate
    (notifiedMaintenanceActor proposedCostCompensation contestsLane contestsAmount
      contestsVehicleClassOrOccupancy noReplyWithin90 docsAttached : Prop) : Prop :=
  notifiedMaintenanceActor ∧ proposedCostCompensation ∧
    (contestsLane ∨ contestsAmount ∨ contestsVehicleClassOrOccupancy ∨ noReplyWithin90) ∧
    docsAttached

/-- Section 34. Community informs Authority within outer sixty-day period. -/
def communityLaneDecisionWithinOuterLimit
    (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 60

/-- Section 35. Minimum management and harmonization standards revised every five years. -/
def arterialStandardsRevisionCycle
    (years : Nat) : Prop :=
  years = 5

/-- Section 36. Approval by Minister for highways under Minister's maintenance, otherwise Community. -/
def arterialDecisionApprovalGate
    (ministerMaintains : Bool) (ministerApproves communityApproves : Prop) : Prop :=
  if ministerMaintains then ministerApproves else communityApproves

/-- Section 37. Website road map shows system and all designated/planned reserved lanes. -/
def arterialMapPostingDuty
    (websitePosted showsArterialSystem showsAllDesignatedAndPlannedReservedLanes : Prop) : Prop :=
  websitePosted ∧ showsArterialSystem ∧ showsAllDesignatedAndPlannedReservedLanes

/-- Section 38. May acquire or build designated metropolitan-scope assets. -/
def metropolitanAssetAcquisitionOrConstructionGate
    (sharedTransportEquipmentOrInfrastructure designatedMetropolitan : Prop) : Prop :=
  sharedTransportEquipmentOrInfrastructure ∧ designatedMetropolitan

/-- Section 39. Third-party asset designation requires prior consultation of Community and owner. -/
def thirdPartyAssetDesignationGate
    (ownedByLocalMunicipalityOrTransitAuthority priorCommunityConsultation consultedOwner : Prop) : Prop :=
  ownedByLocalMunicipalityOrTransitAuthority ∧ priorCommunityConsultation ∧ consultedOwner

/-- Section 40. Acquisition reimbursement limited to net amount disbursed excluding government assistance. -/
def metropolitanTransferReimbursementCap
    (amountDisbursed governmentAid reimbursement : Nat) : Prop :=
  reimbursement ≤ amountDisbursed - governmentAid

/-- Section 41. May entrust operation of metropolitan asset it owns or manages to public transit authority. -/
def entrustedMetropolitanOperationGate
    (publicTransitAuthority metropolitanAsset ownedByAuthorityOrEntrustedManagement : Prop) : Prop :=
  publicTransitAuthority ∧ metropolitanAsset ∧ ownedByAuthorityOrEntrustedManagement

/-- Section 42. Cross-authority equipment or infrastructure may be designated metropolitan. -/
def metropolitanDesignationExample
    (multipleAuthoritiesUse usersOfMultipleAuthoritiesUse : Prop) : Prop :=
  multipleAuthoritiesUse ∨ usersOfMultipleAuthoritiesUse

/-- Section 42.1. Adapts S-30.01 section 89 and Title I Chapter II Division I.1 for designated property. -/
def importedPropertyRulesScope
    (designatedUnder38Or39 : Prop) : Prop :=
  designatedUnder38Or39

/-- Section 43. Website statement states objectives, quality, timeframes, nature and accessibility. -/
def serviceStatementContents
    (websitePosted objectivesAndQuality timeframes natureAndAccessibility : Prop) : Prop :=
  websitePosted ∧ objectivesAndQuality ∧ timeframes ∧ natureAndAccessibility

/-- Section 44. Three service-quality duties, including accessibility expectations. -/
def serviceQualityDuties
    (tracksExpectationsAndSatisfaction simplifiesProcedures encouragesQualityAndCollaboration : Prop) : Prop :=
  tracksExpectationsAndSatisfaction ∧ simplifiesProcedures ∧ encouragesQualityAndCollaboration

/-- Section 45. Fifteen-member board needs at least ten independent directors including chair. -/
def boardIndependenceGate
    (memberCount independentCount : Nat) (chairIndependent : Prop) : Prop :=
  memberCount = 15 ∧ 10 ≤ independentCount ∧ independentCount ≤ memberCount ∧ chairIndependent

/-- Section 46. Government appoints chair after Community consultation up to five years with at most two reappointments. -/
def chairAppointmentGate
    (communityConsulted governmentAppoints : Prop) (termYears reappointments : Nat) : Prop :=
  communityConsulted ∧ governmentAppoints ∧ termYears ≤ 5 ∧ reappointments ≤ 2

/-- Section 47. Other members split six independent Government appointees and eight Community appointees after Saint-Jérôme consultation, at least three independent. -/
def otherMemberAppointmentCounts
    (governmentAppointed communityAppointed communityIndependent : Nat) (allGovernmentAppointeesIndependent saintJeromeConsulted : Prop) : Prop :=
  governmentAppointed = 6 ∧ communityAppointed = 8 ∧ 3 ≤ communityIndependent ∧ communityIndependent ≤ communityAppointed ∧ allGovernmentAppointeesIndependent ∧ saintJeromeConsulted

/-- Section 48. Non-chair directors' terms up to four years and at most two reappointments. -/
def otherDirectorTermGate
    (termYears reappointments : Nat) : Prop :=
  termYears ≤ 4 ∧ reappointments ≤ 2

/-- Section 49. Gender parity direction and cultural reflection objective. -/
def boardCompositionObjectives
    (tendsTowardGenderParity reflectsQuebecSocietyAsMuchAsPossible : Prop) : Prop :=
  tendsTowardGenderParity ∧ reflectsQuebecSocietyAsMuchAsPossible

/-- Section 50. Remuneration and expenses governed by appointing authority's conditions. -/
def directorPaymentTermsAuthority
    (appointedByGovernment : Bool) (governmentSetsTerms communitySetsTerms : Prop) : Prop :=
  if appointedByGovernment then governmentSetsTerms else communitySetsTerms

/-- Section 51. Member continues after term expiry pending replacement or reappointment. -/
def memberContinuesAfterExpiry
    (termExpired replaced reappointed : Prop) : Prop :=
  termExpired ∧ ¬ replaced ∧ ¬ reappointed

/-- Section 16. Sending the adopted plan or amendment to the Community is due within 30 days. -/
def strategicPlanSentToCommunityTimely (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 30

end QuebecLaw.MetropolitanTransportAuthority.Provisions001To052
