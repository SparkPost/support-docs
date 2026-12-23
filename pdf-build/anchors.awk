# A manual gives a section an anchor of its own with a line
#   <a name="some.id"></a>
# right above the heading, which is what the site links to. Pandoc reads that
# pair as one paragraph: the heading is lost and links to the anchor dangle.
# Turn the pair into a heading with that identifier: "# Title {#some.id}".
/^<a name="[^"]+"><\/a>[[:space:]]*$/ {
  if (held != "") print held
  held = $0
  next
}
held != "" {
  if ($0 ~ /^#+ /) {
    id = held
    sub(/^<a name="/, "", id); sub(/"><\/a>[[:space:]]*$/, "", id)
    print $0 " {#" id "}"
  } else {
    print held
    print $0
  }
  held = ""
  next
}
{ print }
END { if (held != "") print held }
