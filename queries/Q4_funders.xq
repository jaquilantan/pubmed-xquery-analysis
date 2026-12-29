(: Q4. Who funded the research? Grants listed per agency,
       labelled NIH / non-NIH with if-then-else. :)
for $agency in distinct-values(
        doc("pubmed50.xml")//GrantList/Grant/Agency)
let $grants   := doc("pubmed50.xml")//GrantList/Grant
                   [Agency = $agency]
let $articles := distinct-values(
                   $grants/ancestor::MedlineCitation/PMID)
order by count($grants) descending, $agency ascending
return
  <funder agency="{$agency}" grants="{count($grants)}"
          articles="{count($articles)}"
          type="{if (contains($agency, 'NIH'))
                 then 'U.S. NIH institute'
                 else concat('Non-NIH funder (',
                             $grants[1]/Country, ')')}"/>
