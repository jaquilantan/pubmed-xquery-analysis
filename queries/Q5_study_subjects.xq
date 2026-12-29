(: Q5. Do the studies involve humans, animals, both, or neither?
       Uses the MeSH check tags "Humans" and "Animals". :)
let $studies :=
  for $article in doc("pubmed50.xml")//PubmedArticle
  let $mesh := $article/MedlineCitation/MeshHeadingList
                 /MeshHeading/DescriptorName
  return
    <study pmid="{$article/MedlineCitation/PMID}"
           subjects="{if ($mesh = "Humans" and $mesh = "Animals")
                      then "Humans and animals"
                      else if ($mesh = "Humans") then "Humans only"
                      else if ($mesh = "Animals") then "Animals only"
                      else "Neither (no Humans/Animals tag)"}"/>
for $subjects in distinct-values($studies/@subjects)
let $group := $studies[@subjects = $subjects]
order by count($group) descending
return
  <studies subjects="{$subjects}" articles="{count($group)}"
           examplePMIDs="{string-join(
                            subsequence($group/@pmid, 1, 3), ', ')}"/>
