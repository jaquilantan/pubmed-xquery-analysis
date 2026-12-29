(: Q3. Which MeSH subject headings appear in the most articles?
       (headings used by at least 5 of the 50 articles) :)
let $total := count(doc("pubmed50.xml")//PubmedArticle)
for $h at $rank in
  (for $term in distinct-values(
         doc("pubmed50.xml")//MeshHeading/DescriptorName)
   let $n := count(doc("pubmed50.xml")//PubmedArticle
               [MedlineCitation/MeshHeadingList/MeshHeading
                  /DescriptorName = $term])
   where $n >= 5
   order by $n descending, $term ascending
   return <heading term="{$term}" n="{$n}"/>)
let $share := round(100 * $h/@n div $total)
return
  <subject rank="{$rank}" articles="{$h/@n}"
           share="{$share}%">{string($h/@term)}</subject>
