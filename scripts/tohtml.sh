#!/usr/bin/env sh
set -eu

usage() {
  cat <<'EOF'
Usage:
  tohtml.sh <markdown-file> [-draft [TAG] | -release] [-version <v>] [-lang <code>]
            [-back <href> <text>] [-nocontact] [-plain]

Modes:
  -draft [TAG]   Generate draft HTML. Optional TAG defaults to "main".
  -release       Generate release HTML.

Options:
  -version <v>   Place the HTML in docs/<v>/<value>.html at the top of the
                 repository that holds the Markdown file (for example
                 -version 0.8). Overrides the -draft/-release destination.
  -lang <code>   Language of the document. With "sv" the lang attribute is
                 set to "sv", the fixed English texts are translated and
                 xml2rfc keeps dashes, quotes and letters as written.
  -back <href> <text>
                 Add a link back to <href>, labelled <text>, under the logo,
                 for example -back ./ "Federationsramverket, version 0.8".
  -nocontact     Leave the contact section at the end of the document empty.
  -plain         Remove the automatic table captions ("Table 1") and the
                 headings of the notes before the table of contents, for
                 documents whose tables and front matter have no headings.
EOF
}

fail() {
  echo "Error: $*" >&2
  exit 1
}

mode=""
draft_tag="main"
md_file=""
version=""
lang=""
back_href=""
back_text=""
nocontact=""
plain=""

# Parse args (flags may appear before or after the file)
while [ $# -gt 0 ]; do
  case "$1" in
    -draft)
      [ "${mode:-}" = "release" ] && fail "Cannot use -draft and -release at the same time."
      mode="draft"
      shift
      if [ $# -gt 0 ] && [ "${1#-}" = "$1" ]; then
        draft_tag="$1"
        shift
      fi
      ;;
    -release)
      [ "${mode:-}" = "draft" ] && fail "Cannot use -draft and -release at the same time."
      mode="release"
      shift
      ;;
    -version)
      shift
      [ $# -gt 0 ] && [ "${1#-}" = "$1" ] || fail "-version requires a value, e.g. -version 0.8"
      version="$1"
      shift
      ;;
    -lang)
      shift
      [ $# -gt 0 ] && [ "${1#-}" = "$1" ] || fail "-lang requires a value, e.g. -lang sv"
      lang="$1"
      shift
      ;;
    -back)
      shift
      [ $# -gt 1 ] || fail "-back requires a link and a text, e.g. -back ./ \"Start\""
      back_href="$1"
      back_text="$2"
      shift 2
      ;;
    -nocontact)
      nocontact="yes"
      shift
      ;;
    -plain)
      plain="yes"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      fail "Unknown option: $1"
      ;;
    *)
      if [ -z "${md_file:-}" ]; then
        md_file="$1"
        shift
      else
        fail "Unexpected extra argument: $1"
      fi
      ;;
  esac
done

[ -n "${md_file:-}" ] || { usage >&2; exit 1; }
[ -f "$md_file" ] || fail "Markdown file not found: $md_file"

if [ -z "${mode:-}" ]; then
  mode="draft"
  echo "Generating in draft mode"
fi

# Absolute directory of the markdown file (portable)
md_dir=$(CDPATH= cd -- "$(dirname -- "$md_file")" && pwd)
md_base=$(basename -- "$md_file")

# Extract seriesInfo.value in a POSIX-awk compatible way:
# - enter section on [seriesInfo]
# - leave section on next [something]
# - within section, find: value = "..."
series_value=$(
  awk '
    BEGIN { in_series=0 }
    /^[[:space:]]*\[seriesInfo\][[:space:]]*$/ { in_series=1; next }
    in_series && /^[[:space:]]*\[[^]]+\][[:space:]]*$/ { in_series=0 }
    in_series && /^[[:space:]]*value[[:space:]]*=/ {
      line=$0
      sub(/^[[:space:]]*value[[:space:]]*=[[:space:]]*"/, "", line)
      sub(/"[[:space:]]*$/, "", line)
      print line
      exit
    }
  ' "$md_dir/$md_base"
)

[ -n "${series_value:-}" ] || fail "Could not find value = \"...\" under [seriesInfo] in: $md_file"

html_name="${series_value}.html"
xml_name="${series_value}.xml"

# Runs mmark and xml2rfc in the markdown2rfc image.  xml2rfc writes RFCs, which
# must be ASCII: it turns dashes and quotes into ASCII and encodes other
# characters in emphasis, lists, tables and links.  For documents in Swedish
# that conversion is switched off, so that the text is published as written.
build_cmd=$(cat <<'EOF'
mmark "$1" > "$2" || exit 1
python -c '
import sys
from xml2rfc.writers.base import BaseV3Writer
from xml2rfc.writers.preptool import PrepToolWriter
BaseV3Writer.downcode = lambda self, replacements=None: None
PrepToolWriter.check_ascii_text = lambda self, e, p: None
from xml2rfc.run import main
sys.argv = ["xml2rfc", "-p", ".", "--html", sys.argv[1]]
sys.exit(main())
' "$2"
EOF
)

# Run docker from md_dir so the /data mount matches and output files appear there
(
  cd "$md_dir"
  if [ "$lang" = "sv" ]; then
    docker run --rm -v "$(pwd)":/data -w /data --entrypoint sh \
      danielfett/markdown2rfc -c "$build_cmd" sh "$md_base" "$xml_name"
  else
    docker run --rm -v "$(pwd)":/data danielfett/markdown2rfc "$md_base"
  fi
)

html_src="$md_dir/$html_name"
xml_src="$md_dir/$xml_name"

[ -f "$html_src" ] || fail "Expected HTML not found after docker run: $html_src"
[ -f "$xml_src" ] || fail "Expected XML not found after docker run: $xml_src"

# xml2rfc double-encodes numeric character references that markdown2rfc emitted
# for non-ASCII link text (e.g. &amp;#246; → &#246;), producing literal "&#NNN;"
# in the browser.  Decode the six Swedish characters back to single-encoded form.
sed -i.bak \
  -e 's/&amp;#229;/\&#229;/g' \
  -e 's/&amp;#228;/\&#228;/g' \
  -e 's/&amp;#246;/\&#246;/g' \
  -e 's/&amp;#197;/\&#197;/g' \
  -e 's/&amp;#196;/\&#196;/g' \
  -e 's/&amp;#214;/\&#214;/g' \
  "$html_src"
rm -f "$html_src.bak"

# Patch generated HTML based on INSERT:<key> blocks in the Markdown
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
sh "$script_dir/patchhtml.sh" "$md_dir/$md_base" "$html_src"

# Link back to the page that lists the document, placed under the logo
if [ -n "$back_href" ]; then
  awk -v href="$back_href" -v text="$back_text" '
    { print }
    !done && /src="img\/sib.png"/ {
      print "<p style=\"clear: both; margin: 0 0 1em;\"><a href=\"" href "\">&larr; " text "</a></p>"
      done = 1
    }
  ' "$html_src" > "$html_src.tmp" && mv -f "$html_src.tmp" "$html_src"
fi

# Empty the contact section (author addresses) at the end of the document
if [ -n "$nocontact" ]; then
  sed -i.bak '/<address class="vcard">/,/<\/address>/d' "$html_src"
  rm -f "$html_src.bak"
fi

# Remove automatic table captions and the headings of the front notes
if [ -n "$plain" ]; then
  awk '
    /<caption><a href="#table-[0-9]+" class="selfRef">Table [0-9]+<\/a><\/caption>/ { next }
    /<section class="note"/ { in_note = 1 }
    in_note && /<h2[ >]/ { skip = 1 }
    skip { if (/<\/h2>/) { skip = 0; in_note = 0 }; next }
    { print }
  ' "$html_src" > "$html_src.tmp" && mv -f "$html_src.tmp" "$html_src"
fi

# Language-specific post-processing
case "$lang" in
  "") ;;
  sv) sh "$script_dir/lang-sv.sh" "$html_src" ;;
  *) fail "Unsupported language: $lang" ;;
esac

img_dirs=""
if [ -n "$version" ]; then
  # Versioned output goes to docs/<version>/ at the top of the repository
  root_dir=$(cd "$md_dir" && git rev-parse --show-toplevel 2>/dev/null || echo "$md_dir")
  dest_dir="$root_dir/docs/$version"
  dest_file="$html_name"
  img_src="$root_dir/img"
  img_dirs="$dest_dir/img"
elif [ "$mode" = "release" ]; then
  dest_dir="$md_dir/docs"
  dest_file="$html_name"
else
  dest_dir="$md_dir/docs/drafts"
  dest_file="${series_value}-${draft_tag}.html"
fi

mkdir -p "$dest_dir"
mv -f "$html_src" "$dest_dir/$dest_file"
rm -f "$xml_src"

if [ -n "$img_dirs" ]; then
  # Copy all images to the image directory of the version
  if [ -d "$img_src" ]; then
    mkdir -p "$img_dirs"
    cp -R "$img_src/." "$img_dirs/"
  fi
# Copy all images to both release and draft image directories
elif [ -d "$md_dir/img" ]; then
  mkdir -p "$md_dir/docs/img" "$md_dir/docs/drafts/img"
  cp -R "$md_dir/img/." "$md_dir/docs/img/"
  cp -R "$md_dir/img/." "$md_dir/docs/drafts/img/"
fi

echo "HTML placed at: $dest_dir/$dest_file"
