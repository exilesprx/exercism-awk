BEGIN {}

{
  value = $0
  if(value <= 0) {
    print "Error: Only positive integers are allowed"
    exit 1
  }

  if(value == 1) {
    print 0
  }

  if(value > 1) {
    steps = 0
    while(value != 1) {
      if(value % 2 == 0) {
        value = value / 2
        steps++
      } else {
        value = value * 3 + 1
        steps++
      }
    }

    { print steps }
  }
}
