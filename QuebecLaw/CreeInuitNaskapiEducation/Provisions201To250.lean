namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions201To250

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-14, s. 169. Annual election deadline measured from the third Sunday of November. -/
def annualElectionTiming (daysAfterThirdSunday : Nat) : Prop :=
  daysAfterThirdSunday ≤ 30

/-- I-14, s. 170. A commissioner presides at the appointment session until the chair is appointed. -/
def interimMeetingChair (presidesIsCommissioner : Prop) : Prop :=
  presidesIsCommissioner

/-- I-14, s. 171. Ministerial appointment power on failure to elect within the §169 or §172.1 deadline. -/
def ministerMayAppoint (electionMissingAtStatutoryDeadline : Prop) : Prop :=
  electionMissingAtStatutoryDeadline

/-- I-14, s. 172. Ordinary-board vice-chair substitution when the chair cannot act. -/
def viceChairSubstitution (chairUnavailable viceChairAvailable ordinaryBoard : Prop) : Prop :=
  ordinaryBoard ∧ chairUnavailable ∧ viceChairAvailable

/-- I-14, s. 172.1. Thirty-day period for a replacement. -/
def vacancyReplacementTiming (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 30

/-- I-14, s. 173. Matters permitted on a special-meeting agenda. -/
def specialMeetingAgenda (itemInNotice allMembersPresent allConsent : Prop) : Prop :=
  itemInNotice ∨ (allMembersPresent ∧ allConsent)

/-- I-14, s. 174. Adjournment to another hour that day or to a later day without notice to absent members. -/
def adjournWithoutFurtherNotice (sameDayOrLater regularOrSpecialMeeting : Prop) : Prop :=
  regularOrSpecialMeeting ∧ sameDayOrLater

/-- I-14, s. 175. Bar on pleading convening defects if every member present in the municipality attended. -/
def noticeDefectBar (allMembersInMunicipalityAttended : Prop) : Prop :=
  allMembersInMunicipalityAttended

/-- I-14, s. 176. Requester's fallback authority after three days and eight days' registered notice. -/
def requesterMayConvene (gaveWrittenRequest noneCalledWithinThreeDays registeredMailToEach : Prop) (noticeDays : Nat) : Prop :=
  gaveWrittenRequest ∧ noneCalledWithinThreeDays ∧ registeredMailToEach ∧ 8 ≤ noticeDays

/-- I-14, s. 177. Commissioner status or chair permission to participate in deliberations. -/
def participationInDeliberations (isCommissioner chairPermits : Prop) : Prop :=
  isCommissioner ∨ chairPermits

/-- I-14, s. 178. Council by-law for executive committee meetings subject to §§7 and 8. -/
def executiveMeetingBylaw (adoptedByCouncil consistentWithSections7And8 : Prop) : Prop :=
  adoptedByCouncil ∧ consistentWithSections7And8

/-- I-14, s. 179. Location, resolution and prohibited premises. -/
def permittedMeetingVenue (fixedByResolution inSchoolMunicipality inAdjacentLocalTerritory hotel alcoholSold : Prop) : Prop :=
  fixedByResolution ∧ (inSchoolMunicipality ∨ inAdjacentLocalTerritory) ∧ ¬ hotel ∧ ¬ alcoholSold

/-- I-14, s. 180. Commissioners' meetings may be held on holidays. -/
def holidayPermitted (isCommissionersMeeting : Prop) : Prop :=
  isCommissionersMeeting

/-- I-14, s. 181. Two-thirds of all eligible voting members for director-general engagement or termination. -/
def directorGeneralVote (votesFor eligibleMembers : Nat) : Prop :=
  0 < eligibleMembers ∧ votesFor ≤ eligibleMembers ∧ 2 * eligibleMembers ≤ 3 * votesFor

/-- I-14, s. 181.1. Remote participation gate requiring physical quorum, majority consent and audibility. -/
def remoteParticipation (inPersonQuorumIncludesChair majorityOfInPersonConsents everyoneCanHearEachOther : Prop) : Prop :=
  inPersonQuorumIncludesChair ∧ majorityOfInPersonConsents ∧ everyoneCanHearEachOther

/-- I-14, s. 181.2. Section 181.1 extends to executive committee meetings with adaptations. -/
def executiveRemoteParticipation (section181_1AsAdapted : Prop) : Prop :=
  section181_1AsAdapted

/-- I-14, s. 182. Resolution and six-hour distribution condition for waiving oral reading. -/
def mayDispenseWithReading (resolution copiesGivenToAllPresent : Prop) (hoursInAdvance : Nat) : Prop :=
  resolution ∧ copiesGivenToAllPresent ∧ 6 ≤ hoursInAdvance

/-- I-14, s. 183. Dated marginal record across from amended or repealed measure. -/
def recordChangedMeasure (marginalNote oppositeMeasure dateIncluded : Prop) : Prop :=
  marginalNote ∧ oppositeMeasure ∧ dateIncluded

/-- I-14, s. 184. Council holds the rights and powers and bears duties this Act gives commissioners. -/
def councilInheritsStatutoryCompetence (conferredByActOnCommissioners : Prop) : Prop :=
  conferredByActOnCommissioners

/-- I-14, s. 185. Delegation to executive committee by council by-law. -/
def executiveDelegation (byCouncilBylaw competenceDelegated : Prop) : Prop :=
  byCouncilBylaw ∧ competenceDelegated

/-- I-14, s. 185.1. Public access to commissioner ethics code and annual-report publication. -/
def ethicsCodeDisclosed (publiclyAccessible publishedInAnnualReport : Prop) : Prop :=
  publiclyAccessible ∧ publishedInAnnualReport

/-- I-14, s. 185.2. Protection from proceedings for qualifying good-faith official ethics acts. -/
def ethicsGoodFaithProtection (authorizedEthicsFunction inPerformanceOfDuties goodFaith : Prop) : Prop :=
  authorizedEthicsFunction ∧ inPerformanceOfDuties ∧ goodFaith

/-- I-14, s. 185.3. Liability to the State for the value of a benefit resulting from an ethics breach. -/
def ethicsBenefitRepayment (benefitReceived resultedFromViolationOfCode : Prop) : Prop :=
  benefitReceived ∧ resultedFromViolationOfCode

/-- I-14, s. 186. Executive committee's routine administration and §185 by-law authority. -/
def executiveAdministrativeAuthority (dayToDayAdmin conferredBySection185Bylaw : Prop) : Prop :=
  dayToDayAdmin ∨ conferredBySection185Bylaw

/-- I-14, s. 187. By-law delegation to specified administrators and applicable supervision. -/
def delegationToSeniorManagement (byCouncilBylaw permittedSeniorRecipient underDirectorGeneralIfRequired : Prop) : Prop :=
  byCouncilBylaw ∧ permittedSeniorRecipient ∧ underDirectorGeneralIfRequired

/-- I-14, s. 188. Four annual council sessions and two monthly executive meetings. -/
def meetingMinimums (councilSessionsInYear executiveMeetingsInMonth : Nat) : Prop :=
  4 ≤ councilSessionsInYear ∧ 2 ≤ executiveMeetingsInMonth

/-- I-14, s. 189. Duty to hire duly qualified teachers in schools under board control. -/
def teacherHiringQualification (qualifiedByLaw : Prop) : Prop :=
  qualifiedByLaw

/-- I-14, s. 190. Fallback grounds and meeting procedure for educational or pedagogical dismissal. -/
def statutoryDismissalGround (noControllingAgreementProvision enumeratedCause deliberatedAtMeetingCalledForPurpose : Prop) : Prop :=
  noControllingAgreementProvision ∧ enumeratedCause ∧ deliberatedAtMeetingCalledForPurpose

/-- I-14, s. 191. Assistant director-general exercises the absent or unavailable director-general's functions. -/
def directorGeneralReplacement (directorGeneralUnavailable substituteIsAssistant : Prop) : Prop :=
  directorGeneralUnavailable ∧ substituteIsAssistant

/-- I-14, s. 192. Default director-general role and authorized by-law allocation of secretary-treasurer functions. -/
def secretaryTreasurerFunctions (isDirectorGeneral assignedByCouncilBylawToEligibleOfficer : Prop) : Prop :=
  isDirectorGeneral ∨ assignedByCouncilBylawToEligibleOfficer

/-- I-14, s. 193. Dissentient board commissioners may appoint necessary administrative staff. -/
def dissentientBoardStaffAppointment (dissentientBoardCommissioners staffNeededForAdministration : Prop) : Prop :=
  dissentientBoardCommissioners ∧ staffNeededForAdministration

/-- I-14, s. 194. Board sets compensation subject to government maximum. -/
def commissionerRemunerationCap (boardSetsCompensation : Prop) (total governmentCap : Nat) : Prop :=
  boardSetsCompensation ∧ total ≤ governmentCap

/-- I-14, s. 194.1. Written disclosure and abstention conditions for the §304 exception. -/
def conflictException (section305WrittenDisclosure abstainsFromDebate abstainsFromVoting : Prop) : Prop :=
  section305WrittenDisclosure ∧ abstainsFromDebate ∧ abstainsFromVoting

/-- I-14, s. 195. Minister's prior authorization to exercise specified regional-board powers. -/
def regionalBoardPower (priorMinisterialAuthorization withinSections431To431_8 : Prop) : Prop :=
  priorMinisterialAuthorization ∧ withinSections431To431_8

/-- I-14, s. 196. Applicability of §§440 and 440.1 to §195 boards. -/
def referencedSectionsApply (schoolBoardWithinSection195 : Prop) : Prop :=
  schoolBoardWithinSection195

/-- I-14, s. 197. Free access to qualifying textbooks. -/
def freeTextbooks (childAttendsBoardSchool qualifyingTextbook : Prop) : Prop :=
  childAttendsBoardSchool ∧ qualifyingTextbook

/-- I-14, s. 198. Regulation commencement fifteen days after Gazette publication. -/
def schoolSavingsRegulationCommencement (publicationDay applicationDay : Nat) : Prop :=
  publicationDay + 15 ≤ applicationDay

/-- I-14, s. 199. Unappropriated funds, public subscription, resolution and six-percent gross-revenue cap. -/
def boardContributionLimit (fundsUnappropriated qualifiesAsPublicSubscription fixedByResolution : Prop) (contribution grossRevenue : Nat) : Prop :=
  fundsUnappropriated ∧ qualifiesAsPublicSubscription ∧ fixedByResolution ∧ 100 * contribution ≤ 6 * grossRevenue

/-- I-14, s. 200. School-year and remainder terms, or minister-approved longer special case. -/
def teacherEngagementDuration (schoolYear remainderOfStartedYear longerThanOneYear approvedSpecialCase : Prop) : Prop :=
  schoolYear ∨ remainderOfStartedYear ∨ (longerThanOneYear ∧ approvedSpecialCase)

/-- I-14, s. 201. Minimum one year or completion of a started school year for nonteacher educational personnel. -/
def otherEducationalEngagementDuration (atLeastOneYear completesStartedSchoolYear : Prop) : Prop :=
  atLeastOneYear ∨ completesStartedSchoolYear

/-- I-14, s. 202. Writing, board resolution and designated representative for engagement. -/
def writtenEngagement (inWriting boardResolution chairSigns chairAbsent secretaryTreasurerSigns : Prop) : Prop :=
  inWriting ∧ boardResolution ∧ (chairSigns ∨ (chairAbsent ∧ secretaryTreasurerSigns))

/-- I-14, s. 203. Triplicate and 15-day routing requirement. -/
def teacherEngagementCopies (copies : Nat) (ministerCopyWithin15 teacherCopyWithin15 archiveCopyWithin15 : Prop) : Prop :=
  copies = 3 ∧ ministerCopyWithin15 ∧ teacherCopyWithin15 ∧ archiveCopyWithin15

/-- I-14, s. 204. Minor teacher's litigation capacity for engagement disputes. -/
def minorTeacherCanLitigate (teacherIsMinor claimRelatesToEngagement : Prop) : Prop :=
  teacherIsMinor ∧ claimRelatesToEngagement

/-- I-14, s. 205. Archived text's stated $1,500 annual minimum. -/
def textualTeacherSalaryFloor (annualDollars : Nat) : Prop :=
  1500 ≤ annualDollars

/-- I-14, s. 206. Minister-awarded or recognized diploma, subject to regulatory exceptions. -/
def teachingDiplomaRequirement (ministerAwardedOrRecognizedDiploma regulatoryException : Prop) : Prop :=
  ministerAwardedOrRecognizedDiploma ∨ regulatoryException

/-- I-14, s. 207. Annual employment certification gate, with medical conditions abstracted. -/
def annualEmploymentCertificates (fitnessCertificate otherApplicableMedicalCertification : Prop) : Prop :=
  fitnessCertificate ∧ otherApplicableMedicalCertification

/-- I-14, s. 208. Fallback nonrenewal notice with distinct calendar and elapsed-day rules. -/
def fallbackNonrenewalNotice (agreementDoesNotControl writtenNotice regularMeetingResolution endsAtSchoolYearEnd beforeJune1 : Prop) (daysBeforeExpiry : Nat) : Prop :=
  agreementDoesNotControl ∧ writtenNotice ∧ regularMeetingResolution ∧ ((endsAtSchoolYearEnd ∧ beforeJune1) ∨ (¬ endsAtSchoolYearEnd ∧ 30 ≤ daysBeforeExpiry))

/-- I-14, s. 209. Continued engagement next year absent valid notice or agreement compliance, subject to dismissal grounds. -/
def continuedEngagement (coveredBySection208 missingSection208Notice nonrenewalContravenesAgreement dismissalGroundAvailable : Prop) : Prop :=
  coveredBySection208 ∧ (missingSection208Notice ∨ nonrenewalContravenesAgreement) ∧ ¬ dismissalGroundAvailable

end QuebecLaw.CreeInuitNaskapiEducation.Provisions201To250
