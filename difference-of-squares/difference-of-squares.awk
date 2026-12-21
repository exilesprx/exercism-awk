BEGIN {
  FS=","
}

{
  action=$1
  value=$2

  if (action == "square_of_sum") { 
    print square_of_sum()
  }

  if (action == "sum_of_squares") {
    print sum_of_squares()
  }

  if (action == "difference") { 
    print square_of_sum() - sum_of_squares()
  }
}

function square_of_sum() {
  sum=0
  for (i=1; i<=value; i++) {
    sum+=i
  }
  return sum*sum
}

function sum_of_squares() {
  sum=0
  for (i=1; i<=value; i++) {
    sum+=i*i
  }
  return sum
}
