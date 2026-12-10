# Road-user priority and highway restrictions

This topic accounts for 27 numbered archive positions in the *Highway Safety Code* (CQLR, c. C-24.2), positions 659–685 and sections 404–422 including inserts. Both archived editions agree on codes and version dates, and neither marks a provision as awaiting commencement. Section 418’s archive annotation identifies Ministerial Order 2026-01 of February 10, 2026, published at 158 G.O. 2, 851 in French and 158 G.O. 2, 583 in English. The Lean model takes the applicability of any such order as an input. Legal review remains pending.

- [Lean model](../../QuebecLaw/HighwaySafety/RoadUsersAndVisibility.lean)
- [Checked examples](../../QuebecLaw/HighwaySafety/RoadUsersAndVisibilityExamples.lean)
- [Official French source](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-24.2#se:404)
- [Official English source](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-24.2#se:404)

| Provision | Status and modeled scope | XML date-eev (FR / EN) | XML full-id (FR / EN) | Remaining work |
| --- | --- | --- | --- | --- |
| C-24.2, s. 404 | Partial model. Driver or cyclist leaving private property must yield to moving vehicles and pedestrians on the public highway. | `20180418` / `20180418` | `8503` / `7366` | Verify location and protected road user. |
| C-24.2, s. 405 | Partial model. Driver or cyclist entering private property from the highway must yield to road vehicles, cyclists and pedestrians moving on it. | `20180418` / `20180418` | `8504` / `7367` | Verify intended manoeuvre, highway status and priority. |
| C-24.2, s. 406 | Partial model. Emergency vehicle with operating lights or audible signal triggers yielding, speed reduction, keeping right where practicable and stopping if needed. | `20180418` / `20180418` | `8505` / `7368` | Verify activation and practicable response. |
| C-24.2, s. 406.1 | Partial model. Move-over triggers, adjacent or shoulder branch with directional exception, and adjacent lane response. | `20120805` / `20120805` | `9118` / `7981` | Model the full sequence for same-lane stops, opposing traffic and activated arrow direction. |
| C-24.2, s. 406.2 | Partial model. Lane-change prohibition near or in an intersection, subject to sign and authorized bus exceptions. | `20180518` / `20180518` | `234332` / `234370` | Verify applicable traffic control and distinct safety duty for bus entry. |
| C-24.2, s. 407 | Partial model. Bus signalling re-entry of the affected lane below 70 km/h, and independent section 418.2 context. | `20200419` / `20200419` | `8506` / `7369` | Verify bus’s safe signal timing and adaptations for limited access. |
| C-24.2, s. 408 | Partial model. Yield to pedestrian crossing with the specified pedestrian signal. | `20180418` / `20180418` | `8507` / `7370` | Verify actual phase and crossing. |
| C-24.2, s. 409 | Partial model. Yield to pedestrian facing green at light-controlled intersection. | `20180418` / `20180418` | `8508` / `7371` | Verify applicable signal and intersection. |
| C-24.2, s. 410 | Partial model. Distinguishes motor-vehicle stop duty from cyclist priority at a pedestrian crossing. | `20240601` / `20240601` | `8509` / `7372` | Verify actual entry or demonstrated intention. |
| C-24.2, s. 411 | Partial model. Rail crossing stop when approach indicated, seen or heard; at least five metres from rail. | `20180418` / `20180418` | `8510` / `7373` | Verify signal or perception and physical distance. |
| C-24.2, s. 412 | Partial model. No level crossing entry without clearance beyond it, including where signal permits entry. | `19990401` / `19990401` | `8511` / `7374` | Verify actual adequate space. |
| C-24.2, s. 413 | Partial model. Special level crossing duties for buses, minibuses and qualifying dangerous-goods vehicles, with signed exemption. | `20040506` / `20040506` | `8512` / `7375` | Verify vehicle, applicable safety-mark regulation and confirmed safe departure. |
| C-24.2, s. 414 | Partial model. Gazette order designating crossings exempt under section 413. | `19990401` / `19990401` | `8513` / `7376` | Identify valid order, date and location. |
| C-24.2, s. 415 | Partial model. Entry or exit of limited access highway restricted to designated points. | `19990401` / `19990401` | `8514` / `7377` | Verify highway and its designated entrances and exits. |
| C-24.2, s. 416 | Partial model. No reversing on limited access highways or ramps, subject to section 418.1. | `19990401` / `19990401` | `8515` / `7378` | Verify location and statute-specific exception. |
| C-24.2, s. 417 | Partial model. No unsafe or obstructive reversing at a covered place open to public traffic. | `19990401` / `19990401` | `8516` / `7379` | Verify place classification and traffic conditions. |
| C-24.2, s. 417.1 | Partial model. Tollgate passage barred where the prescribed amount is not deposited. | `20091204` / `20091204` | `8517` / `7380` | Identify valid rate and actual payment. |
| C-24.2, s. 417.2 | Partial model. Partnership toll-road use conditioned on payment of toll and fees. | `20211001` / `20211001` | `9064` / `7927` | Apply P-9.001 to the specific fee and payment facts. |
| C-24.2, s. 418 | Partial model. Shoulder and sidewalk prohibition, necessity, signs and classified legal exceptions. | `20260312` / `20260312` | `8518` / `7381` | Both editions include the Manic-5 suspension annotation under Ministerial Order 2026-01. Verify the order’s temporal and geographic scope and its vehicle-combination conditions before treating it as applicable. |
| C-24.2, s. 418.1 | Partial model. Highway maintenance vehicle may safely operate in listed positions during construction or maintenance. | `20180418` / `20180418` | `8966` / `7829` | Verify eligible vehicle, activity and location. |
| C-24.2, s. 418.2 | Partial model. Bus use of signed limited-access shoulder with driver training and traffic below 50 km/h. | `20200419` / `20200419` | `243844` / `243846` | Verify section designation and training. |
| C-24.2, s. 418.3 | Partial model. Bus speed differential of no more than 20 km/h above adjacent traffic and 50 km/h maximum with roadway return exception. | `20200419` / `20200419` | `243845` / `243847` | Verify both measured speeds, authorized shoulder use and the point of re-entry. |
| C-24.2, s. 419 | Partial model. Weather-related order published in Gazette and defining time, place and covered vehicles. | `19990401` / `19990401` | `8519` / `7382` | Verify qualifying cause and order. |
| C-24.2, s. 420 | Partial model. Peace officer may prohibit access to specified vehicles if emergency justifies it. | `19990401` / `19990401` | `8520` / `7383` | Verify jurisdiction and closure facts. |
| C-24.2, s. 421 | Partial model. Prohibits driving for vehicles, locations and times covered by qualifying measure. | `19990401` / `19990401` | `8521` / `7384` | Verify actual application under section 419 or 420. |
| C-24.2, s. 421.1 | Partial model. Limited crossing route for classified private-use or registration-exempt vehicles and towing or transport for aerial-basket transit. | `20230720` / `20230720` | `8522` / `7385` | Verify overall use prohibition, crossing status, excluded scooter or track configuration and work site. |
| C-24.2, s. 422 | Partial model. Race and wager or stake prohibition, with compliant rally exception. | `20240607` / `20240607` | `8523` / `7386` | Verify prescribed rally standards and offence facts. |
