BEGIN {
  FS = ","
  PROCINFO["sorted_in"] = "@val_num_asc"
  allergies["eggs"] = 1
  allergies["peanuts"] = 2
  allergies["shellfish"] = 4
  allergies["strawberries"] = 8
  allergies["tomatoes"] = 16
  allergies["chocolate"] = 32
  allergies["pollen"] = 64
  allergies["cats"] = 128
}
$2 == "allergic_to" {
  print and($1, allergies[$3]) ? "true" : "false"
}

$2 == "list" {
  sep = ""
  for (key in allergies) {
    if (and($1, allergies[key])) {
      printf "%s%s", sep, key
      sep = ","
    }
  }
}
