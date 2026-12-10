# Warden-election adaptations and repeal schedules

The January 1, 2026 French and English editions of O-9 contain two paired schedule records. Both have partial models. Schedule I modifies provisions of the *Act respecting elections and referendums in municipalities*, E-2.2, for the warden election under O-9 §210.29.2. The [municipal elections wiki](../municipal-elections/README.md) tracks the base Act. The table maps all 34 schedule items and identifies the selected modeled rules. Consolidated application of each adaptation to the relevant version of E-2.2 and legal review remain open.

[Lean models](../../QuebecLaw/MunicipalTerritory/Schedules.lean) · [Checked examples](../../QuebecLaw/MunicipalTerritory/SchedulesExamples.lean) · [French O-9](https://www.legisquebec.gouv.qc.ca/fr/document/lc/O-9) · [English O-9](https://www.legisquebec.gouv.qc.ca/en/document/cs/O-9) · [English E-2.2](https://www.legisquebec.gouv.qc.ca/en/document/cs/E-2.2)

| Provision | Status | Scope and remaining work | XML code | French ID / date | English ID / date |
| --- | --- | --- | --- | --- | --- |
| O-9, Schedule I | Partial | All adaptations mapped below. Lean covers selected eligibility, official roles, deadlines, reporting, mail voting and simultaneous election gates. Individual electoral dates, protections, duties and legal consequences remain open where stated. | `sc-nb:1` | `98886` / `20240606` | `98406` / `20240606` |
| O-9, Repeal Schedules | Partial | Under R-3 §9, `originalPredecessorSectionRepealed` captures repeal of S.Q. 1988, c. 19 as in force March 1, 1989, except §§264, 265, 290 and 291, upon O-9 coming into force. `updatedPredecessorSection235Repealed` separately captures repeal of §235 as in force March 1, 1997 upon commencement of that update. Calendar dates of the triggers and historical consequences remain open. | `sc-nb:2` | `98407` / `19990401` | `97927` / `19990401` |

## Schedule I adaptation mapping

| Item | E-2.2 destination | Adaptation and modeled scope |
| --- | --- | --- |
| 1 | §55.1 fifth paragraph | Routes the application through the local returning officer who established the competent board. French identifies the precise insertion location within the fifth paragraph; English says “at the end.” |
| 2 | §63(3) | Replaces the officer class with regional and constituent local election officers. |
| 3 | §67 | `wardenCandidacyBar` models disqualification based on local council candidacy or declaration of election within 30 days. French expressly says “30 jours ou moins”; English says “past 30 days.” The model uses the inclusive French wording. |
| 4 | §68 final paragraph | Adds RCM staff composition, including possible other election officers for elections in unorganized territory. |
| 5 | §87 first paragraph | Post-oath listing of regional and constituent local election officers at RCM office as soon as practicable. |
| 6 | §88.1 first paragraph | `electionOfficerProtectedAgainstPenalty` models the protection for good-faith acts in office, including outside the election period. |
| 7 | §101.1 | The regional list is composed of lists by local and, where applicable, unorganized territories. |
| 8 | §103.1 inserted after §103 | Regional returning officer transmits territorial lists and applicable chief electoral officer data to corresponding local returning officers. |
| 9 | §§104 and 105 | `pollingSubdivisionSizeCompliant` models both editions’ 500-elector language. English qualifies the limit with “as far as practicable”; French states the limit without that qualification. Transmission of the subdivided lists to the RCM and their deposit remain open. |
| 10 | §111 first paragraph | Local returning officers establish boards of revisors for their copied lists, and regional returning officer does so for unorganized territory if applicable. |
| 11 | §112 first paragraph | `revisionPlaceNoticeTimely` models the 22-day board place determination and local-to-regional notification deadline. |
| 12 | §113 | `revisionPlaceNoticeTimely` also supplies the 22-day threshold for regional returning officer notice to warden candidates. |
| 13 | §§114 and 118–121 | References to returning officer denote the officer who established the board of revisors. |
| 14 | §122 second and third paragraphs | `localReturningOfficerNoticeTimely` and `revisionPlaceNoticeTimely` capture 44-day local and 22-day candidate notices. Board extension of sitting hours and days and onward notices remain open. |
| 15 | §128 fifth paragraph | Routes notice to the other board through its own returning officer when a different officer established it. |
| 16 | §134.1 second paragraph | Local returning officer transmits applications and documents where they established the board. |
| 17 | §136 third paragraph | Routes notice to the competent board through the returning officer who established it. |
| 18 | §138 | Board decisions go to the establishing officer, local copies go to the RCM, and that officer incorporates changes or prepares an abstract. |
| 19 | §175 third paragraph | Redirects notice to each local returning officer and each warden candidate. |
| 20 | §177 first and third paragraphs | Item 20(1) specifies territorial returning-officer allocation, captured in `pollingReturningOfficer`. Item 20(2) requires local-to-regional and regional-to-candidate notice as soon as practicable. |
| 21 | §182 fourth paragraph | `pollingReturningOfficer` captures the territorial meaning of the returning officer. |
| 22 | §184 | `advancePollListTransmissionsTimely` models four-day local-to-regional and three-day regional-to-candidates deadlines. The poll clerk’s prior transmission and list contents remain external. |
| 23 | §185 second and third paragraphs | Place, adapted counting and substitute appointment rules remain open. `pollingReturningOfficer` captures the territorial allocation. |
| 24 | §186 | Polling stations allocated by subdivision, with multiple stations allowed. The role allocation is captured in `pollingReturningOfficer`; station assignment and notification remain open. |
| 25 | §§187, 190, 198, 200, 203–205, 211, 213.1, 214, 231, 238 and 240 | `pollingReturningOfficer` selects local or regional returning officer according to organized or unorganized territory. |
| 26 | §244 | `localReturningOfficerStatementMedium` captures technological transmission and the paper fallback. Ballot box delivery, designation of recipient and chief electoral officer storage and transmission terms remain open. |
| 26.1 | §247 | `mustUseBallotBoxStatements` captures the sworn declaration grounds for using statements in ballot boxes. Default addition procedure, transmission deadline and adjournment remain open. |
| 26.2 | §249 first paragraph | `section249FirstParagraphDisapplied` captures disapplication for technologically transmitted statements. |
| 27 | §250 first paragraph | Communication through the local returning officer unless the regional officer established the polling station. |
| 28 | §260 second paragraph | Notice copy goes to the chief electoral officer and each constituent local municipality. |
| 29 | §511 first paragraph | Substitutes constituent local municipalities for the references to the RCM and metropolitan community. |
| 30 | §659.2 | Agreement with the Minister and chief electoral officer for pilot projects and testing register-signing or voting methods, including duration and content. |
| 30.1 | §659.4 | `unorganizedTerritoryMailVotingAvailable` models regulatory and resolution prerequisites and elector qualifications. General election and by-election resolution deadlines, authenticated-copy transmission and continued validity remain open. |
| 31 | Direct rule for simultaneous elections | `simultaneousElectionSharedAdministration` models shared officers, dates, hours and locations. The single remuneration rule and the additional half-rate for identified officers remain open. |
