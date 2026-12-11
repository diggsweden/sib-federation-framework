%%%
title = "Grundläggande krav på federationsinfrastrukturtjänster – version 0.8 – platshållare"
abbrev = "sib-ramverk-krav-federationsinfrastrukturtjanster"
ipr = "none"
workgroup = ""
keyword = ["federationsramverk", "samordnad identitet och behörighet"]
date = 2026-12-07T00:00:00Z

[seriesInfo]
name = "Internet-Draft"
value = "sib-ramverk-krav-federationsinfrastrukturtjanster"
status = "informational"

[[author]]
initials = "J."
surname = "Tjäder"
fullname = "Johan Tjäder"
organization = "Myndigheten för digital förvaltning (Digg)"
%%%

.# Sammanfattning

Det här är en platshållare för Grundläggande krav på federationsinfrastrukturtjänster i Federationsramverket, version 0.8 (pilotversion). Platshållaren beskriver vad dokumentet innehåller. Den återger inte dokumentets text och är inte normerande.

.# Diarienummer

\<ÅÅÅÅ-nnnn\>

{mainmatter}

# Vad dokumentet innehåller {#innehall}

Dokumentet anger grundläggande komponentkrav för aktörer som tillhandahåller en anslutningstjänst (Intermediate Entity), en tillitsankartjänst (Trust Anchor) eller en uppslags- och verifieringstjänst (Federation Resolver) inom en federationskontext. Kraven är miniminivåer för komponentens tekniska och organisatoriska egenskaper.

Dokumentet innehåller kraven K1–K13. De är ordnade under rubrikerna betrodda roller och behörigheter, kryptografiskt nyckelmaterial, drift och skydd, teknisk spårbarhet och federationsstruktur.

Kraven är utformade för att kunna verifieras med ett oberoende tredjepartsutlåtande. Dokumentet beskriver granskningsprinciperna, kraven på granskare, utlåtandets form, tidpunkten för granskning och stickprovsbaserad uppföljning. Sist anger dokumentet vad som regleras i tillämpningskraven och i annan ordning.

# Vem dokumentet riktar sig till {#malgrupp}

Dokumentet anger krav på de tjänster som federationsoperatören och anslutningsoperatörerna tillhandahåller. Det beskriver också förutsättningarna för den oberoende part som granskar kraven.

# Hur dokumentet hänger ihop med övriga delar {#sammanhang}

Dokumentet är ett kravdokument i federationsramverket, under rubriken Krav på federationsroller. Det är ett komplement till tillämpningskraven: [Tillämpningskrav vid anslutning av anslutningsoperatörer](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk-anslutning-anslutningsoperatorer.html) och [Tillämpningskrav vid anslutning av federationsmedlemmar](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk-anslutning-federationsmedlemmar.html). Tillämpningskraven anger hur en process, roll eller anslutningssituation genomförs. Det här dokumentet anger miniminivåer för komponentens egenskaper.

Om bestämmelser i ramverkets dokument är motstridiga gäller en tolkningsordning: huvuddokumentet går före bilagorna, och bilagorna går före kravdokumenten. Tolkningsordningen framgår av avsnitt 4.3 i [huvuddokumentet](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk.html).

{backmatter}
