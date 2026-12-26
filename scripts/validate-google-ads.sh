#!/usr/bin/env bash
# Validate Google Ads campaign folders written by marketing-google-ads and
# marketing-google-ads-review.
#
# Usage:
#   scripts/validate-google-ads.sh                 # every campaign in the workspace
#   scripts/validate-google-ads.sh {campaign-dir}  # one campaign
#
# Enforces what a small ad budget depends on: a recorded decision and ceiling, a
# human approval and a tested form before launch, spend under the cap, ad text
# inside Google's limits with a source for every claim, results that add up, a
# strength on every conclusion, and learnings that later runs really use. It reads
# files only and never talks to Google Ads.
#
# Schemas: .agents/skills/marketing-google-ads/references/file-templates.md
#
# Set B2BFORCE_ROOT to validate a workspace other than workspace/ — used by
# scripts/demo-check.sh against the demo firm in examples/.

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

source "${ROOT_DIR}/scripts/lib/workspace.sh"
require_workspace

ADS_ROOT="${WS}/marketing/ads/google"
errors=()
warnings=()

error() {
  errors+=("$1")
}

warn() {
  warnings+=("$1")
}

# --- Small helpers ------------------------------------------------------------

# Frontmatter value without a trailing "# comment", so a file copied from the
# templates does not fail on its own explanations.
fm() {
  frontmatter_value "$1" "$2" | sed -E 's/(^|[[:space:]]+)#.*$//; s/[[:space:]]+$//'
}

# Same for lists: [L01, L02]   # comment
fm_list() {
  fm "$1" "$2" | tr -d '[]"' | tr ',' '\n' | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//' | grep -v '^$' || true
}

# Day number of an ISO date, for differences. Prints nothing for 2026-02-31.
day_number() {
  [[ "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || return 0
  awk -v d="$1" 'BEGIN {
    split(d, p, "-"); y = p[1] + 0; m = p[2] + 0; day = p[3] + 0
    split("31 28 31 30 31 30 31 31 30 31 30 31", len, " ")
    if ((y % 4 == 0 && y % 100 != 0) || y % 400 == 0) len[2] = 29
    if (m < 1 || m > 12 || day < 1 || day > len[m]) exit
    a = int((14 - m) / 12); yy = y + 4800 - a; mm = m + 12 * a - 3
    print day + int((153 * mm + 2) / 5) + 365 * yy + int(yy / 4) - int(yy / 100) + int(yy / 400)
  }'
}

is_date() {
  [[ -n "$(day_number "$1")" ]]
}

# Whole days from the first date to the second.
days_between() {
  echo $(($(day_number "$2") - $(day_number "$1")))
}

is_number() {
  [[ "$1" =~ ^[0-9]+(\.[0-9]+)?$ ]]
}

calc() {
  awk "BEGIN { exit !($1) }"
}

# Characters, not bytes, whatever the locale or awk variant: drop UTF-8
# continuation bytes and count the rest.
char_count() {
  printf '%s' "$1" | LC_ALL=C tr -d '\200-\277' | LC_ALL=C wc -c | tr -d ' '
}

require_keys() {
  local file="$1" key
  shift
  for key in "$@"; do
    if is_empty_value "$(fm "${file}" "${key}")"; then
      error "${file}: missing or empty frontmatter '${key}'"
    fi
  done
}

require_date() {
  local file="$1" key="$2" value
  value="$(fm "${file}" "${key}")"
  if is_empty_value "${value}"; then
    error "${file}: missing or empty frontmatter '${key}'"
  elif ! is_date "${value}"; then
    error "${file}: '${key}' must be a real date YYYY-MM-DD, got '${value}'"
  fi
}

require_number() {
  local file="$1" key="$2" value
  value="$(fm "${file}" "${key}")"
  if is_empty_value "${value}"; then
    error "${file}: missing or empty frontmatter '${key}'"
  elif ! is_number "${value}"; then
    error "${file}: '${key}' must be a plain number, got '${value}'"
  fi
}

# later_than {file} {key-a} {date-a} {key-b} {date-b}: a may not be after b.
not_after() {
  local file="$1" name_a="$2" a="$3" name_b="$4" b="$5"
  if is_date "${a}" && is_date "${b}" && [[ "${a}" > "${b}" ]]; then
    error "${file}: ${name_a} (${a}) is later than ${name_b} (${b})"
  fi
}

require_heading() {
  local file="$1" heading="$2"
  grep -qxE "${heading}[[:space:]]*" "${file}" || error "${file}: missing section '${heading}'"
}

require_filled() {
  local file="$1" heading="$2" why="$3"
  if section_is_empty "${file}" "${heading}"; then
    error "${file}: '## ${heading}' is empty — ${why}"
  fi
}

# Prints the named columns of the first table under a heading, tab-separated, one
# line per data row. An unknown column prints a "!column" line instead.
table_cells() {
  local file="$1" heading="$2"
  shift 2
  local IFS=$'\t'
  awk -v heading="${heading}" -v wanted="$*" '
    function trim(s) { gsub(/^[[:space:]]+|[[:space:]]+$/, "", s); return s }
    BEGIN { n = split(wanted, want, "\t") }
    { line = $0; sub(/[[:space:]]+$/, "", line) }
    line == heading { on = 1; next }
    on && /^#+ / { exit }
    on && /^\|/ {
      sub(/^\|/, "", line); sub(/\|$/, "", line)
      m = split(line, cell, "|")
      rows++
      if (rows == 1) {
        for (i = 1; i <= m; i++) pos[trim(cell[i])] = i
        for (i = 1; i <= n; i++) if (!(want[i] in pos)) { print "!" want[i]; bad = 1 }
        if (bad) exit
        next
      }
      if (rows == 2) next
      out = ""
      for (i = 1; i <= n; i++) {
        v = trim(cell[pos[want[i]]])
        out = out (i > 1 ? "\t" : "") (v == "" ? "—" : v)
      }
      print out
      next
    }
    on && rows > 0 && !/^\|/ { exit }
  ' "${file}"
}

# Fetches a table into $rows. Returns 1, with an error recorded, when the table is
# missing, empty, or lacks a column.
rows=""
load_table() {
  local file="$1" heading="$2"
  rows="$(table_cells "$@")"
  if [[ -z "${rows}" ]]; then
    error "${file}: no table rows under '${heading}'"
    return 1
  fi
  if [[ "${rows}" == "!"* ]]; then
    error "${file}: table under '${heading}' lacks column(s): $(printf '%s' "${rows}" | tr -d '!' | tr '\n' ',' | sed 's/,$//')"
    return 1
  fi
}

normalize_words() {
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | tr -s '[:space:]' ' ' | sed 's/^ //; s/ $//'
}

# Would this negative stop this keyword? Google's rules for negatives: broad = all
# words in any order, phrase = the words in order, exact = nothing else.
negative_blocks() {
  local negative keyword match="$2" word
  negative="$(normalize_words "$1")"
  keyword="$(normalize_words "$3")"
  case "${match}" in
    exact) [[ "${negative}" == "${keyword}" ]] ;;
    phrase) [[ " ${keyword} " == *" ${negative} "* ]] ;;
    broad)
      for word in ${negative}; do
        [[ " ${keyword} " == *" ${word} "* ]] || return 1
      done
      ;;
    *) return 1 ;;
  esac
}

# --- learnings.md -------------------------------------------------------------

learning_ids=""
active_learnings="" # "L01 2026-10-20" per line

check_learnings() {
  local file="$1" id block field status strength
  learning_ids=""
  active_learnings=""
  [[ -f "${file}" ]] || return 0

  learning_ids="$(sed -nE 's/^## (L[0-9]{2,}) — .+$/\1/p' "${file}")"
  local duplicates
  duplicates="$(printf '%s\n' "${learning_ids}" | grep -v '^$' | sort | uniq -d || true)"
  [[ -z "${duplicates}" ]] || error "${file}: learning number used twice: $(echo ${duplicates})"

  if grep -E '^## ' "${file}" | grep -qvE '^## L[0-9]{2,} — .+'; then
    error "${file}: every '## ' heading must look like '## L01 — one sentence'"
  fi

  for id in ${learning_ids}; do
    block="$(awk -v id="${id}" '$0 ~ "^## " id " " { on = 1; next } on && /^## / { exit } on { print }' "${file}")"
    for field in Status Strength Evidence "Applies to" Rule Added; do
      if ! grep -qE "^- ${field}:[[:space:]]*[^[:space:]]" <<<"${block}"; then
        error "${file}: ${id} lacks '- ${field}:'"
      fi
    done
    status="$(sed -nE 's/^- Status:[[:space:]]*([a-z]+).*$/\1/p' <<<"${block}" | head -1)"
    case "${status}" in
      active | superseded | disproved | "") ;;
      *) error "${file}: ${id} has invalid status '${status}' (active | superseded | disproved)" ;;
    esac
    strength="$(sed -nE 's/^- Strength:[[:space:]]*([a-z]+).*$/\1/p' <<<"${block}" | head -1)"
    case "${strength}" in
      direct | weak | moderate | strong | "") ;;
      *) error "${file}: ${id} has invalid strength '${strength}' (direct | weak | moderate | strong)" ;;
    esac
    if [[ "${status}" == "active" ]]; then
      field="$(sed -nE 's/^- Added:[[:space:]]*([0-9-]+).*$/\1/p' <<<"${block}" | head -1)"
      active_learnings="${active_learnings}${id} ${field}"$'\n'
    fi
  done
}

has_learning() {
  grep -qx "$1" <<<"${learning_ids}"
}

# --- campaign.md --------------------------------------------------------------

campaign_decision=""
highest_cpc=""

check_campaign_file() {
  local dir="$1" brand="$2" file="$1/campaign.md" slug value ceiling expected ref path complete="yes"
  slug="$(basename "${dir}")"
  campaign_decision=""
  highest_cpc=""

  if [[ ! -f "${file}" ]]; then
    error "${dir}: missing campaign.md"
    return 0
  fi

  if ! [[ "${slug}" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
    error "${dir}: campaign slug must be kebab-case without '--'"
  fi

  require_keys "${file}" campaign status decision service icp persona
  require_date "${file}" decided
  require_date "${file}" updated
  value="$(fm "${file}" campaign)"
  if [[ -n "${value}" && "${value}" != "${slug}" ]]; then
    error "${file}: campaign '${value}' does not match folder '${slug}'"
  fi

  case "$(fm "${file}" status)" in
    draft | active | paused | ended | "") ;;
    *) error "${file}: invalid status '$(fm "${file}" status)' (draft | active | paused | ended)" ;;
  esac

  campaign_decision="$(fm "${file}" decision)"
  case "${campaign_decision}" in
    go | not_yet | no_go | "") ;;
    *) error "${file}: invalid decision '${campaign_decision}' (go | not_yet | no_go)" ;;
  esac

  for ref in service icp persona; do
    value="$(fm "${file}" "${ref}")"
    is_empty_value "${value}" && continue
    path="$(resolve_ref "${ref}" "${value}" "${brand}" || true)"
    [[ -n "${path}" && -f "${path}" ]] || error "${file}: ${ref} '${value}' has no file at ${path:-?}"
  done

  require_heading "${file}" "## Go / no-go"
  require_filled "${file}" "Go / no-go" "write the inputs, their sources, and the reason"

  [[ "${campaign_decision}" == "go" ]] || return 0

  require_keys "${file}" locations language currency owner
  require_date "${file}" page_checked_at
  value="$(fm "${file}" final_url)"
  if ! [[ "${value}" =~ ^https:// ]]; then
    error "${file}: final_url must be a live https:// page about this service, got '${value}'"
  fi

  for ref in engagement_value gross_margin close_rate acquisition_share \
    max_cost_per_qualified_enquiry expected_cpc enquiry_rate qualified_rate; do
    require_number "${file}" "${ref}"
    is_number "$(fm "${file}" "${ref}")" || complete="no"
  done
  if [[ "${complete}" == "yes" ]]; then
    # Percentages arrive rounded ("a third" = 33), so allow 2%.
    ceiling="$(fm "${file}" max_cost_per_qualified_enquiry)"
    expected="$(awk "BEGIN { printf \"%.2f\", $(fm "${file}" engagement_value) * $(fm "${file}" gross_margin) / 100 * $(fm "${file}" close_rate) / 100 * $(fm "${file}" acquisition_share) / 100 }")"
    if calc "${ceiling} > ${expected} * 1.02 || ${ceiling} < ${expected} * 0.98"; then
      error "${file}: max_cost_per_qualified_enquiry is ${ceiling}, but the inputs give ${expected}"
    fi
    if calc "$(fm "${file}" enquiry_rate) * $(fm "${file}" qualified_rate) == 0"; then
      error "${file}: enquiry_rate and qualified_rate must be above 0"
    else
      expected="$(awk "BEGIN { printf \"%.2f\", $(fm "${file}" expected_cpc) / ($(fm "${file}" enquiry_rate) / 100 * $(fm "${file}" qualified_rate) / 100) }")"
      if calc "${expected} > ${ceiling} * 1.02"; then
        error "${file}: decision is 'go', but the expected cost per qualified enquiry (${expected}) is above the ceiling (${ceiling})"
      fi
      highest_cpc="$(awk "BEGIN { printf \"%.2f\", ${ceiling} * $(fm "${file}" enquiry_rate) / 100 * $(fm "${file}" qualified_rate) / 100 }")"
    fi
  fi

  for ref in "Settings" "Tracking" "Stop conditions"; do
    require_heading "${file}" "## ${ref}"
    require_filled "${file}" "${ref}" "required before any run is approved"
  done
}

# --- keywords.md --------------------------------------------------------------

check_keywords_file() {
  local file="$1/keywords.md" broad_ok="$2" active="" negatives
  local keyword match group intent status negative nmatch reason source
  if [[ ! -f "${file}" ]]; then
    error "$1: missing keywords.md"
    return 0
  fi

  if load_table "${file}" "## Keywords" "Keyword" "Match" "Ad group" "Intent" "Status" "Source" "From"; then
    while IFS=$'\t' read -r keyword match group intent status source _; do
      case "${match}" in
        exact | phrase) ;;
        broad)
          if [[ "${status}" != "paused" && "${broad_ok}" != "yes" ]]; then
            error "${file}: '${keyword}' is a broad keyword in use, but no run uses conversion-based bidding (setup.md, Later options)"
          fi
          ;;
        *) error "${file}: '${keyword}' has invalid match '${match}' (exact | phrase | broad)" ;;
      esac
      case "${intent}" in
        hire | situation | price | compare | problem) ;;
        *) error "${file}: '${keyword}' has invalid intent '${intent}' (hire | situation | price | compare | problem)" ;;
      esac
      case "${status}" in
        active | planned) active="${active}${keyword}"$'\n' ;;
        paused) ;;
        *) error "${file}: '${keyword}' has invalid status '${status}' (planned | active | paused)" ;;
      esac
      [[ "${source}" != "—" ]] || error "${file}: '${keyword}' has no source"
      if [[ "${keyword}" == *[\[\]\"]* ]]; then
        error "${file}: write '${keyword}' without brackets or quotes — the Match column says the type"
      fi
    done <<<"${rows}"
    case "$(fm "$1/campaign.md" status)" in
      paused | ended) ;;
      *) [[ -n "${active}" ]] || error "${file}: no planned or active keyword" ;;
    esac
  fi

  if load_table "${file}" "## Negative keywords" "Negative" "Match" "Reason" "Source"; then
    negatives="${rows}"
    while IFS=$'\t' read -r negative nmatch reason source; do
      negative="${negative//\"/}"
      case "${nmatch}" in
        exact | phrase | broad) ;;
        *) error "${file}: negative '${negative}' has invalid match '${nmatch}'" ;;
      esac
      [[ "${reason}" != "—" ]] || error "${file}: negative '${negative}' has no reason"
      while IFS= read -r keyword; do
        [[ -n "${keyword}" ]] || continue
        if negative_blocks "${negative}" "${nmatch}" "${keyword}"; then
          error "${file}: negative '${negative}' (${nmatch}) blocks the keyword '${keyword}'"
        fi
      done <<<"${active}"
    done <<<"${negatives}"
  fi
}

# --- ads.md -------------------------------------------------------------------

ad_versions=""

# Every number in an ad has to stand in the file it is claimed from.
check_numbers() {
  local file="$1" where="$2" text="$3" source_file="$4" number
  while IFS= read -r number; do
    [[ -n "${number}" ]] || continue
    if ! grep -qE "(^|[^0-9])$(sed 's/\./\\./g' <<<"${number}")([^0-9]|$)" "${source_file}"; then
      error "${file}: ${where}: '${text}' says ${number}, but ${source_file} does not"
    fi
  done < <(grep -oE '[0-9]+([.,][0-9]+)*' <<<"${text}" || true)
}

check_claim() {
  local file="$1" where="$2" text="$3" claim="$4" brand="$5" service_file="$6" slug path name
  if [[ "${claim}" != proof:* ]] &&
    grep -qiE '(^|[^a-z])(best|leading|cheapest|top-rated|number one|no\. ?1|#1)([^a-z]|$)' <<<"${text}"; then
    error "${file}: ${where}: '${text}' is a comparison with others and needs a proof record"
  fi
  case "${claim}" in
    none)
      if [[ "${text}" =~ [0-9] ]]; then
        error "${file}: ${where}: '${text}' contains a number, so its claim source cannot be 'none'"
      fi
      ;;
    service)
      if [[ -f "${service_file}" ]]; then
        check_numbers "${file}" "${where}" "${text}" "${service_file}"
      fi
      ;;
    proof:*)
      slug="$(sed -E 's/^proof:[[:space:]]*//' <<<"${claim}")"
      path="$(resolve_ref proof "${slug}" "${brand}" || true)"
      if [[ -z "${path}" || ! -f "${path}" ]]; then
        error "${file}: ${where}: proof '${slug}' has no record"
        return 0
      fi
      check_numbers "${file}" "${where}" "${text}" "${path}"
      if [[ "$(fm "${path}" usable_publicly)" != "true" ]]; then
        error "${file}: ${where}: proof '${slug}' is not usable_publicly, and an ad is public"
      fi
      if [[ "$(fm "${path}" client_public)" != "true" ]]; then
        name="$(slug_to_regex "$(fm "${path}" client)")"
        if [[ -n "${name}" ]] && grep -qiE "${name}" <<<"${text}"; then
          error "${file}: ${where}: names a client whose record says client_public: false"
        fi
      fi
      ;;
    *) error "${file}: ${where}: '${text}' has claim source '${claim}' (none | service | proof: {slug})" ;;
  esac
}

check_ads_file() {
  local file="$1/ads.md" brand="$2" version field text chars claim kind limit actual
  local headlines descriptions paths sitelink_desc service_file
  ad_versions=""
  service_file="$(resolve_ref service "$(fm "$1/campaign.md" service)" "${brand}" || true)"
  if [[ ! -f "${file}" ]]; then
    error "$1: missing ads.md"
    return 0
  fi

  ad_versions="$(sed -nE 's/^## ([a-z0-9-]+--v[0-9]+)[[:space:]]*$/\1/p' "${file}")"
  if grep -E '^## ' "${file}" | grep -qvE '^## [a-z0-9-]+--v[0-9]+[[:space:]]*$'; then
    error "${file}: every '## ' heading must look like '## {ad-group}--v1'"
  fi
  [[ -n "${ad_versions}" ]] || error "${file}: no ad versions found"

  for version in ${ad_versions}; do
    headlines=0 descriptions=0 paths=0 sitelink_desc=0
    load_table "${file}" "## ${version}" "Field" "Text" "Chars" "Claim source" || continue
    while IFS=$'\t' read -r field text chars claim; do
      kind="$(sed -E 's/[[:space:]]*\(pin [123]\)$//' <<<"${field}")"
      limit=0
      case "${kind}" in
        Headline) limit=30 headlines=$((headlines + 1)) ;;
        Description) limit=90 descriptions=$((descriptions + 1)) ;;
        Path) limit=15 paths=$((paths + 1)) ;;
        Sitelink | Callout | Snippet) limit=25 ;;
        "Sitelink description") limit=35 sitelink_desc=$((sitelink_desc + 1)) ;;
        *) error "${file}: ${version}: unknown field '${field}'" ;;
      esac
      actual="$(char_count "${text}")"
      if [[ "${limit}" -gt 0 && "${actual}" -gt "${limit}" ]]; then
        error "${file}: ${version}: ${kind} is ${actual} characters, limit ${limit}: '${text}'"
      fi
      if [[ "${chars}" != "${actual}" ]]; then
        error "${file}: ${version}: Chars says ${chars}, but the text has ${actual}: '${text}'"
      fi
      check_claim "${file}" "${version}" "${text}" "${claim}" "${brand}" "${service_file}"
    done <<<"${rows}"

    if [[ "${version}" == assets--v* ]]; then
      if [[ $((sitelink_desc % 2)) -ne 0 ]]; then
        error "${file}: ${version}: sitelink descriptions come in pairs"
      fi
      continue
    fi
    if [[ "${headlines}" -lt 3 || "${headlines}" -gt 15 ]]; then
      error "${file}: ${version}: ${headlines} headlines (Google needs 3–15)"
    fi
    if [[ "${descriptions}" -lt 2 || "${descriptions}" -gt 4 ]]; then
      error "${file}: ${version}: ${descriptions} descriptions (Google needs 2–4)"
    fi
    [[ "${paths}" -le 2 ]] || error "${file}: ${version}: ${paths} paths (at most 2)"
  done
}

# --- runs/run-NN--slug.md -----------------------------------------------------

# Adds up one column set of a results table and compares it with the frontmatter.
check_sums() {
  local file="$1" heading="$2" problem key
  shift 2
  for key in impressions clicks spend conversions; do
    is_number "$(fm "${file}" "${key}")" || return 0
  done
  load_table "${file}" "${heading}" "$@" || return 0
  problem="$(awk -F'\t' \
    -v cols="$*" -v count="$#" \
    -v impressions="$(fm "${file}" impressions)" -v clicks="$(fm "${file}" clicks)" \
    -v spend="$(fm "${file}" spend)" -v conversions="$(fm "${file}" conversions)" '
    {
      for (i = 1; i <= count; i++) {
        if ($i !~ /^[0-9]+(\.[0-9]+)?$/) { bad = bad " \"" $i "\""; continue }
        sum[i] += $i
      }
    }
    function check(name, got, want) {
      if (got - want > 0.011 || want - got > 0.011)
        out = out sprintf("%s%s add up to %s, frontmatter says %s", (out == "" ? "" : "; "), name, got, want)
    }
    END {
      if (bad != "") { print "not a plain number:" bad; exit }
      check("impressions", sum[1], impressions)
      check("clicks", sum[2], clicks)
      check("cost", sum[3], spend)
      if (count > 3) check("conversions", sum[4], conversions)
      print out
    }' <<<"${rows}")"
  [[ -z "${problem}" ]] || error "${file}: '${heading}': ${problem}"
}

check_run_file() {
  local file="$1" slug="$2" number="$3" is_last="$4" has_history="$5"
  local value status change budget_type cap spend launched approved approver ended decision
  local item total qualified strength conclusion evidence learning checked
  local requires_prelaunch="yes" planned_end months events added

  require_keys "${file}" run campaign status change
  value="$(fm "${file}" run)"
  [[ "${value}" == "${number}" ]] || error "${file}: run '${value}' does not match the filename (${number})"
  value="$(fm "${file}" campaign)"
  [[ "${value}" == "${slug}" ]] || error "${file}: campaign '${value}' does not match folder '${slug}'"

  status="$(fm "${file}" status)"
  case "${status}" in
    planned | running | closed | cancelled | "") ;;
    *) error "${file}: invalid status '${status}' (planned | running | closed | cancelled)" ;;
  esac

  change="$(fm "${file}" change)"
  case "${change}" in
    launch | keywords | ads | landing_page | bidding | budget | targeting | "") ;;
    imported) requires_prelaunch="no" ;;
    *) error "${file}: invalid change '${change}' — one of launch, keywords, ads, landing_page, bidding, budget, targeting, imported" ;;
  esac
  if [[ "${change}" == "imported" && "${number}" != "01" ]]; then
    error "${file}: only run 01 can have change 'imported'"
  elif [[ "${has_history}" == "no" && "${change}" != "launch" && "${change}" != "imported" ]]; then
    error "${file}: the first run that goes live has change 'launch' (or 'imported')"
  elif [[ "${has_history}" == "yes" && "${change}" == "launch" ]]; then
    error "${file}: change 'launch' is only for the first run; name the one thing this run changes"
  fi

  for value in "Hypothesis" "Decision rules" "Setup" "Change log" "Weekly checks" "Results" \
    "Conclusions" "Decision" "Next run" "Later outcomes"; do
    require_heading "${file}" "## ${value}"
  done

  # Learnings: once a run has been closed, the next one has to deal with all of them.
  if [[ "${has_history}" == "yes" && "${status}" != "cancelled" ]]; then
    if [[ -z "$(fm_list "${file}" learnings_applied)" ]]; then
      error "${file}: learnings_applied is empty — an earlier run was closed, so name the learnings this run uses"
    fi
  fi
  for item in $(fm_list "${file}" learnings_applied); do
    has_learning "${item}" || error "${file}: learnings_applied names ${item}, which is not in learnings.md"
    if ! section_body "${file}" "Setup" | grep -q "${item}"; then
      error "${file}: ## Setup does not say how ${item} changed the plan"
    fi
  done
  if [[ "${status}" != "cancelled" && "${change}" != "imported" ]]; then
    value="$(fm "${file}" approved_at)"
    while read -r item added; do
      [[ -n "${item}" ]] || continue
      if is_date "${value}" && is_date "${added}" && [[ "${added}" > "${value}" ]]; then
        continue
      fi
      if ! section_body "${file}" "Setup" | grep -q "${item}"; then
        error "${file}: active learning ${item} is not mentioned in ## Setup — apply it, or say why it does not fit"
      fi
    done <<<"${active_learnings}"
  fi
  for item in $(fm_list "${file}" learnings_added); do
    has_learning "${item}" || error "${file}: learnings_added names ${item}, which is not in learnings.md"
  done

  [[ "${status}" != "cancelled" ]] || return 0

  # Plan and budget.
  budget_type="$(fm "${file}" budget_type)"
  cap="$(fm "${file}" budget_cap)"
  if [[ "${requires_prelaunch}" == "yes" ]]; then
    require_number "${file}" budget_cap
    require_keys "${file}" currency bid_strategy
    require_date "${file}" planned_end
    require_filled "${file}" "Hypothesis" "one expectation with a number, before launch"
    require_filled "${file}" "Decision rules" "write them before launch, not after the results"
    if ! section_body "${file}" "Hypothesis" | grep -q '[0-9]'; then
      error "${file}: ## Hypothesis has no number, so no result could contradict it"
    fi
    if ! section_body "${file}" "Decision rules" | grep -qE 'maintain|change|scale|stop|observe_longer|ask_owner'; then
      error "${file}: ## Decision rules must say which result leads to which decision (maintain, change, scale, stop, observe_longer, ask_owner)"
    fi
    if is_number "${cap}" && calc "${cap} <= 0"; then
      error "${file}: budget_cap must be above 0"
    fi
    planned_end="$(fm "${file}" planned_end)"
    launched="$(fm "${file}" launched)"
    months=1
    if is_date "${launched}" && is_date "${planned_end}"; then
      not_after "${file}" "launched" "${launched}" "planned_end" "${planned_end}"
      months=$(((10#${planned_end:0:4} - 10#${launched:0:4}) * 12 + 10#${planned_end:5:2} - 10#${launched:5:2} + 1))
      if [[ "${budget_type}" == "campaign_total" && "$(days_between "${launched}" "${planned_end}")" -gt 90 ]]; then
        error "${file}: the run is longer than 90 days, the maximum for a campaign total budget"
      fi
    fi
    case "${budget_type}" in
      campaign_total) ;;
      average_daily)
        require_number "${file}" daily_budget
        if is_number "${cap}" && is_number "$(fm "${file}" daily_budget)" &&
          calc "${cap} < 30.4 * $(fm "${file}" daily_budget) * ${months}"; then
          error "${file}: budget_cap ${cap} is below 30.4 × daily_budget × ${months} calendar month(s), which Google may charge"
        fi
        ;;
      *) error "${file}: budget_type must be campaign_total or average_daily, got '${budget_type}'" ;;
    esac
    if [[ -z "$(fm_list "${file}" ads)" ]]; then
      error "${file}: 'ads' must list the ad versions this run uses"
    fi
  fi
  for item in $(fm_list "${file}" ads); do
    grep -qx "${item}" <<<"${ad_versions}" || error "${file}: ad version '${item}' is not in ads.md"
  done
  if [[ "$(fm "${file}" bid_strategy)" == "maximize_clicks" ]]; then
    require_number "${file}" max_cpc
    if [[ -n "${highest_cpc}" ]] && is_number "$(fm "${file}" max_cpc)" &&
      calc "$(fm "${file}" max_cpc) > ${highest_cpc}"; then
      error "${file}: max_cpc $(fm "${file}" max_cpc) is above ${highest_cpc}, the highest CPC that still works by campaign.md"
    fi
  fi

  approver="$(fm "${file}" approved_by)"
  if grep -qiE '(^|[^a-z])(ai|agent|assistant|bot|codex|cursor|gpt|chatgpt|copilot|gemini|llm|openai|anthropic)([^a-z]|$)|^claude([ -]*(code|ai|opus|sonnet|haiku|[0-9]).*)?$' <<<"${approver}"; then
    error "${file}: approved_by must be a person, got '${approver}'"
  fi

  [[ "${status}" == "running" || "${status}" == "closed" ]] || return 0

  # Launched: approval and a tracking test come first.
  launched="$(fm "${file}" launched)"
  approved="$(fm "${file}" approved_at)"
  require_date "${file}" launched
  if [[ "${requires_prelaunch}" == "yes" ]]; then
    require_keys "${file}" approved_by tracking_tested_by
    require_date "${file}" approved_at
    require_date "${file}" tracking_tested_at
    not_after "${file}" "approved_at" "${approved}" "launched" "${launched}"
    not_after "${file}" "tracking_tested_at" "$(fm "${file}" tracking_tested_at)" "launched" "${launched}"
    value="$(fm "${file}" tracking_tested_at)"
    if is_date "${value}" && is_date "${launched}" && [[ "$(days_between "${value}" "${launched}")" -gt 30 ]]; then
      error "${file}: the tracking test is more than 30 days older than the launch — test again"
    fi
  fi
  require_filled "${file}" "Setup" "write down what is live"

  if [[ "${status}" == "running" ]]; then
    [[ "${is_last}" == "yes" ]] || error "${file}: still running, but a later run exists — close this one first"
  fi

  checked="$(table_cells "${file}" "## Weekly checks" "Date" "Spend to date" | grep -v '^!' || true)"
  if [[ -n "${checked}" ]] && is_number "${cap}"; then
    while IFS=$'\t' read -r item value; do
      if [[ "${value}" == "—" ]]; then
        continue # a check that did not happen stays in the table
      elif ! is_number "${value}"; then
        error "${file}: weekly check ${item}: 'Spend to date' must be a plain number, got '${value}'"
      elif calc "${value} > ${cap}" && is_empty_value "$(fm "${file}" overspend_reason)"; then
        error "${file}: weekly check ${item}: spend ${value} is above budget_cap ${cap}"
      fi
    done <<<"${checked}"
  fi

  [[ "${status}" == "closed" ]] || return 0

  # Closed: complete results, conclusions with a strength, a decision.
  require_date "${file}" ended
  require_date "${file}" closed
  require_date "${file}" results_from
  require_date "${file}" results_to
  require_date "${file}" results_exported
  ended="$(fm "${file}" ended)"
  not_after "${file}" "launched" "${launched}" "ended" "${ended}"
  not_after "${file}" "results_from" "$(fm "${file}" results_from)" "results_to" "$(fm "${file}" results_to)"
  not_after "${file}" "results_to" "$(fm "${file}" results_to)" "results_exported" "$(fm "${file}" results_exported)"
  not_after "${file}" "ended" "${ended}" "closed" "$(fm "${file}" closed)"
  value="$(fm "${file}" results_exported)"
  if is_date "${ended}" && is_date "${value}" && [[ "$(days_between "${ended}" "${value}")" -lt 7 ]]; then
    error "${file}: results were exported less than 7 days after the end — late enquiries are missing"
  fi
  case "$(fm "${file}" results_source)" in
    google_ads_csv | google_ads_api) ;;
    *) error "${file}: results_source must be google_ads_csv or google_ads_api" ;;
  esac
  for value in impressions clicks spend conversions enquiries qualified_enquiries; do
    require_number "${file}" "${value}"
  done

  spend="$(fm "${file}" spend)"
  if is_number "${spend}" && is_number "${cap}" && calc "${spend} > ${cap}"; then
    if is_empty_value "$(fm "${file}" overspend_reason)"; then
      error "${file}: spend ${spend} is above budget_cap ${cap} — record 'overspend_reason', never a lower number"
    else
      warn "${file}: spend ${spend} is above budget_cap ${cap}: $(fm "${file}" overspend_reason)"
    fi
  fi

  check_sums "${file}" "### By keyword" "Impressions" "Clicks" "Cost" "Conversions"
  check_sums "${file}" "### By ad" "Impressions" "Clicks" "Cost" "Conversions"
  check_sums "${file}" "### By search term" "Impressions" "Clicks" "Cost"

  if load_table "${file}" "### By search term" "Search term" "Verdict"; then
    while IFS=$'\t' read -r item value; do
      [[ "${item}" == "Not shown by Google" ]] && continue
      case "${value}" in
        relevant | wrong | unclear) ;;
        *) error "${file}: search term '${item}' has verdict '${value}' (relevant | wrong | unclear)" ;;
      esac
    done <<<"${rows}"
  fi

  total="$(fm "${file}" enquiries)"
  if is_number "${total}" && [[ "${total}" != "0" ]]; then
    if load_table "${file}" "### Enquiries" "ID" "Qualified" "Reason"; then
      qualified="$(awk -F'\t' '$2 == "yes" { n++ } END { print n + 0 }' <<<"${rows}")"
      [[ "$(grep -c . <<<"${rows}")" == "${total}" ]] ||
        error "${file}: '### Enquiries' has $(grep -c . <<<"${rows}") rows, frontmatter says ${total}"
      [[ "${qualified}" == "$(fm "${file}" qualified_enquiries)" ]] ||
        error "${file}: ${qualified} enquiries are marked qualified, frontmatter says $(fm "${file}" qualified_enquiries)"
      while IFS=$'\t' read -r item value conclusion; do
        case "${value}" in yes | no) ;; *) error "${file}: enquiry ${item}: Qualified must be yes or no" ;; esac
        [[ "${conclusion}" != "—" ]] || error "${file}: enquiry ${item} has no reason"
      done <<<"${rows}"
    fi
  fi

  if load_table "${file}" "## Conclusions" "Conclusion" "Evidence" "Events" "Strength" "Learning"; then
    while IFS=$'\t' read -r conclusion evidence events strength learning; do
      [[ "${evidence}" != "—" ]] || error "${file}: conclusion without evidence: '${conclusion}'"
      case "${strength}" in
        direct | weak | moderate | strong) ;;
        *) error "${file}: conclusion '${conclusion}' has strength '${strength}' (direct | weak | moderate | strong)" ;;
      esac
      if [[ "${strength}" =~ ^(weak|moderate|strong)$ ]]; then
        if ! [[ "${events}" =~ ^[0-9]+$ ]]; then
          error "${file}: conclusion '${conclusion}' is ${strength}, so 'Events' must be a whole number"
        elif [[ "${strength}" == "strong" && "${events}" -lt 30 ]]; then
          error "${file}: conclusion '${conclusion}' rests on ${events} events; 'strong' needs 30"
        elif [[ "${strength}" == "moderate" && "${events}" -lt 10 && "${events}" -ne 0 ]]; then
          error "${file}: conclusion '${conclusion}' rests on ${events} events; 'moderate' needs 10"
        fi
      fi
      for item in $(grep -oE 'L[0-9]{2,}' <<<"${learning}" || true); do
        has_learning "${item}" || error "${file}: conclusion points to ${item}, which is not in learnings.md"
      done
    done <<<"${rows}"
  fi

  decision="$(fm "${file}" decision)"
  case "${decision}" in
    maintain | change | scale | stop | observe_longer | ask_owner) ;;
    *) error "${file}: closed run needs a decision (maintain | change | scale | stop | observe_longer | ask_owner), got '${decision}'" ;;
  esac
  require_filled "${file}" "Decision" "check it against the rules written before launch"
  require_filled "${file}" "Next run" "name the one change, or why there is no next run"
}

# --- One campaign -------------------------------------------------------------

check_campaign() {
  local dir="${1%/}" brand="$2" learnings="$3" slug file base run_files count=0 index=0 last number
  local qualified_total=0 value broad_ok="no" previous_end="" previous_number="" has_history="no"
  slug="$(basename "${dir}")"

  check_learnings "${learnings}"
  check_campaign_file "${dir}" "${brand}"

  run_files="$(find "${dir}/runs" -maxdepth 1 -type f -name '*.md' 2>/dev/null | sort || true)"
  [[ -z "${run_files}" ]] || count="$(grep -c . <<<"${run_files}")"

  # A later "no" is fine and keeps the old runs; it only forbids new ones.
  if [[ "${campaign_decision}" != "go" ]]; then
    [[ "${count}" -gt 0 ]] || return 0
    while IFS= read -r file; do
      case "$(fm "${file}" status)" in
        planned | running)
          error "${file}: the campaign's decision is '${campaign_decision}', so no run may be planned or running"
          ;;
      esac
    done <<<"${run_files}"
  fi

  while IFS= read -r file; do
    [[ -n "${file}" ]] || continue
    case "$(fm "${file}" bid_strategy)" in
      maximize_conversions | maximize_conversion_value | target_cpa | target_roas) broad_ok="yes" ;;
    esac
  done <<<"${run_files}"

  if [[ "${count}" -gt 0 || -f "${dir}/keywords.md" || -f "${dir}/ads.md" ]]; then
    check_keywords_file "${dir}" "${broad_ok}"
    check_ads_file "${dir}" "${brand}"
  fi

  while IFS= read -r file; do
    [[ -n "${file}" ]] || continue
    index=$((index + 1))
    base="$(basename "${file}")"
    if ! [[ "${base}" =~ ^run-([0-9]{2})--[a-z0-9-]+\.md$ ]]; then
      error "${file}: filename must be run-{NN}--{slug}.md"
      continue
    fi
    number="${BASH_REMATCH[1]}"
    if [[ "$((10#${number}))" -ne "${index}" ]]; then
      error "${file}: expected run $(printf '%02d' "${index}") — run numbers have no gaps and are never reused"
    fi
    last="no"
    [[ "${index}" -eq "${count}" ]] && last="yes"
    check_run_file "${file}" "${slug}" "${number}" "${last}" "${has_history}"

    value="$(fm "${file}" launched)"
    if is_date "${value}" && [[ -n "${previous_end}" && ! "${value}" > "${previous_end}" ]]; then
      error "${file}: launched ${value}, but run ${previous_number} was closed on ${previous_end} — learn first, then launch"
    fi
    if [[ "$(fm "${file}" status)" == "closed" ]]; then
      previous_end="$(fm "${file}" closed)"
      previous_number="${number}"
      has_history="yes"
      value="$(fm "${file}" qualified_enquiries)"
      [[ "${value}" =~ ^[0-9]+$ ]] && qualified_total=$((qualified_total + 10#${value}))
      if [[ "$(fm "${file}" decision)" == "scale" && "${qualified_total}" -lt 10 ]]; then
        error "${file}: decision 'scale' needs at least 10 qualified enquiries over all runs, there are ${qualified_total}"
      fi
    fi
  done <<<"${run_files}"
}

# --- Personal data ------------------------------------------------------------
# Enquiries come from people. Nothing that identifies one belongs in this folder.

check_personal_data() {
  local dir="$1" hit
  while IFS= read -r hit; do
    [[ -n "${hit}" ]] || continue
    error "${hit}: looks like an email address, a phone number, or a Google click ID — no personal data in the ads folder"
  done < <(grep -rnoE --include='*.md' \
    '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}|\+[0-9]{1,3}[ -]?[(]?[0-9][0-9 ()-]{6,}[0-9]|gclid=[A-Za-z0-9_-]{10,}|(Cj0KC|EAIaIQ)[A-Za-z0-9_-]{15,}' "${dir}" 2>/dev/null |
    cut -d: -f1,2 | sort -u)
}

# --- Entry point --------------------------------------------------------------

TARGET="${1:-}"
checked=0

check_account() {
  local account_dir="$1" brand="$2" dir
  [[ -d "${account_dir}" ]] || return 0
  check_personal_data "${account_dir}"
  if [[ -f "${account_dir}/learnings.md" ]]; then
    check_learnings "${account_dir}/learnings.md"
  fi
  for dir in "${account_dir}"/*/; do
    [[ -d "${dir}" ]] || continue
    checked=$((checked + 1))
    check_campaign "${dir}" "${brand}" "${account_dir}/learnings.md"
  done
}

if [[ -n "${TARGET}" ]]; then
  TARGET="${TARGET%/}"
  if [[ ! -d "${TARGET}" ]]; then
    error "Campaign folder does not exist: ${TARGET}"
  else
    case "${TARGET}" in
      "${ADS_ROOT}"/*) ;;
      *) error "${TARGET}: campaigns must live in ${ADS_ROOT}/" ;;
    esac
    checked=1
    check_personal_data "${TARGET}"
    check_campaign "${TARGET}" "$(brand_from_path "${TARGET}" "${ADS_ROOT}" || true)" "$(dirname "${TARGET}")/learnings.md"
  fi
elif is_multi_brand; then
  for dir in "${ADS_ROOT}"/*/; do
    [[ -d "${dir}" ]] || continue
    brand="$(basename "${dir}")"
    if brand_exists "${brand}"; then
      check_account "${ADS_ROOT}/${brand}" "${brand}"
    else
      error "${dir%/}: '${brand}' is not a brand — campaigns live in ${ADS_ROOT}/{brand}/ (Brand Scope Gate)"
    fi
  done
else
  check_account "${ADS_ROOT}" ""
fi

if [[ "${#warnings[@]}" -gt 0 ]]; then
  echo "Warnings:"
  for item in "${warnings[@]}"; do
    echo "- ${item}"
  done
  echo ""
fi

if [[ "${#errors[@]}" -gt 0 ]]; then
  echo "Google Ads validation: FAIL"
  echo ""
  printf '%s\n' "${errors[@]}" | awk '!seen[$0]++ { print "- " $0 }'
  exit 1
fi

if [[ "${checked}" -eq 0 ]]; then
  echo "Google Ads validation: OK (no campaigns)"
else
  echo "Google Ads validation: OK (${checked} campaign(s))"
fi
