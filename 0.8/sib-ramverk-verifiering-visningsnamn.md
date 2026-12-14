%%%
title = "Tillämpningskrav och vägledning för verifiering av visningsnamn – version 0.8"
abbrev = "sib-ramverk-verifiering-visningsnamn"
ipr = "none"
workgroup = ""
keyword = ["federationsramverk", "samordnad identitet och behörighet"]
date = 2026-12-14T00:00:00Z

[seriesInfo]
name = "Internet-Draft"
value = "sib-ramverk-verifiering-visningsnamn"
status = "informational"

[[author]]
initials = "J."
surname = "Tjäder"
fullname = "Johan Tjäder"
organization = "Myndigheten för digital förvaltning (Digg)"
%%%

.# Status

**Status:** v. 0.8 "pilotversion"

* [Syfte och tillämpning](#avsnitt-syfte-och-tillampning)
* [Vad andra parter kan förutsätta](#avsnitt-vad-andra-parter-kan-forutsatta)
* [Krav och vägledning](#avsnitt-krav-och-vagledning)
  * [1. Krav för verifiering av visningsnamn](#avsnitt-1-krav-for-verifiering-av-visningsnamn)

{mainmatter}

{numbered="false" #avsnitt-syfte-och-tillampning}
# Syfte och tillämpning

Syftet med dessa tillämpningskrav är att säkerställa att visningsnamn som publiceras i federationen har en tydlig koppling till den organisation, tjänst eller tekniska komponent som registreringen avser, och inte är vilseledande eller missvisande.

{numbered="false" #avsnitt-vad-andra-parter-kan-forutsatta}
# Vad andra parter kan förutsätta

Registrering enligt dessa krav innebär att anslutningsoperatören intygar att:

1. visningsnamnet har verifierats av en anslutningsoperatör,
2. visningsnamnet är kopplat till registrerad organisation och teknisk komponent,
3. visningsnamnet inte uppenbart har bedömts vara vilseledande eller missvisande.
4. metadata ska innehålla en referens till registreringspolicy-URI:xxxxxx

{numbered="false" #avsnitt-krav-och-vagledning}
# Krav och vägledning

{numbered="false" #avsnitt-1-krav-for-verifiering-av-visningsnamn}
## 1\. Krav för verifiering av visningsnamn

För att registrera ett verifierat visningsnamn ska anslutningsoperatören utföra nedanstående verifieringar. Om kraven inte kan verifieras ska anslutningsoperatören begära komplettering eller neka registrering av visningsnamnet.

**1.1** verifiera att den registrerande organisationen använder eller ansvarar för det aktuella visningsnamnet.

*Vägledning: Kontrollen ska säkerställa att visningsnamnet har en tydlig koppling till den organisation eller komponent som registreringen avser.*

*Om en teknisk komponent driftas eller förvaltas av en leverantör på uppdrag av en annan organisation, får visningsnamnet avse uppdragsgivaren, tjänsten eller komponenten, förutsatt att uppdraget och ansvarsförhållandet kan styrkas.*

*Godtagbara underlag kan exempelvis visa att visningsnamnet är:*

1. *organisationsnamn registrerat av federationsmedlem eller bolag inom samma koncern,*
2. *varumärkesnamn registrerat av federationsmedlem eller bolag inom samma koncern,*
3. *namn som organisationen använder utåt i kommunikation,*
4. *etablerat tjänstenamn, systemnamn eller produktnamn som används av federationsmedlemmen,*
5. *annat namn som organisationen kan visa att den använder eller ansvarar för.*

**1.2** verifiera att visningsnamnet inte uppenbart riskerar att vilseleda eller förväxlas.

*Vägledning: Kontrollen ska säkerställa att visningsnamnet inte uppenbart ger fel bild av vilken organisation, tjänst, funktion eller teknisk komponent som komponenten representerar.*

*Bedömningen ska omfatta hela federationsinfrastrukturen, vilket innebär att visningsnamnet vid användning i flera federationskontexter ska vara tydligt särskiljande.*

{backmatter}
