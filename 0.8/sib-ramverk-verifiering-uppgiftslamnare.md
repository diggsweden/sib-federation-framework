%%%
title = "Tillämpningskrav och vägledning för verifiering av uppgiftslämnare – version 0.8"
abbrev = "sib-ramverk-verifiering-uppgiftslamnare"
ipr = "none"
workgroup = ""
keyword = ["federationsramverk", "samordnad identitet och behörighet"]
date = 2026-12-14T00:00:00Z

[seriesInfo]
name = "Internet-Draft"
value = "sib-ramverk-verifiering-uppgiftslamnare"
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
  * [1. Krav för verifiering av uppgiftslämnare](#avsnitt-1-krav-for-verifiering-av-uppgiftslamnare)

{mainmatter}

{numbered="false" #avsnitt-syfte-och-tillampning}
# Syfte och tillämpning

Syftet med dessa tillämpningskrav är att säkerställa att metadata som lämnas in vid registrering av tekniska komponenter har lämnats av en identifierad och verifierad uppgiftslämnare med rätt att agera för federationsmedlemmens räkning.

{numbered="false" #avsnitt-vad-andra-parter-kan-forutsatta}
# Vad andra parter kan förutsätta

Registrering enligt dessa krav innebär att anslutningsoperatören intygar att:

1. en identifierad och verifierad uppgiftslämnare har lämnat in uppgifterna
2. uppgiftslämnaren hade rätt att agera för federationsmedlemmens räkning
3. inlämningen är spårbar till en fysisk person
4. metadata innehåller en referens till registreringspolicy-URI:xxxxxx

{numbered="false" #avsnitt-krav-och-vagledning}
# Krav och vägledning

{numbered="false" #avsnitt-1-krav-for-verifiering-av-uppgiftslamnare}
## 1\. Krav för verifiering av uppgiftslämnare

För att registrera enligt behörig teknisk kontakt ska anslutningsoperatören utföra nedanstående verifieringar.

**1.1** verifiera att organisationen är ansluten enligt [Krav vid anslutning av federationmedlemmar](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk-anslutning-federationsmedlemmar.html)

*Vägledning: Kontrollen ska säkerställa att den organisation som uppgifterna avser är ansluten och uppfyller de krav som gäller för registreringen.*

**1.2** identifiera uppgiftslämnaren med stark identifiering, normalt med e-legitimation på minst tillitsnivå 3 eller metod med motsvarande tillförlitlighet, på ett sätt som möjliggör spårbarhet till fysisk person.

*Vägledning: Kontrollen ska säkerställa att uppgiftslämnaren är en identifierad fysisk person och att identifieringen har tillräcklig tillförlitlighet för den aktuella registreringen. Identifieringen ska göra det möjligt att i efterhand spåra vem som lämnat eller ändrat uppgifter.*

**1.3** verifiera att den identifierade uppgiftslämnaren har dokumenterad behörighet att lämna uppgifter för federationsmedlemmens räkning.

*Vägledning: Kontroll sker mot tecknat anslutningsavtal och av federationsmedlemmen registrerade giltiga uppgiftslämnare.*

**1.4** logga inlämningen med uppgift om vem, vad och när.

*Vägledning: Loggningen ska säkerställa spårbarhet i registreringsärendet. Det ska framgå vem som lämnat eller ändrat uppgifter, vad som har gjorts och när det skedde.*

{backmatter}
