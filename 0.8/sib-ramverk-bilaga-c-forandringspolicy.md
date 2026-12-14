%%%
title = "Bilaga C — Förändringspolicy för federationsramverket – version 0.8"
abbrev = "sib-ramverk-bilaga-c-forandringspolicy"
ipr = "none"
workgroup = ""
keyword = ["federationsramverk", "samordnad identitet och behörighet"]
date = 2026-12-14T00:00:00Z

[seriesInfo]
name = "Internet-Draft"
value = "sib-ramverk-bilaga-c-forandringspolicy"
status = "informational"

[[author]]
initials = "J."
surname = "Tjäder"
fullname = "Johan Tjäder"
organization = "Myndigheten för digital förvaltning (Digg)"
%%%

.# Status

**Status:** v. 0.8 "pilotversion"

I denna bilaga:

* [1. Inledning](#avsnitt-1-inledning)
* [2. Ändringskompetens](#avsnitt-2-andringskompetens)
* [3. Klassificering av ändringar](#avsnitt-3-klassificering-av-andringar)
* [4. Samråd](#avsnitt-4-samrad)
* [5. Avisering](#avsnitt-5-avisering)
* [6. Anpassningstider](#avsnitt-6-anpassningstider)
* [7. Övergångsperiod](#avsnitt-7-overgangsperiod)
* [8. Brådskande ändringar](#avsnitt-8-bradskande-andringar)
* [9. Uppsägningsrätt vid väsentlig ändring](#avsnitt-9-uppsagningsratt-vid-vasentlig-andring)
* [10. Rättsverkan](#avsnitt-10-rattsverkan)
* [11. Dokumentation och spårbarhet](#avsnitt-11-dokumentation-och-sparbarhet)

{mainmatter}

{numbered="false" #avsnitt-1-inledning}
# 1\. Inledning

Denna bilaga reglerar hur förändringar i Federationsramverket kommuniceras, beslutas, införs och hanteras. Syftet är att säkerställa ordnad, förutsägbar och spårbar förändring som upprätthåller tillit för redan anslutna parter.

{numbered="false" #avsnitt-2-andringskompetens}
# 2\. Ändringskompetens

**2.1** Ledningsaktören beslutar om ändring av Federationsramverket (villkorsbilagor, krav, tekniska specifikationer).

**2.2** Federationsoperatören fastställer Federationsregelverket inom de ramar plattformen anger,

**2.3** Ändringar i Federationsregelverk får inte ändra definitioner, sänka tillitsnivån eller strida mot Federationsramverket. Om ett Federationsregelverk behöver avvika från Federationsramverket får avvikelsen endast göras om den uttryckligen är tillåten enligt Federationsramverket, dokumenteras, motiveras, konsekvensbedöms och godkänns av ledningsaktören innan den införs.

**2.4** Anslutningsoperatör får inte ensidigt ändra villkorsbilagor, krav eller bindande tekniska specifikationer inom ramen för ett Federationsregelverk.

{numbered="false" #avsnitt-3-klassificering-av-andringar}
# 3\. Klassificering av ändringar

**3.1 Mindre ändring**: Ändring som inte i sak skärper parts åtaganden, påverkar etablerad tillit eller kräver teknisk eller organisatorisk anpassning hos anslutna parter.\
*Exempel: redaktionella korrigeringar, språkliga förtydliganden, tillägg av informativa vägledningar, korrigering av felaktiga hänvisningar.*

**3.2 Väsentlig ändring**: Ändring som inför nya krav, skärper befintliga krav, påverkar interoperabilitet mellan federationskontexter, förändrar ansvarsfördelning, eller kräver teknisk eller organisatorisk anpassning hos anslutna parter.\
*Exempel: nya obligatoriska krav i villkorsbilagor, ändrade metadata-krav, nya eller ändrade tekniska profiler som kräver anpassning, ändrade tillämpningskrav, nya komponentkrav, ändrade ansvarsbestämmelser.*

**3.3 Brådskande ändring**: Ändring som krävs för att hantera allvarlig säkerhetsrisk, uppfylla tvingande rätt eller följa myndighetsbeslut, och som inte kan avvakta normal ändringsprocess. Brådskande ändring ska motiveras och följas upp med en efterhandsprocess så snart situationen medger det.

{numbered="false" #avsnitt-4-samrad}
# 4\. Samråd

**4.1** Före väsentlig ändring ska ledningsaktören genomföra dokumenterat samråd med berörda federationsoperatörer och, när det är relevant, anslutningsoperatörer.

**4.2** Samrådstiden ska vara skälig i förhållande till ändringens komplexitet och konsekvenser.

{numbered="false" #avsnitt-5-avisering}
# 5\. Avisering

**5.1** Beslutad ändring ska publiceras på fastställt publiceringsställe och avisering ska skickas till utsedda kontaktpunkter. Federationsoperatören ansvarar för att vidarebefordra aviseringen till anslutningsoperatörer, som i sin tur ansvarar för att informera federationsmedlemmar.

**5.2** Aviseringen ska minst innehålla:

a) vilken artefakt som ändras,

b) tidigare och ny version,

c) ändringsklass,

d) anpassningstid och ikraftträdandedatum,

e) eventuell övergångsperiod och dess längd,

f) huvudsakliga konsekvenser för befintliga parter,

g) eventuell uppsägningsrätt.

{numbered="false" #avsnitt-6-anpassningstider}
# 6\. Anpassningstider

| Ändringstyp | Anpassningstid (minst) |
|---|---|
| Mindre ändring | TBD |
| Väsentlig ändring | TBD |
| Brådskande ändring | Så lång framförhållning som omständigheterna medger. Omedelbart ikraftträdande får ske när det är nödvändigt för att hantera allvarlig säkerhetsrisk, tvingande rätt eller myndighetsbeslut. |

{numbered="false" #avsnitt-7-overgangsperiod}
# 7\. Övergångsperiod

**7.1** Vid väsentliga ändringar SKA en övergångsperiod tillämpas under vilken både tidigare och ny version av den berörda artefakten kan tillämpas parallellt. Övergångsperiodens längd SKA framgå av aviseringen och SKA vara minst lika lång som anpassningstiden.

**7.2** Under övergångsperioden SKA anslutna parter kunna välja att tillämpa antingen den tidigare eller den nya versionen. Efter övergångsperiodens slut gäller enbart den nya versionen.

{numbered="false" #avsnitt-8-bradskande-andringar}
# 8\. Brådskande ändringar

Vid brådskande ändring kan den normala processen frångås. Ledningsaktören ska utan dröjsmål avisera ändringen, motivera varför den brådskande processen tillämpas och så snart situationen medger genomföra en efterhandsprocess.

{numbered="false" #avsnitt-9-uppsagningsratt-vid-vasentlig-andring}
# 9\. Uppsägningsrätt vid väsentlig ändring

Part som inte accepterar väsentlig ändring har rätt att säga upp sitt avtal inom den frist som anges i aviseringen, dock minst tre (3) månader från den tidpunkt då ändringen aviserades. Uppsägningen befriar inte parten från skyldighet att medverka till ordnad avveckling.

{numbered="false" #avsnitt-10-rattsverkan}
# 10\. Rättsverkan

Senare beslutad och korrekt ikraftträdd bindande artefakt gäller från ikraftträdandet framför äldre motstridig reglering inom samma sakområde, i den utsträckning detta följer av denna förändringspolicy.

{numbered="false" #avsnitt-11-dokumentation-och-sparbarhet}
# 11\. Dokumentation och spårbarhet

Alla förändringar ska dokumenteras med minst: versionsnummer (före och efter), datum för beslut och ikraftträdande, beskrivning, motivering och eventuellt samrådsunderlag.

{backmatter}
