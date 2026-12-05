#!/usr/bin/env sh

# Build PDF files for each Markdown file in the content directory
# and place them in the output directory.

################################################################################
## Include functions
################################################################################
. Scripts/functions.sh


################################################################################
## Parse arguments
################################################################################

PROFILE=""
COVER_LETTER=""
for arg in "$@"; do
  case $arg in
    --profile=*) PROFILE="${arg#*=}" ;;
    --letter=*) COVER_LETTER="${arg#*=}" ;;
  esac
done


################################################################################
## Variables
################################################################################

# Get current date in format DD.MM.YYYY
document_date=$(date +%d.%m.%Y)

# Get current year in format YYYY
document_date_year=$(date +%Y)

# Get latest git tag
document_git_tag=$(git describe --tags --abbrev=0)

# Load dot env file with variables
if [ $CI ]; then
  dontenv .env
else
  set -a
  source .env
  set +a
fi

# Load profile-specific env overrides if a profile is set
if [ -n "$PROFILE" ] && [ -f ".env.${PROFILE}" ]; then
  set -a
  . "./.env.${PROFILE}"
  set +a
fi

# Load local application settings (gitignored)
if [ -f "Content/Application/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  . ./Content/Application/.env
  set +a
fi

# Profile suffix for output filenames (empty for default profile)
PROFILE_SUFFIX=""
if [ -n "$PROFILE" ]; then
  PROFILE_SUFFIX="-${PROFILE}"
fi

# Cover letter (local only, optional)
LETTER_ACTIVE=0
LETTER_FILE=""
LETTER_SUFFIX=""
if [ -n "$COVER_LETTER" ]; then
  LETTER_FILE="Content/Application/${COVER_LETTER}.md"
  if [ -f "$LETTER_FILE" ]; then
    LETTER_ACTIVE=1
    LETTER_COMPANY_SLUG=$(sh Scripts/letter-company-slug.sh "$LETTER_FILE" "$COVER_LETTER")
    LETTER_SUFFIX="-${LETTER_COMPANY_SLUG}"
  else
    echo "⚠️\tCover letter \"${COVER_LETTER}\" not found at ${LETTER_FILE} – building without letter"
  fi
fi

RESUME_SUBJECT_LATEX=$(escape_latex_var "$RESUME_SUBJECT")

################################################################################
## Environment specific replacements commands
################################################################################

if [ $CI ]; then
	sedcmd="sed -i"
else
	sedcmd="sed -i ''"
fi

################################################################################
## Requirement
################################################################################

# Check if Docker is installed
if ! [ -x "$(command -v docker)" ]; then
  echo "🚨\tDocker is not installed. Please install Docker!"
  exit 1
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
  echo "🚨\tDocker is not running. Please start Docker!"
  exit 1
fi

# Check if sed is installed
if ! [ -x "$(command -v sed)" ]; then
  echo "🚨\tSed is not installed. Please install Sed!"
  exit 1
fi

# Pull docker image ghcr.io/vergissberlin/pandoc-eisvogel-de from GitHub Container Registry if it doesn't exist
if ! docker image inspect ghcr.io/vergissberlin/pandoc-eisvogel-de > /dev/null 2>&1; then
    echo "👉\tPull docker image ghcr.io/vergissberlin/pandoc-eisvogel-de from GitHub Container Registry"
    docker_pandoc_pull
fi

verify_docker_pandoc


################################################################################
## Prepare
################################################################################

# Create temporary directory (clean slate — avoid stale files from failed builds)
rm -rf Temp
mkdir -p Temp

# Copy non-markdown assets (Media, etc.) from the content directory
cp -R Content/Media Temp/ 2>/dev/null || true

# Optional per-profile file selection (space separated file names, set in .env.<profile>):
#   RESUME_FILES           files to build as single PDFs (default: all Content/*.md)
#   RESUME_COMBINED_FILES  files merged into the combined PDF/EPUB (default: all built files)
file_selected() {
  [ -z "$1" ] && return 0
  case " $1 " in
    *" $2 "*) return 0 ;;
  esac
  return 1
}

# Copy markdown files: use profile override if available, else default
for file in Content/*.md; do
  fname=$(basename "$file")
  if ! file_selected "$RESUME_FILES" "$fname"; then
    continue
  fi
  if [ -n "$PROFILE" ] && [ -f "Content/Profiles/${PROFILE}/${fname}" ]; then
    cp "Content/Profiles/${PROFILE}/${fname}" Temp/
  else
    cp "$file" Temp/
  fi
done

# Create the output directory if it doesn't exist and delete all files in it
mkdir -p Results
rm -rf Results/*


################################################################################
## Modifier
################################################################################

# Replace some characters in the Markdown files which are not supported by Pandoc
# and place the modified files in the temporary directory
echo "✅\tFilter and replace characters in Markdown files"
for file in Temp/*.md; do
    sh Scripts/filter.sh ${file}
    sh Scripts/replace.sh ${file}
done

# Delete files in temporary directory which are not Markdown files
find Temp -type f -name '*.md"' -delete

# Prepare optional cover letter (local Content/Application/ folder)
if [ "$LETTER_ACTIVE" -eq 1 ]; then
  echo "✅\tPrepare cover letter \"${COVER_LETTER}\""
  cp "$LETTER_FILE" Temp/letter.md
  sh Scripts/filter.sh Temp/letter.md
  sh Scripts/replace.sh Temp/letter.md
fi

################################################################################
## Generate Multiple Documents
################################################################################

## Generate separate PDF files for each Markdown file in the content directory
echo "\n✅\tGenerate PDF for each file"

# Generate PDF files (content sections only, not cover letter)
for file in Temp/[0-9]*.md; do
  # Check if $file is a file
  if [ -f "$file" ]; then
    # Get the filename without the extension
    filename=$(basename -- "$file")
    filename="${filename%.*}"
    # Strip leading numbers and following dash from filename
    filename=$(echo $filename | sed 's/^[0-9]-*//')

    # Get the headline from the Markdown file
    title=$(grep -m 1 '^# ' $file | sed 's/# //')

    echo "👉\tBuild single PDF for \"${title}\""
    docker_pandoc_run ${file} \
      -o Results/${RESUME_FILENAME}${PROFILE_SUFFIX}-${filename}-${document_git_tag}.pdf \
      --defaults Template/Config/defaults-pdf-single.yml \
      --metadata-file Template/Config/metadata-pdf.yml \
      -V title="${title}" \
      -V author="${RESUME_AUTHOR}" \
      -V subject="${RESUME_SUBJECT_LATEX}" \
      -V footer-center="v$document_git_tag" \
      -V date="$document_date";
  fi
done

################################################################################
## Generate PDF with combined content
################################################################################

echo "\n✅\tGenerate PDF with combined content"

# Combine content Markdown files into a single file (exclude cover letter)
echo "👉\tCombine all Markdown files into a single Markdown file"
: > Temp/combined.md
for file in Temp/[0-9]*.md; do
  if file_selected "$RESUME_COMBINED_FILES" "$(basename "$file")"; then
    cat "$file" >> Temp/combined.md
  fi
done

# Deduplicate reference link definitions (e.g. [kieksme]: … repeated per section)
awk '/^\[[^]]+\]: / {
  key = $0
  sub(/^\[/, "", key)
  sub(/\]:.*/, "", key)
  if (key in seen) next
  seen[key] = 1
}
{ print }' Temp/combined.md > Temp/combined-deduped.md
mv Temp/combined-deduped.md Temp/combined.md

# Filter only — per-file replace.sh already ran (re-running would double-prefix Media paths)
echo "👉\tFilter characters in single Markdown file"
sh Scripts/filter.sh Temp/combined.md

# Use profile-specific PDF defaults if available, else fall back to default
DEFAULTS_PDF="Template/Config/defaults-pdf.yml"
if [ -n "$PROFILE" ] && [ -f "Template/Config/defaults-pdf-${PROFILE}.yml" ]; then
  DEFAULTS_PDF="Template/Config/defaults-pdf-${PROFILE}.yml"
fi

RESUME_PDF_OUTPUT="Results/resume-${RESUME_FILENAME}${PROFILE_SUFFIX}${LETTER_SUFFIX}-${document_git_tag}.pdf"
RESUME_PDF_TEMP="Temp/resume-full.pdf"

# Application builds with a cover letter skip the PDF table of contents
PDF_DEFAULTS_EXTRA=""
if [ "$LETTER_ACTIVE" -eq 1 ]; then
  printf '%s\n' 'toc: false' > Temp/defaults-no-toc.yml
  PDF_DEFAULTS_EXTRA="--defaults Temp/defaults-no-toc.yml"
fi

# EPUB source: optionally prepend cover letter body after the cover image
EPUB_SOURCE="Temp/combined.md"
if [ "$LETTER_ACTIVE" -eq 1 ]; then
  awk 'BEGIN{fm=0} /^---$/{fm++; next} fm>=2{print}' Temp/letter.md > Temp/letter-body.md
  printf '%s\n\n' "# Anschreiben" > Temp/letter-epub.md
  cat Temp/letter-body.md >> Temp/letter-epub.md
  cat Temp/letter-epub.md Temp/combined.md > Temp/combined-with-letter.md
  EPUB_SOURCE="Temp/combined-with-letter.md"
fi

# Generate a single PDF file from all Markdown files in the content directory
echo "👉\tGenerate PDF for all files"
if [ "$LETTER_ACTIVE" -eq 1 ]; then
  echo "👉\tOmit table of contents (cover letter build)"
fi
# shellcheck disable=SC2086
docker_pandoc_run -i \
  -o ${RESUME_PDF_TEMP} \
  --defaults ${DEFAULTS_PDF} \
  ${PDF_DEFAULTS_EXTRA} \
  --metadata-file Template/Config/metadata-pdf.yml \
  -V title="${RESUME_NAME}" \
  -V subtitle="${RESUME_SUBJECT_LATEX}" \
  -V subject="${RESUME_SUBJECT_LATEX}" \
  -V lang="de" \
  -V author="${RESUME_AUTHOR}" \
  -V description="Bewerbungsunterlagen von ${RESUME_AUTHOR}" \
  -V footer-center="v$document_git_tag" \
  -V rights="© ${document_date_year} ${RESUME_NAME}, ${RESUME_LICENSE}" \
  -V date="$document_date" \
  Temp/combined.md;

if [ "$LETTER_ACTIVE" -eq 1 ]; then
  echo "👉\tGenerate cover letter PDF (DIN 5008)"
  docker_pandoc_run -i \
    -o Temp/letter.pdf \
    --defaults Template/Config/defaults-letter-pdf.yml \
    Temp/letter.md;

  if [ ! -f Temp/letter.pdf ] || [ ! -f "${RESUME_PDF_TEMP}" ]; then
    echo "🚨\tPDF generation failed – cannot merge cover letter"
    exit 1
  fi

  echo "👉\tMerge cover letter after title page"
  sh Scripts/merge-letter-pdf.sh Temp/resume-full.pdf Temp/letter.pdf "${RESUME_PDF_OUTPUT}"
else
  mv "${RESUME_PDF_TEMP}" "${RESUME_PDF_OUTPUT}"
fi

# Generate a singe epub file from all Markdown files in the content directory
echo "👉\tGenerate EPUB for all files"
docker_pandoc_run -i \
  -o Results/resume-${RESUME_FILENAME}${PROFILE_SUFFIX}${LETTER_SUFFIX}-${document_git_tag}.epub \
  --defaults Template/Config/defaults-epub.yml \
  --metadata-file Template/Config/metadata-epub.yml \
  -V title="${RESUME_NAME}" \
  -V subtitle="Resume ${document_git_tag}" \
  -V subject="${RESUME_SUBJECT}" \
  -V author="Author: ${RESUME_AUTHOR}" \
  -V titlepage-logo="Content/Media/Cover/Cover-IOT.png" \
  -V description="Resume by ${RESUME_AUTHOR}" \
  -V rights="© ${document_date_year} ${RESUME_NAME}, ${RESUME_LICENSE}" \
  -V ibooks.version="$document_git_tag" \
  -V date="$document_date" \
  ${EPUB_SOURCE};


################################################################################
## Clean up
################################################################################

# Remove the temporary directory
rm -rf Temp
