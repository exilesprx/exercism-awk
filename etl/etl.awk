BEGIN {
  FS="[:,]"
}

{
  value=$1
  for (i=2; i<=NF; i++) {
    letter=tolower($i)
    gsub(/"|[[:space:]]+/, "", letter)
    if (letter == "") {
      continue
    }
    scores[letter]=value
  }
}

END {
  PROCINFO["sorted_in"] = "@ind_str_asc"
  for (k in scores) {
    printf "%s,%s\n", k, scores[k]
  }
}
