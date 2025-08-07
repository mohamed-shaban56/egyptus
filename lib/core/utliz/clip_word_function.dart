String get3word(String name, int numOfWord) {
  name = name.replaceAll("-", " ");
  List<String> words = name.split(" ");
  if (words.length <= numOfWord) {
    return words.join(" ");
  }
  return words.sublist(0, numOfWord).join(" ");
}
