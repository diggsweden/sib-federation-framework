# sib-federation-framework

Det federationsramverk som tillhandahålls inom ramen för Samordnad identitet och behörighet.

Ramverket publiceras på <https://diggsweden.github.io/sib-federation-framework/>.

## Versioner

| Version | Status | Källfiler | Publicerad |
|---|---|---|---|
| 0.8 | Pilotversion. Texten motsvarar den version som exporterades från Confluence den 14 december 2026. | [`0.8/`](0.8/) | [`docs/0.8/`](docs/0.8/) |
| 1.0 | Under arbete. | – | [`docs/1.0/`](docs/1.0/) |

## Innehåll

- `0.8/` – källfiler i mmark-format, en fil per dokument.
- `docs/` – de publicerade sidorna. GitHub Pages hämtar innehållet härifrån.
- `img/` – logotyper och figurer som kopieras till de publicerade sidorna.
- `mmark/` – beskrivning av mmark-syntaxen.
- `scripts/` – skript som bygger HTML från källfilerna.

## Bygga ett dokument

Bygget kräver Docker.

```sh
sh scripts/tohtml.sh 0.8/sib-ramverk.md -version 0.8 -lang sv \
  -back ./ "Federationsramverket, version 0.8" -nocontact -plain
```

Skriptet lägger den byggda filen i `docs/0.8/`. Valet `-lang sv` anger att dokumentet
är skrivet på svenska, översätter de fasta texterna och behåller tecken som tankstreck
och citattecken som de är skrivna. Valen `-back`, `-nocontact` och `-plain` beskrivs i
`scripts/tohtml.sh -h`. Startsidorna
(`docs/index.html`, `docs/0.8/index.html` och `docs/1.0/index.html`) är skrivna för hand.

I Git Bash på Windows behöver kommandot inledas med `MSYS_NO_PATHCONV=1`.
