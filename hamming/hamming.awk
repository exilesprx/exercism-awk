BEGIN {
}

{
  line=$1
  if (NR == 1) {
    first_strand=line
  }
  if (NR == 2) {
    second_strand=line
  }
}

END {
  distance=0
  if (length(first_strand) != length(second_strand)) {
    print "strands must be of equal length"
    exit 1
  }

  for (i=1; i<=length(first_strand); i++) {
    if (substr(first_strand, i, 1) != substr(second_strand, i, 1)) {
      distance++
    }
  }
  printf "%s\n", distance
}
