# Québec Police Services Council

[Police Act](README.md) · [Coverage home](../README.md)

The 13 inserted Council provisions have partial Lean models. Sections 290–303 are repealed in the archived consolidation. The dates and IDs identify entries in the official bilingual XML and provision inventory.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| P-13.1, s. 290 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206544` / `206065` | Historical versions remain pending. |
| P-13.1, s. 291 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206545` / `206066` | Historical versions remain pending. |
| P-13.1, s. 292 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206546` / `206067` | Historical versions remain pending. |
| P-13.1, s. 293 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206547` / `206068` | Historical versions remain pending. |
| P-13.1, s. 294 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206548` / `206069` | Historical versions remain pending. |
| P-13.1, s. 295 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206549` / `206070` | Historical versions remain pending. |
| P-13.1, s. 296 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206550` / `206071` | Historical versions remain pending. |
| P-13.1, s. 297 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206551` / `206072` | Historical versions remain pending. |
| P-13.1, s. 298 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206552` / `206073` | Historical versions remain pending. |
| P-13.1, s. 299 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206553` / `206074` | Historical versions remain pending. |
| P-13.1, s. 300 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206554` / `206075` | Historical versions remain pending. |
| P-13.1, s. 301 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206555` / `206076` | Historical versions remain pending. |
| P-13.1, s. 302 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206556` / `206077` | Historical versions remain pending. |
| P-13.1, s. 303 | Repealed in the archived consolidation.  | `20051216` / `20051216` | `206557` / `206078` | Historical versions remain pending. |
| P-13.1, s. 303.1 | Establishes the Québec Police Services Council under the Minister. `councilEstablishedUnderMinisterAuthority` | `20080605` / `20080605` | `206697` / `206218` | Verify institutional establishment and administrative arrangements. |
| P-13.1, s. 303.2 | Advisory topics and deadlines for ministerial referrals. `opinionRequiredOnPoliceServicesTopic`, `compliantMinisterialReferralResponse` | `20080605` / `20080605` | `206698` / `206219` | Resolve the referral, topic, deadline and opinion content. |
| P-13.1, s. 303.3 | Recommendations within entrusted responsibilities. `mayRecommend` | `20080605` / `20080605` | `206699` / `206220` | Classify remit and content. |
| P-13.1, s. 303.4 | Transmission of advice and recommendations to the Minister. `mustSendCouncilOutputToMinister` | `20080605` / `20080605` | `206700` / `206221` | Verify delivery and output classification. |
| P-13.1, s. 303.5 | Twenty-one seats, exact allocations, ministerial appointments on recommendations, and nonvoting ministry personnel. `validCouncilComposition`, `councilSeatMayVote` | `20080605` / `20231005` | `206701` / `206222` | Verify representative selections and roles. The French and English publisher dates differ. |
| P-13.1, s. 303.6 | Two-year alternation for chair and vice-chair. `compliantChairDesignation`, `compliantViceChairDesignation` | `20080605` / `20080605` | `206702` / `206223` | Establish previous designations and the applicable sequence of police management representatives. |
| P-13.1, s. 303.7 | Presiding, liaison, substitution and secretariat. `chairDutiesMet`, `viceChairMustAssumeFunctions`, `secretariatIsMinistryResponsibility` | `20080605` / `20080605` | `206703` / `206224` | Determine actual absence, inability and functions. |
| P-13.1, s. 303.8 | Two-year term cap, renewal and holdover. `withinMemberTermCap`, `councilMemberTermRenewable`, `memberRemainsAtEndOfTerm` | `20080605` / `20080605` | `206704` / `206225` | Establish calendar dates, renewal and new appointments. |
| P-13.1, s. 303.9 | Three consecutive absences and replacement for the unexpired term. `vacancyFromAbsences`, `compliantVacancyReplacement` | `20080605` / `20080605` | `206705` / `206226` | Verify attendance history, vacancy, and adapted appointment process. |
| P-13.1, s. 303.10 | At least three meetings annually inside Québec. `compliantMeetingSchedule` | `20080605` / `20080605` | `206706` / `206227` | Verify dates, location and reporting year. |
| P-13.1, s. 303.11 | Continuing majority quorum with chair or vice-chair, majority decisions, casting vote and recorded dissent. `quorumThroughoutMeeting`, `majorityOfVotingMembersPresent`, `chairMayCastTieBreakingVote`, `dissentRecordedWhenRequired` | `20080605` / `20080605` | `206707` / `206228` | Verify attendance, eligible voters, ties and minutes. |
| P-13.1, s. 303.12 | Authority for internal bylaws. `councilMayMakeBylaw` | `20080605` / `20080605` | `206708` / `206229` | Determine subject and actual adoption. |
| P-13.1, s. 303.13 | Unpaid membership and organization-paid participation costs. `councilMembershipRemunerated`, `representedOrganizationMustPay` | `20080605` / `20080605` | `206709` / `206230` | Determine actual participation costs and representative relationship. |

## Verification

[Lean model](../../QuebecLaw/Police/PoliceServicesCouncil.lean) · [Checked examples](../../QuebecLaw/Police/PoliceServicesCouncilExamples.lean)

The examples check the sum of the prescribed seats, exclusion of Ministry votes, chair alternation, holdover, vacancies, quorum, and the majority rule. Meeting predicates use classified attendance counts, eligible votes, and date facts. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/P-13.1#se:290) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/P-13.1#se:290)
