# 09 – Registration and occupancy

> This document describes how the registration system should deal with the sleeping places. The goal is **the highest possible occupancy** of the centre, with a system that gives the registration coordinator as little work as possible.
>
> Background: see the idea "Show the number of remaining places per category" in [03 – Ideas](03-ideas.md), requirements R8 and R10 in [02 – Goals and requirements](02-goals-and-requirements.md), and "Key requirements for registration" in [04 – Technology and architecture](04-technology-and-architecture.md).
>
> Fields marked *(to be filled in)* still need to be completed with concrete data.

## 1. Why this is complex
Automating registrations is difficult because of a combination of factors:
- **The dormitories are not all the same size.** A dormitory is therefore not a fixed "unit" of places.
- **Men and women sleep separately.** Capacity has to be calculated per gender, both in the dormitories and for the single rooms.
- **Not everyone comes for the whole retreat.** Some people register for part of it (e.g. 5 of the 10 days). A bed can then be occupied for one half of the retreat and free for the other half.
- **The goal is maximum occupancy.** A simple system (e.g. "X places left") can waste places. Example: two people who each come for half of the retreat can share one bed, but only if the system calculates per night.

That is why **design choices** are needed (see 4), and the coordinator must be able to **intervene manually** (see 5).

## 2. Accommodation data
### 2.1 Dormitories
| Dormitory | Number of beds | For men / women / variable | Remarks |
|---|---|---|---|
| *(to be filled in)* | | | |

### 2.2 Single rooms
| | Number of rooms | Remarks |
|---|---|---|
| Men | *(to be filled in)* | |
| Women | *(to be filled in)* | |
| Variable (can be chosen per retreat) | *(to be filled in)* | |

### 2.3 Places not available to participants
E.g. for the teacher, volunteers (veyyavacca), kitchen, translator. *(to be filled in)*

## 3. Rules for the registration system
Rules we want to impose on the system. Examples of possible rules (not yet decided):
- Minimum number of nights to book: *(to be filled in)*
- Allowed arrival and departure days (any day, or only certain days): *(to be filled in)*
- Priority for people who come for the whole retreat (e.g. partial registrations only final from a certain date): *(to be filled in)*
- Single rooms only for certain participants or durations: *(to be filled in)*
- How long a place is held provisionally while awaiting approval or payment: *(to be filled in)*

## 4. Design choices
| # | Choice | Possible options |
|---|---|---|
| K1 | **How does the system calculate capacity?** | a) per category (gender × room type), for the whole retreat · b) per night and per category · c) per bed and per night |
| K2 | **How flexible is the length of a stay?** | a) only the whole retreat · b) fixed blocks (e.g. first half / second half / weekend) · c) free arrival and departure day |
| K3 | **When are beds assigned?** | a) automatically at registration · b) the system only counts places, the coordinator assigns the beds afterwards |
| K4 | **Are the dormitories fixed per gender?** | a) fixed · b) chosen per retreat, depending on the registrations |
| K5 | **What if a category is full?** | a) waiting list · b) suggest another room type (e.g. dormitory instead of single room) · c) both |
| K6 | **How is occupancy linked to approval (R10)?** | a) place provisionally reserved at registration · b) place only reserved after approval or payment |

These choices are linked to the choice of registration plugin (see [04 – Technology and architecture](04-technology-and-architecture.md)): not every plugin can calculate per night or per bed. Decisions go into [05 – Decisions](05-decisions.md).

## 5. Manual intervention
Even when the system works, the coordinator must be able to intervene as registrations come in, for example:
- see an overview of occupancy **per night**, per dormitory and per gender;
- move participants to another bed, another dormitory or another room type;
- temporarily adjust capacity (e.g. an extra mattress, or block a bed);
- assign a dormitory to men or women for a retreat;
- manually confirm someone from the waiting list;
- exceptionally ignore a rule from 3 for one participant.

## 6. Current procedure (today)
> **Draft version.** Quickly noted by LH; will be clarified and completed later.

This is how the registration coordinator processes a registration today:

**A. New registration received (Google Forms)**
1. An **e-mail** arrives from Google Forms: a new form has been submitted.
2. Open the form in Google Forms, go to the **Réponses** (Responses) tab and click **Open in Sheets**.
3. In the linked Google Sheet, each registration is on its own **row**.
4. **Copy all the rows** from the sheet.

**B. Transferring to the "Tableau de Pascal"**

5. Open the **"Tableau de Pascal"** (spreadsheet made in OpenOffice / LibreOffice Calc) and **enable the macros**.
6. Open the **Formulaire des méditants** tab.
7. **Clear everything** below the **Effacer** marker.
8. **Paste** all the rows copied from the Google Sheet.
9. Click the **Transfer** button:
   - next to **Bénévoles** → for the volunteers;
   - next to **Méditants** → for the meditators.

**C. Finishing**

10. In the **Participants** tab, manually choose the **room type (CH)** for each participant.
11. Open the **Caisse** (cash) tab. *(rest to be filled in)*

**Still to be clarified**
- Are **all** rows copied every time (including those already processed), or only the new ones?
- What exactly happens with "Transfer"? Are duplicate registrations detected?
- What exactly does "CH" mean (chambre = room type?) and which values are possible?
- What happens in the **Caisse** tab, and which steps follow (confirmation to the participant, payment, bed allocation)?
- Is there one Google Form (and one sheet) per retreat, or one for everything?

## 7. Open questions
1. How are beds allocated today in the "Tableau de Pascal"? What works well and what doesn't?
2. How often do partial registrations occur, and for what length of stay usually?
3. Does it happen that a dormitory switches from men to women (or vice versa) depending on the registrations?
4. How many beds are needed on average for the teacher and the volunteers?

## 8. Sources
- Idea by Laurent (A-14d) and comment by LH in [03 – Ideas](03-ideas.md).
- The "Tableau de Pascal" (still to be consulted, see [06 – Open questions](06-open-questions.md), question 9).
