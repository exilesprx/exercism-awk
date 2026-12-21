BEGIN {
}

{
  number=$1
  if (number == "total") {
    print (2^64-1)
    exit 0
  }
  else if (number <= 0 || number >= 65) {
    print "square must be between 1 and 64"
    exit 1
  } else {
    print (2^(number-1))
    exit 0
  }
}
