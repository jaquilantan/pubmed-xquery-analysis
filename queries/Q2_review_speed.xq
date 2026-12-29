(: Q2. How long did peer review take (received -> accepted)?
       Each article gets a speed label with if-then-else,
       then the labels are summarized with distinct-values. :)
let $reviews :=
  for $article in doc("pubmed50.xml")//PubmedArticle
  let $h        := $article/PubmedData/History
  let $received := $h/PubMedPubDate[@PubStatus = "received"]
  let $accepted := $h/PubMedPubDate[@PubStatus = "accepted"]
  let $start := xs:date(string-join(($received/Year,
                  format-number(xs:integer($received/Month), "00"),
                  format-number(xs:integer($received/Day), "00")), "-"))
  let $end   := xs:date(string-join(($accepted/Year,
                  format-number(xs:integer($accepted/Month), "00"),
                  format-number(xs:integer($accepted/Day), "00")), "-"))
  let $days  := days-from-duration($end - $start)
  return
    <review days="{$days}" speed="{
      if ($days <= 90) then "Fast (90 days or less)"
      else if ($days <= 180) then "Typical (91 to 180 days)"
      else "Slow (more than 180 days)"}"/>
for $speed in distinct-values($reviews/@speed)
let $group := $reviews[@speed = $speed]
order by avg($group/@days)
return
  <reviewSpeed category="{$speed}" articles="{count($group)}"
               averageDays="{round(avg($group/@days))}"
               shortest="{min($group/@days)}" longest="{max($group/@days)}"/>
