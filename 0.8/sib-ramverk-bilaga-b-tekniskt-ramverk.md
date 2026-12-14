%%%
title = "Bilaga B — Tekniskt ramverk – version 0.8"
abbrev = "sib-ramverk-bilaga-b-tekniskt-ramverk"
ipr = "none"
workgroup = ""
keyword = ["federationsramverk", "samordnad identitet och behörighet"]
date = 2026-12-14T00:00:00Z

[seriesInfo]
name = "Internet-Draft"
value = "sib-ramverk-bilaga-b-tekniskt-ramverk"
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
* [2. Federationsplattformens tekniska specifikationer och profiler](#avsnitt-2-federationsplattformens-tekniska-specifikationer-och-profiler)
* [3. Tekniska specifikationer för autentisering och auktorisation i digital samverkan](#avsnitt-3-tekniska-specifikationer-for-autentisering-och-auktorisation-i-digital-samverkan)
* [4. Öppen källkod och referensimplementationer är informativa och utgör inte bindande krav.](#avsnitt-4-oppen-kallkod-och-referensimplementationer-ar-informativa-och-utgor-inte-bindande-krav)
* [5. Uppdatering](#avsnitt-5-uppdatering)

{mainmatter}

{numbered="false" #avsnitt-1-inledning}
# 1\. Inledning

Denna bilaga anger uttömmande vilka tekniska specifikationer och profiler som är bindande inom federationsplattformen. Samtliga hänvisningar är statiska och versionsbestämda. Ändring hos extern utgivare medför inte i sig ändring i federationsregelverket, ny version blir bindande först efter uttryckligt beslut av ledningsaktören och uppdatering av denna bilaga i enlighet med [Bilaga C — Förändringspolicy för federationsramverket](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk-bilaga-c-forandringspolicy.html).

{numbered="false" #avsnitt-2-federationsplattformens-tekniska-specifikationer-och-profiler}
# 2\. Federationsplattformens tekniska specifikationer och profiler

| Namn | Används till | Version (+ status) | Publiceringsplats | Dokumentägare |
|---|---|---|---|---|
| Swedish OpenID Federation Deployment and Interoperability Profile | Profilen anger hur federationens aktörer publicerar, hämtar och verifierar metadata samt hur teknisk tillit etableras med stöd av trust anchors, entity statements och trust chains. | 1.0 (Draft) | [https://www.oidc.se/specifications/drafts/swedish-openid-federation-profile-draft.html](https://www.oidc.se/specifications/drafts/swedish-openid-federation-profile-draft.html) | Digg - samordnad identitet och behörighet |
| OpenID Federation Organization Identifier Metadata Parameter | Anger hur en teknisk komponent kopplas till en organisation genom en standardiserad organisationsidentifierare i federationens metadata. | 1.0 (Draft) | [OpenID Federation Organization Identifier Metadata Parameter 1.0 - draft 01](https://www.oidc.se/openid-federation-organization-identifier/main.html) | Digg - samordnad identitet och behörighet |
| OpenId Federation Registration Policy | Anger hur tillämpningskrav för registrering deklareras i metadata så att andra parter kan verifiera vilka registreringskrav som har tillämpats för en teknisk komponent. | 1.0 (Draft) | [OpenID Federation Registration Policy 1.0 - draft 01](https://www.oidc.se/openid-federation-registration-policy/main.html) | Digg - samordnad identitet och behörighet |

{numbered="false" #avsnitt-3-tekniska-specifikationer-for-autentisering-och-auktorisation-i-digital-samverkan}
# 3\. Tekniska specifikationer för autentisering och auktorisation i digital samverkan

| Namn | Används till | Version | Publiceringsplats | Dokumentägare |
|---|---|---|---|---|
| The Swedish OpenID Connect Profile | Detta är den svenska profilen för OpenID Connect. Profilen anger hur OpenID Connect används för autentisering och identitetsintyg i svensk kontext. | 1.0 | [https://www.oidc.se/specifications/swedish-oidc-profile-1\_0.html](https://www.oidc.se/specifications/swedish-oidc-profile-1_0.html) | Swedish OpenID Connect Working Group |
| Claims and Scopes Specification for the Swedish OpenID Connect Profile | Specifikationen anger claims och scopes för den svenska OpenID Connect-profilen. Den används för att skapa en gemensam semantik för de uppgifter som begärs, lämnas ut och tolkas i OIDC-baserade flöden | 1.0 | [https://www.oidc.se/specifications/swedish-oidc-claims-specification-1\_0.html](https://www.oidc.se/specifications/swedish-oidc-claims-specification-1_0.html) | Swedish OpenID Connect Working Group |
| Authentication Request Parameter Extensions for the Swedish OpenID Connect Profile | Specifikationen anger svenska tilläggsparametrar för OpenID Connect-autentiseringsbegäran. Den används när en förlitande part behöver uttrycka särskilda krav för autentiseringen. | 1.1 | [https://www.oidc.se/specifications/request-parameter-extensions-1\_1.html](https://www.oidc.se/specifications/request-parameter-extensions-1_1.html) | Swedish OpenID Connect Working Group |
| Signature Extension for OpenID Connect | Specifikationen anger hur OpenID Connect kan användas som stöd för elektronisk underskrift. Den används när en OIDC-baserad identitets- eller autentiseringsprocess behöver kopplas till en signeringsbegäran. | 1.1 | [https://www.oidc.se/specifications/oidc-signature-extension-1\_1.html](https://www.oidc.se/specifications/oidc-signature-extension-1_1.html) | Swedish OpenID Connect Working Group |
| OpenID Connect Profile for Sweden Connect | Profilen bygger vidare på den svenska OpenID Connect-profilen och anger kompletterande krav för säkerhet och interoperabilitet. | 1.0 | [OpenID Connect Profile for Sweden Connect](https://docs.swedenconnect.se/technical-framework/latest/OpenID_Connect_Profile_for_Sweden_Connect.html) | Myndigheten för digital förvaltning |
| Ena OAuth 2.0 Profile Interoperability Profile | Profilen för OAuth 2.0 används inom Ena och i lösningar som samverkar med stöd av federationsplattformen. Profilen anger säkerhets- och interoperabilitetskrav för klienter, auktorisationsservrar och skyddade resurser vid åtkomst till API:er. | 1.0 (Draft) | [https://ena-infrastructure.github.io/specifications/ena-oauth2-profile.html](https://ena-infrastructure.github.io/specifications/ena-oauth2-profile.html) | Myndigheten för digital förvaltning |
| Ena OAuth 2.0 Token Exchange Profile for Chaining Identity and Authorization | Profil anger hur OAuth 2.0 Token Exchange används för kedjade tjänste- och API-anrop i. Den används när identitets- och behörighets attribut behöver föras vidare eller härledas mellan flera tjänster. | 1.0 (Draft) | [https://ena-infrastructure.github.io/specifications/ena-oauth2-chaining.html](https://ena-infrastructure.github.io/specifications/ena-oauth2-chaining.html) | Myndigheten för digital förvaltning |

{numbered="false" #avsnitt-4-oppen-kallkod-och-referensimplementationer-ar-informativa-och-utgor-inte-bindande-krav}
# 4\. Öppen källkod och referensimplementationer är informativa och utgör inte bindande krav.

| Repository | Används till | Innehåll | Publiceringsplats |
|---|---|---|---|
| swedenconnect/openid-federation-commons | Innehåller gemensamma komponenter för OpenID Federation. Det kan användas som stöd vid implementation av metadata, entity statements, trust chains och verifiering av federationsinformation. | Baskomponenter | [https://github.com/swedenconnect/openid-federation-commons](https://github.com/swedenconnect/openid-federation-commons) |
| swedenconnect/openid-federation-services | Innehåller tjänstekomponenter för OpenID Federation. Det kan användas som stöd vid implementation eller analys av federationstjänster, metadatahantering och tillitsfunktioner. | Federationstjänster | [https://github.com/swedenconnect/openid-federation-services](https://github.com/swedenconnect/openid-federation-services) |
| swedenconnect/openid-federation-tooling | Innehåller verktyg för OpenID Federation. Det kan användas som stöd vid test, felsökning och validering av metadata, entity statements och trust chains. | Stödverktyg | [https://github.com/swedenconnect/openid-federation-tooling](https://github.com/swedenconnect/openid-federation-tooling) |

{numbered="false" #avsnitt-5-uppdatering}
# 5\. Uppdatering

Uppdatering av denna bilaga sker i enlighet med [Bilaga C — Förändringspolicy för federationsramverket](https://diggsweden.github.io/sib-federation-framework/0.8/sib-ramverk-bilaga-c-forandringspolicy.html). Uppdatering av versionsreferenser som medför nya eller skärpta krav på befintliga anslutna parter klassificeras som minst en väsentlig ändring.

{backmatter}
