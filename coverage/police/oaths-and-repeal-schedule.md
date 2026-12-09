# Police Act schedules

[Police Act](README.md) · [Coverage home](../README.md)

| Schedule | XML identifier | Publisher date FR / EN | Modeled scope or status | Remaining work |
| --- | --- | --- | --- | --- |
| A | `sc-nb:1` | `20100301` / `20100301` | Oath of office, including allegiance, ethical performance and limits on consideration. | Determine facts and applicable authorizing instrument. |
| B | `sc-nb:2` | `20000616` / `20000616` | Oath of discretion and the authorization condition. | Apply the governing disclosure and authorization rules. |
| C | `sc-nb:3` | `20240606` / `20240606` | Prescribed services, committee composition, appointment fallback and recommendations for Sûreté-served territories. | Apply the service regulations and the regional territorial rules. French cites section 80 in the heading, and English cites section 81. |
| D | `sc-nb:4` | `20000616` / `20000616` | Oath on impartial and fair performance and legally permitted compensation. | Apply the oath to covered offices and determine case facts. |
| E | `sc-nb:5` | `20010621` / `20010621` | Published municipality membership for four census metropolitan areas. | Verify historical geographic applicability. |
| F | `sc-nb:6` | `20010621` / `20010621` | Published municipality membership for 25 census agglomerations. The model accepts the three French township and parish labels alongside their English counterparts. | Verify historical geographic applicability. |
| G | `sc-nb:7` | `20010621` / `20010621` | Cumulative service levels, service categories, selected entries and the qualified level 1 investigation rule. | Model the remaining service entries, their qualifiers and applicable regulations. |
| Repeal Schedule | `sc-nb:8` | `20020402` / `20020402` | Repeals chapter 12 of the statutes of 2000 as in force April 1, 2001, except section 358, on commencement of the revised chapter. | Resolve actual commencement under section 9 of chapter R-3. |

- [Oaths and repeal model](../../QuebecLaw/Police/OathsAndRepealSchedule.lean)
- [Oaths and repeal examples](../../QuebecLaw/Police/OathsAndRepealScheduleExamples.lean)
- [Schedule C model](../../QuebecLaw/Police/SureteScheduleServices.lean)
- [Schedule C examples](../../QuebecLaw/Police/SureteScheduleServicesExamples.lean)
- [Schedules E and F model](../../QuebecLaw/Police/CensusAreas.lean)
- [Schedules E and F examples](../../QuebecLaw/Police/CensusAreasExamples.lean)

- [Schedule G model](../../QuebecLaw/Police/PoliceServiceLevels.lean)
- [Schedule G examples](../../QuebecLaw/Police/PoliceServiceLevelsExamples.lean)

Schedule G adds services to the earlier levels. The category headings below agree across both XML editions.

| Level | Categories with added services |
| --- | --- |
| 1 | Policing, investigations, emergency measures, support services |
| 2 | Investigations, emergency measures, support services |
| 3 | Investigations, support services |
| 4 | Investigations, emergency measures, support services |
| 5 | Policing, investigations, emergency measures, support services |
| 6 | Investigations, emergency measures, support services |

Version applicability and legal review remain open.
